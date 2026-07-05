#!/bin/bash

API_URL="https://api.github.com"
USERNAME=$username
TOKEN=$token

REPO_OWNER=$1
REPO_NAME=$2

function github_api_get {
    local endpoint="$1"
    local url="${API_URL}/${endpoint}"
    curl -s -u "${USERNAME}:${TOKEN}" "$url"
}

function list_users_with_write_access {
    local endpoint="repos/${REPO_OWNER}/${REPO_NAME}/collaborators"
    response="$(github_api_get "$endpoint")"

    # Check if response is an error string
    if echo "$response" | jq empty 2>/dev/null; then
        collaborators="$(echo "$response" | jq -r '.[] | select(.permissions.push == true and .permissions.admin == false) | .login')"
        if [[ -z "$collaborators" ]]; then
            echo "No users with write access found for ${REPO_OWNER}/${REPO_NAME}."
        else
            echo "Users with write access to ${REPO_OWNER}/${REPO_NAME}:"
            echo "$collaborators"
        fi
    else
        echo "Error: API did not return valid JSON. Check your username/token or repo details."
    fi
}

echo "Listing users with write access to ${REPO_OWNER}/${REPO_NAME}..."
list_users_with_write_access
