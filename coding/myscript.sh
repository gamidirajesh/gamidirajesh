#!/bin/bash

set -euo pipefail

INPUT_FILE="example.json"
SERVICE_URL="https://example.com/service/generate"

# Validate JSON
if ! jq empty "$INPUT_FILE" 2>/dev/null; then
    echo "ERROR: $INPUT_FILE is not valid JSON" >&2
    exit 1
fi

# Filter objects with "private": false
FILTERED_JSON=$(jq 'to_entries | map(select(.value.private == false)) | from_entries' "$INPUT_FILE")

if [[ -z "$FILTERED_JSON" || "$FILTERED_JSON" == "{}" ]]; then
    echo "ERROR: No objects with \"private\": false found." >&2
    exit 1
fi

# POST to web service
RESPONSE=$(curl -sS -X POST -H "Content-Type: application/json" \
    -d "$FILTERED_JSON" "$SERVICE_URL" || {
        echo "ERROR: Failed to connect to $SERVICE_URL" >&2
        exit 1
    })

# Validate response is JSON
if ! echo "$RESPONSE" | jq empty 2>/dev/null; then
    echo "ERROR: Response is not valid JSON" >&2
    exit 1
fi

# Print keys where child attribute "valid" is true
echo "$RESPONSE" | jq -r 'to_entries[] | select(.value.valid == true) | .key'

