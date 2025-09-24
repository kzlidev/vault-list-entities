#!/bin/bash

# List all namespaces
namespaces=$(vault namespace list -format=json | jq '. + ["root"]' | jq -r '.[]')

echo $namespaces

for ns in $namespaces; do
  echo "Namespace: $ns"
  # List all entities
  entities=$(vault list -format=json -namespace=$ns identity/entity/name | jq -r '.[]')
  for entity in $entities; do
    echo "    entity is $entity"
    vault read -namespace=$ns identity/entity/name/$entity
  done
  # List all groups
  groups=$(vault list -format=json -namespace=$ns identity/group/name | jq -r '.[]')
  for group in $groups; do
    vault read -namespace=$ns identity/group/name/$group
  done
done
