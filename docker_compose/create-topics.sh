#!/usr/bin/bash
set -e

# Wait a bit for Kafka to be ready
sleep 10

# Kafka container name (change as needed)
KAFKA_CONTAINER=kafka

# List of topics
TOPICS=("doc-topic" "notifications-topic")

for topic in "${TOPICS[@]}"; do
  echo "Creating topic: $topic"
  docker exec "$KAFKA_CONTAINER" \
    kafka-topics --create \
    --if-not-exists \
    --bootstrap-server localhost:9092 \
    --replication-factor 1 \
    --partitions 3 \
    --topic "$topic"
done

echo "All topics created successfully."
