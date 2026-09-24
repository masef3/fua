#!/usr/bin/bash


get_moderate() {

	(dnf updateinfo list --security | sed -n '/Moderate/p')
}


get_critical() {
	(dnf updateinfo list --security | sed -n '/Critical/p')
}


get_important() {
	(dnf updateinfo list --security | sed -n '/Important/p')
}


get_low() {
	(dnf updateinfo list --security | sed -n '/Low/p')
}


get_none() {
	(dnf updateinfo list --security | sed -n '/None/p')

}


runner() {
	local out="$PWD/../.dnfout"
	if [[ ! -d "$out" ]]; then
		mkdir -p "/$out"
	fi
	
	get_moderate > "$out/moderate.txt"
	get_critical > "$out/critical.txt"
	get_important > "$out/important.txt"	
	get_low > "$out/low.txt"
	get_none > "$out/none.txt"
}

runner
