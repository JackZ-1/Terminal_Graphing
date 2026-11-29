#!/bin/bash

xLength=$1
yLength=$2
currentX=0
currentY=0
arrayX=()
arrayY=()
regex=-1
r=222
g=134
b=10
dataLength=$(awk 'END{print(NR)}' xy.txt)

#makes the arrays
arrayX+=($(awk 'BEGIN{ORS=" "} {print($1)}' xy.txt))
arrayY+=($(awk -v yLength=$yLength 'BEGIN{ORS=" "} {print(yLength-$2+1)}' xy.txt))
# Removes the previous graph and makes new one
rm graph.txt
for (( i=0; i<yLength; i++ )); do 
	for (( j=0; j<xLength; j++)); do
		echo -n $'\u2588\u2589' >> graph.txt
	done
	echo >> graph.txt
done

for (( i=0; i<$dataLength; i++ )); do 
	regex=$((${arrayX[$i]} % 2))
if [[ $regex -eq 1 ]]; then
	#Becuase of how the FS nuance, you need to add 1 to both x. 
		awk -v arrayY=${arrayY[$i]} -v arrayX=$((1+${arrayX[$i]}/2)) -v r=$r -v g=$g -v b=$b -F "\u2589" 'BEGIN{OFS = "\u2589"}		{if(NR == arrayY) {$(arrayX) = "\033[38;2;" r ";" g ";" b "m\u2588\033[0m"}} {print($0)}' graph.txt > editedGraph.txt
	else
		awk -v arrayY=${arrayY[$i]} -v arrayX=$((1+${arrayX[$i]}/2)) -v r=$r -v g=$g -v b=$b -F "\u2588" 'BEGIN{OFS = "\u2588"}		{if(NR == arrayY) {$(arrayX) = "\033[38;2;" r ";" g ";" b "m\u2589\033[0m"}} {print($0)}' graph.txt > editedGraph.txt
	fi
	cat editedGraph.txt > graph.txt
done

cat editedGraph.txt 
