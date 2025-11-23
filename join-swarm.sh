#!/bin/bash
set -e

MANAGER_IP="192.168.56.10"

if [ -f /vagrant/join_token ]; then
  TOKEN=$(cat /vagrant/join_token)

  if ! docker info | grep -q "Swarm: active"; then
    docker swarm join --token $TOKEN $MANAGER_IP:2377
  fi
else
  echo "Token não encontrado! O master já foi inicializado?"
fi
