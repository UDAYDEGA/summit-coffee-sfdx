#!/bin/bash

echo "Creating scratch org..."
sf org create scratch \
  --definition-file cef.json \
  --alias summit-scratch \
  --set-default

echo "Deploying source..."
sf project deploy start

echo "Assigning permission set..."
sf org assign permset -n Summit_User

echo "Loading data..."
sf data tree import --plan data/plan.json

echo "Opening org..."
sf org open