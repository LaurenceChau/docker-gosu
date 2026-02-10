#! /bin/bash

set -e

if [[ ! -z "${USERID}" ]] && [[ ! -z "${GROUPID}" ]]; then  
    groupmod -g "$GROUPID" foagent
    usermod -u "$USERID" -g "$GROUPID" foagent
fi

exec gosu foagent "$@"