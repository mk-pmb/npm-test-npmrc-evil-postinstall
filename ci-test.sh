#!/bin/bash
# -*- coding: utf-8, tab-width: 2 -*-


function ci_test () {
  export LANG{,UAGE}=en_US.UTF-8  # make error messages search engine-friendly
  set -o errexit -o pipefail
  trap 'echo T: "Failed at $BASH_SOURCE line $LINENO: $BASH_COMMAND" >&2' ERR
  local NODEJS_MAJOR_VER="$(node -p 'parseInt(process.versions.node, 10)')"
  [ "$NODEJS_MAJOR_VER" -lt 22 ] || elp
  echo -n '# node '
  node --version
  echo -n '# npm  v'
  npm --version
  npm config list | sed -nre '/config from|scripts/s~^~# npm config: ~p'
  node test.js
  echo '✅️ Not compromised. 👍️' | tee --append -- "$GITHUB_STEP_SUMMARY"
}


ci_test "$@"; exit $?
