#!/bin/bash
set -e

MANAGER_IP="192.168.56.10"

if ! docker info | grep -q "Swarm: active"; then
  docker swarm init --advertise-addr $MANAGER_IP
  docker swarm join-token worker -q > /vagrant/join_token
fi
