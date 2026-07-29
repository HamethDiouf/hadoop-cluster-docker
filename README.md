## 🚀 Hadoop 2.9.1 Cluster avec Docker
## 📖 Contexte
Ce projet permet de lancer un cluster Hadoop 2.9.1 dans des conteneurs Docker basés sur Ubuntu 24.04 LTS avec OpenJDK 8.
Tu obtiens un cluster reproductible, isolé de ta config WSL, mais cohérent avec tes versions locales.

## 🧩 Architecture du cluster Hadoop

Le schéma ci‑dessous illustre la structure du cluster Hadoop :  
- **hadoop‑master** : gère les métadonnées (NameNode) et les ressources (ResourceManager).  
- **hadoop‑slave1, hadoop‑slave2, hadoop‑slave3** : stockent les blocs (DataNode) et exécutent les tâches (NodeManager).  

![Architecture du cluster Hadoop](./images/hadoop-cluster-architecture.png)


### 📥 Cloner le dépôt
bash
git clone https://github.com/HamethDiouf/hadoop-cluster-docker.git
cd hadoop-cluster-docker


### 📂 Structure du projet
Dockerfile → construit l’image Hadoop avec Java 8 et SSH.

config/ → fichiers de configuration Hadoop :

hadoop-env.sh → définit les variables d’environnement essentielles pour exécuter Hadoop. 

Il permet de configurer :

JAVA_HOME → chemin vers Java 8 utilisé par Hadoop.

HADOOP_CONF_DIR → répertoire des fichiers de configuration Hadoop.

CLASSPATH capacity-scheduler → ajoute les JARs nécessaires au scheduler YARN.

HADOOP_OPTS → options JVM globales (ex. forcer IPv4).

Options spécifiques aux daemons → paramètres pour NameNode, DataNode et SecondaryNameNode (logs, audit, sécurité).

HADOOP_CLIENT_OPTS → limite mémoire des clients Hadoop (512 MB).

HADOOP_PID_DIR → emplacement des fichiers PID des processus Hadoop.

HADOOP_IDENT_STRING → identifiant du processus Hadoop (par défaut $USER).

core-site.xml → définit le NameNode (hdfs://hadoop-master:9000/)

hdfs-site.xml → configure NameNode/DataNode, réplication, blocksize

mapred-site.xml → active YARN pour MapReduce

yarn-site.xml → configure ResourceManager et NodeManagers

slaves → liste des nœuds esclaves

hadoop-env.sh → variables d’environnement Hadoop

ssh_config → configuration SSH sans mot de passe

### Scripts Bash :

start-services.sh → démarre SSH, HDFS et YARN

job-wordcount.sh → test WordCount sur HDFS

cluster-build.sh → reconstruit l’image et met à jour slaves

cluster-up.sh → démarre le master + N‑1 slaves et ouvre un shell dans le master

start-services.sh → lance master + N‑1 slaves

cluster-down.sh → arrête et nettoie le cluster

build-image.sh → build simple de l’image Hadoop

docker-compose.yml → alternative pour lancer master + 4 slaves avec volumes persistants et UIs exposées

### ⚙️ Prérequis
Docker installé et fonctionnel

Ports libres : 9870 (NameNode UI), 8088 (ResourceManager UI), 19888 (JobHistory UI)

Accès Internet pour télécharger Hadoop 2.9.1

### 🚀 Démarrage rapide
1. Construire l’image
bash
./cluster-build.sh 5
➡️ Crée l’image hadoop:2.9.1 et génère un fichier slaves avec 4 esclaves.

2. Lancer le cluster
bash
./start-services.sh 5
➡️ Démarre hadoop-master + 4 slaves et ouvre un shell dans le master.

3. Vérifier les daemons
bash
jps
hdfs dfsadmin -report
➡️ Tu dois voir NameNode, DataNodes, ResourceManager, NodeManagers.

4. Tester avec WordCount
bash
./job-wordcount.sh
➡️ Résultats visibles dans /user/hameth/output/part-r-00000.

5. Arrêter le cluster
bash
./cluster-down.sh
🌐 Interfaces Web
NameNode UI → http://localhost:9870

ResourceManager UI → http://localhost:8088

JobHistory UI → http://localhost:19888

### ✅ Notes importantes
Le formatage du NameNode est fait au premier build.

Les volumes Docker (namenode-data, datanode-data) assurent la persistance des données.

SSH sans mot de passe est configuré pour la communication entre master et slaves.