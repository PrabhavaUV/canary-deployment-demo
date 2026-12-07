y#!/bin/bash
# Find the minikube node IP and build the Service URL (nodePort 30080)
URL="http://192.168.49.2:30080"

# Counters for each version
v1=0
v2=0

# Send 100 requests and count which version answers each one
for i in $(seq 1 100); do
  r=$(curl -s "$URL")
  [[ "$r" == *v1* ]] && ((v1++))
  [[ "$r" == *v2* ]] && ((v2++))
done

echo "v1: $v1   v2: $v2"
