#!/bin/bash

# N = nombre de nœuds du cluster Hadoop
N=$1

if [ $# -eq 0 ]; then
    echo "❌ Veuillez spécifier le nombre de nœuds du cluster Hadoop !"
    exit 1
fi

# Mettre à jour le fichier slaves
rm -f config/slaves
for i in $(seq 1 $((N-1))); do
    echo "hadoop-slave$i" >> config/slaves
done

echo ""
echo "=== Construction de l'image Docker Hadoop ==="
echo ""

# Reconstruire l'image Hadoop avec tag cohérent
docker build -t hadoop:2.9.1 .

echo ""
echo "=== Images Docker disponibles ==="
docker images | grep hadoop
echo ""
