FROM ubuntu:24.04

LABEL maintainer="Hameth <hamethdiouf78@gmail.com>"

WORKDIR /root

# Installer openssh-server, openjdk-8-jdk et wget
RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-server openjdk-8-jdk wget && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Installer Hadoop 2.9.1
RUN wget https://archive.apache.org/dist/hadoop/core/hadoop-2.9.1/hadoop-2.9.1.tar.gz && \
    tar -xzvf hadoop-2.9.1.tar.gz && \
    mv hadoop-2.9.1 /usr/local/hadoop && \
    rm hadoop-2.9.1.tar.gz

# Variables d'environnement
ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
ENV HADOOP_HOME=/usr/local/hadoop
ENV PATH=$PATH:$JAVA_HOME/bin:$HADOOP_HOME/bin:$HADOOP_HOME/sbin

# Config SSH sans mot de passe
RUN rm -f ~/.ssh/id_rsa && \
    ssh-keygen -t rsa -f ~/.ssh/id_rsa -P '' && \
    cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys && \
    chmod 600 ~/.ssh/authorized_keys && \
    chown root:root ~/.ssh/authorized_keys

# Créer répertoires HDFS et logs
RUN mkdir -p ~/hdfs/namenode ~/hdfs/datanode $HADOOP_HOME/logs

# Copier configs directement
COPY config/ssh_config /root/.ssh/config
COPY config/hadoop-env.sh $HADOOP_HOME/etc/hadoop/hadoop-env.sh
COPY config/hdfs-site.xml $HADOOP_HOME/etc/hadoop/hdfs-site.xml
COPY config/core-site.xml $HADOOP_HOME/etc/hadoop/core-site.xml
COPY config/mapred-site.xml $HADOOP_HOME/etc/hadoop/mapred-site.xml
COPY config/yarn-site.xml $HADOOP_HOME/etc/hadoop/yarn-site.xml
COPY config/slaves $HADOOP_HOME/etc/hadoop/slaves
COPY config/start-services.sh /root/start-services.sh
COPY config/job-wordcount.sh /root/job-wordcount.sh


# Rendre les scripts exécutables
RUN chmod +x /root/start-services.sh /root/job-wordcount.sh \
    $HADOOP_HOME/sbin/start-dfs.sh $HADOOP_HOME/sbin/start-yarn.sh

# Formater le namenode
RUN $HADOOP_HOME/bin/hdfs namenode -format

# Entrypoint unique : SSH + Hadoop
ENTRYPOINT ["/root/start-services.sh"]
