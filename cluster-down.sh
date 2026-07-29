#!/bin/bash

echo "🛑 Arrêt du cluster Hadoop..."

docker stop hadoop-master &> /dev/null
docker rm hadoop-master &> /dev/null

for i in $(seq 1 2); do
    docker stop hadoop-slave$i &> /dev/null
    docker rm hadoop-slave$i &> /dev/null
done

echo "✅ Cluster Hadoop arrêté et nettoyé"
