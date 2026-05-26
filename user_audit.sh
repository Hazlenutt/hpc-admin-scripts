#!/bin/bash

# user_audit.sh - Audit real user accounts and home directories

echo "User Audit Report"
echo "-------------------------------------------------"

while IFS=: read -rr username password uid gid comment homedir shell; do
	if [[ "$uid" -ge 1000 ]]; then
		if [[ -d "$homedir" ]]; then
			echo "Ok       User: $username UID: $uid Home $homedir"
		else 
			echo "WARNING User: $username UID: $uid Home: $homedir (MISSING)"
		fi
	fi
done < /etc/passwd
