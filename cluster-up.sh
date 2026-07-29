#!/bin/bash

N=${1:-3}

docker rm -f hadoop-master &> /dev/null
echo "🚀 Démarrage du conteneur hadoop-master..."
docker run -itd --net=hadoop \
    -p 9870:9870 \
    -p 8088:8088 \
    --name hadoop-master \
    --hostname hadoop-master \
    hadoop:2.9.1 &> /dev/null

for i in $(seq 1 $((N-1))); do
    docker rm -f hadoop-slave$i &> /dev/null
    echo "🚀 Démarrage du conteneur hadoop-slave$i..."
    docker run -itd --net=hadoop \
        --name hadoop-slave$i \
        --hostname hadoop-slave$i \
        hadoop:2.9.1 &> /dev/null
done

echo ""
echo "✅ Cluster Hadoop démarré avec $N nœuds"
docker exec -it hadoop-master bash
