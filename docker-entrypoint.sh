#!/bin/bash
set -e

echo "ENTRYPOINT: Starting docker entrypoint…"

if  [[ -z $TINYPROXY_CONFIG ]]
then
  echo "using default config"
  cp /etc/default.tinyproxy.conf /etc/tinyproxy.conf
else
  echo "setting config"
  echo -e "$TINYPROXY_CONFIG" > /etc/tinyproxy.conf
fi

# tinyproxy 1.11 refuses to start if the Filter file is missing. An empty list
# keeps the old behaviour: with FilterDefaultDeny every host is refused.
if [[ -z $TINYPROXY_FILTER_LIST ]]
then
  echo "no filter list given: creating an empty one"
  : > /etc/tinyproxy_filter
else
  echo "creating a filter list"
  echo -e "$TINYPROXY_FILTER_LIST" > /etc/tinyproxy_filter
fi


echo "ENTRYPOINT: Finished docker entrypoint."
exec "$@"
