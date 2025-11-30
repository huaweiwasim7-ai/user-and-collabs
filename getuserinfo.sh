#!/bin/bash

#github url

API_URL="https://api.github.com"

#username and personal access token

USERNAME=$username
TOKEN=$token

#user and rep info

REPO_OWNER=$1
REPO_NAME=$2

#FUNCTION TO MAKE A GET REQUEST TO GITHUB API

function get_request {

local ver="$1"
local url="${API_URL}/${ver}"

#send the GET request with authentication
curl -s -u "${USERNAME}:${TOKEN}" "url"

}

#FUNCTION TO LIST USERS WITH READ ACCESS

function list_users {
	local ver="repos/${REPO_OWNER}/${REPO_NAME}/collaborators

#FILTER

collaborators=$(get_request"$ver" | jq -r '.[] | select(.permission.pull=true) |.login')"

#DISPLAY THE LIST OF COLLABORATORS

if [[ -z "$collaborators" ]]; then
	echo "no users with read access found for ${REPO_OWNER}/${REPO_NAME}."
else
	echo "users with access to ${REPO_OWNER}/${REPO_NAME}:"
	echo "$collaborators"
	fi
}

#main script 

echo "Listing users with access to ${REPO_OWNER}/${REPO_NAME}.."
list_users

