#!/bin/bash

cat /etc/hosts | grep '^[0-9]' | while read ipGasit nume
do
  ipReal=$(nslookup "$nume" | grep Address | tail -n 1 | awk '{print $2}')
  if [ "$ipGasit" != "$ipReal" ]; then
    echo "Bogus IP for $nume in /etc/hosts"
  fi
done
