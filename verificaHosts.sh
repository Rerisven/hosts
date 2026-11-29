#!/bin/bash

if [ -z "$1" ]; then
  echo "Eroare Validare Server DNS"
  exit 1
fi

dnsServer="$1"
shift

verificaHosts(){
  local ipGasit="$1"
  local nume="$2"
  local dnsServer="$3"
  local ipReal=$(nslookup "$nume" "$dnsServer" | grep -E 'Address: [0-9]{1,3}(\.[0-9]{1,3}){3}' | tail -n 1 | awk '{print $2}')
  if [ -z $ipReal ]; then
    echo "No IPv4 Address for $nume was found"
    elif [ "$ipGasit" != "$ipReal" ]; then
      echo "Bogus IP for $nume in /etc/hosts"
  fi
}

cat /etc/hosts | grep '^[0-9]' | while read ipGasit nume
do
  verificaHosts "$ipGasit" "$nume" "$dnsServer"
done

echo "Modificat de Studentul A"
