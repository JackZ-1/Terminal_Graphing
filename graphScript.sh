#!/bin/bash

xLength=$1
yLength=$2
r=222
g=134
b=130
echo $xLength
echo $yLength
# Removes the previous graph
rm graph.txt
for (( i=0; i<=yLength; i++ )); do 
	for (( j=0; j<xLength; j++)); do
		echo -n $'\u2588\u2589' >> graph.txt
	done
	echo >> graph.txt
done

awk -v r=$r -v g=$g -v b=$b -F "\u2589" '{sub(/\u2588/,"\033[38;2;" r ";" g ";" b "m\u2588\033[0m"); print}' graph.txt
cat graph.txt
