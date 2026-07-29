#!/bin/bash

echo "🚀 Starting SSH..."
service ssh start

echo "🚀 Starting HDFS..."
$HADOOP_HOME/sbin/start-dfs.sh

echo "🚀 Starting YARN..."
$HADOOP_HOME/sbin/start-yarn.sh

echo "✅ Hadoop services démarrés !"

# Vérification des daemons
echo "👉 Vérifie avec : jps"
jps

# Rapport HDFS
echo "👉 Rapport HDFS :"
$HADOOP_HOME/bin/hdfs dfsadmin -report

# Garder le conteneur actif en suivant les logs
tail -f $HADOOP_HOME/logs/*
