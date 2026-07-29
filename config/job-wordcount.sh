#!/bin/bash

# Test du cluster Hadoop avec WordCount

# Créer les fichiers d'entrée
mkdir -p input
echo "Hello Docker" > input/file2.txt
echo "Hello Hadoop" > input/file1.txt

# Créer le répertoire input sur HDFS
hdfs dfs -mkdir -p /user/hameth/input

# Envoyer les fichiers vers HDFS
hdfs dfs -put ./input/* /user/hameth/input

# Lancer WordCount avec le bon JAR
hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-2.9.1.jar \
    wordcount /user/hameth/input /user/hameth/output

# Afficher les fichiers d'entrée
echo -e "\ninput file1.txt:"
hdfs dfs -cat /user/hameth/input/file1.txt

echo -e "\ninput file2.txt:"
hdfs dfs -cat /user/hameth/input/file2.txt

# Afficher le résultat du WordCount
echo -e "\nwordcount output:"
hdfs dfs -cat /user/hameth/output/part-r-00000
