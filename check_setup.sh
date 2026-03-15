#!/bin/bash

echo "Checking OpenSearch status..."
curl -X GET "http://localhost:9200/_cluster/health?pretty"

echo -e "Checking indices..."
curl -X GET "http://localhost:9200/_cat/indices?v"

echo -e "Checking if containers are running..."
docker ps | grep -E "(opensearch|filebeat)"

echo -e "Checking OpenSearch logs..."
if docker logs opensearch-node1 2>/dev/null | tail -20; then
    echo "OpenSearch logs retrieved successfully"
else
    echo "Could not retrieve OpenSearch logs"
fi

echo -e "Deployment verification complete."
