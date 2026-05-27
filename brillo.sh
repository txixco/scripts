#!/usr/bin/env ksh

for codigo in {90..97}; do
	clear
	printf "\e[31mCódigo %s\e[0m\n\n" "$codigo"
	printf "1) Opción 1\n"
	printf "2) Opción 2\n"
	printf "3) Opción 3\n"
	printf "4) Opción 4\n"
	printf "5) Opción 5\n"
    printf "\n"
	printf "\e[%dmElija una opción: \e[0m\n" "$codigo"
	printf "\n"
	
	(( codigo == 97 )) &&
		printf "<Intro> para terminar..." ||
		printf "<Intro> para ver el siguiente..."

	read -r
done
