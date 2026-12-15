#!/usr/bin/env bash
# Creates the deploy key the CI runner uses to pull submodules.
ssh-keygen -t rsa -b 2048 -N "" -f ./deploy_key
