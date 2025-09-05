#!/usr/bin/env bash

# Make sure file path references are correct
cd "$(dirname "$0")"

# Fix SSH key perms
chmod 600 secrets/id_ed25519_deploy

# Import server config
declare -A servers
while IFS="=" read -r key value
do
	servers[$key]="$value"
done < <(jq -r 'to_entries|map("\(.key)=\(.value)")|.[]' deploys.json)

# Get IP addresses and establish SSH tunnels
for k in "${!servers[@]}"; do
	ip=$(ssh root@opnsense cat /var/db/dnsmasq.leases | grep $k | awk '{ print $3 }')
	ssh -fNL ${servers[$k]}:$ip:22 root@opnsense
	echo -n $ip > .$k.tmp
done

git add .*.tmp

# Push deployments
nix run github:serokell/deploy-rs .

# Clean up after ourselves
pkill -f 'ssh -fNL 623*'
git restore --staged .*.tmp
rm .*.tmp
