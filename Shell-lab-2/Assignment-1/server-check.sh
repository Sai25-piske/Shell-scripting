#!/bin/bash


for servers in web1 web2 db1 web3 db2
do

	if [[ $servers == db1 ]]; then
	continue
	fi

	echo "Checking server: $servers"

	if [[ $servers == web3 ]]; then
	break
	fi
		
done

echo "Server check completed"
