#!/bin/bash

# GitHub API URL
API_URL="https://api.github.com"

# GitHub username and personal access token
USERNAME=$username
TOKEN=$token

# Repository info
REPO_OWNER=$1
REPO_NAME=$2
TARGET=$3   # GitHub username or team name
TYPE=$4     # "user" or "team"

# Function to make DELETE request
function github_api_delete {
    local endpoint="$1"
    local url="${API_URL}/${endpoint}"
    curl -s -u "${USERNAME}:${TOKEN}" -X DELETE "$url"
}

# Function to revoke user access
function revoke_user_access {
    local endpoint="repos/${REPO_OWNER}/${REPO_NAME}/collaborators/${TARGET}"
    echo "Revoking user ${TARGET} from ${REPO_OWNER}/${REPO_NAME}..."
    github_api_delete "$endpoint"
    echo "Done."
}

# Function to revoke team access
function revoke_team_access {
    local endpoint="orgs/${REPO_OWNER}/teams/${TARGET}/repos/${REPO_OWNER}/${REPO_NAME}"
    echo "Revoking team ${TARGET} from ${REPO_OWNER}/${REPO_NAME}..."
    github_api_delete "$endpoint"
    echo "Done."
}

# Main logic
if [[ "$TYPE" == "user" ]]; then
    revoke_user_access
elif [[ "$TYPE" == "team" ]]; then
    revoke_team_access
else
    echo "Error: TYPE must be 'user' or 'team'."
fi
