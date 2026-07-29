#!/bin/bash

echo ""
echo "=== Build Docker Hadoop Image ==="
echo ""

# Construire l'image avec un tag clair
docker build -t hadoop:2.9.1 .

# Vérifier si l'image est bien créée
echo ""
echo "=== Liste des images Docker ==="
docker images | grep hadoop
echo ""
