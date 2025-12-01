#!/bin/bash

set -euo pipefail

echo "=== Deploy ClickHouse in k8s ==="

echo "Creating namespace..."
kubectl apply -f namespace.yaml

echo "Apply config with users..."
kubectl apply -f configmap.yaml

echo "Starting up ClickHouse..."
kubectl apply -f deployment.yaml

echo "Creating service..."
kubectl apply -f service.yaml

# ждём пока под поднимется
echo "Waiting for ClickHouse to launch...."
kubectl wait --for=condition=ready pod -l app=clickhouse -n clickhouse --timeout=120s

echo ""
echo "=== Done! ==="
echo ""
echo "Port-forward:  kubectl port-forward -n clickhouse svc/clickhouse 8123:8123"
echo "Check Clickhouse: curl 'http://localhost:8123/?user=admin&password=admin123' --data 'SELECT 1'"
