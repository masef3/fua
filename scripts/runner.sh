#!/usr/bin/bash


get_moderate() {

	(sudo dnf updateinfo list | sed -n '/Moderate/p')
}


get_critical() {
	(sudo dnf updateinfo list | sed -n '/Critical/p')
}


get_important() {
	(sudo dnf updateinfo list | sed -n '/Important/p')
}


get_low() {
	(sudo dnf updateinfo list | sed -n '/Low/p')
}


get_none() {
	(sudo dnf updateinfo list | sed -n '/None/p')

}


runner() {
	local out="$PWD/../.dnfout"
	if [[ ! -d "$out" ]]; then
		mkdir -p "$out"
	fi
	
	get_moderate > "$out/moderate.txt"
	get_critical > "$out/critical.txt"
	get_important > "$out/important.txt"	
	get_low > "$out/low.txt"
	get_none > "$out/none.txt"
}

