#!/bin/bash

set -e

# Some examples: ".5", "0.5", "0.5s", "30", "30s", "5m", "1h"
readonly sleep_interval=${WEBAUTHN_PROXY_WRAPPER_SLEEP:-10s}

readonly watch_config_file=${WEBAUTHN_PROXY_WRAPPER_WATCH:-users.yml}

# We don't use "xargs" here because we want to use Bash's builtin "kill"
trap 'builtin kill $(jobs -p) 2>/dev/null || :; wait' EXIT

while :; do
    lastmod_watch=$(date -r "/opt/config/$watch_config_file" +%s.%N)

    /opt/webauthn_proxy &

    while [ "$(date -r "/opt/config/$watch_config_file" +%s.%N)" = "$lastmod_watch" ]
        do sleep "$sleep_interval"; done

    kill %%
    wait # until the webauthn_proxy job actually finishes
done
