#!/bin/bash

xLength=$1
yLength=$2
currentX=0
currentY=0
arrayX=()
arrayY=()
r=222
g=134
b=130
dataLength=$(awk 'END{print(NR)}' xy.txt)

#makes the arrays
arrayX+=($(awk 'BEGIN{ORS=" "} {print($1)}' xy.txt))
arrayY+=($(awk 'BEGIN{ORS=" "} {print(21-$2)}' xy.txt))
# Removes the previous graph and makes new one
rm graph.txt
for (( i=0; i<=yLength; i++ )); do 
	for (( j=0; j<xLength; j++)); do
		echo -n $'\u2588\u2589' >> graph.txt
	done
	echo >> graph.txt
done
echo ${arrayY[@]}

for (( i=0; i<$dataLength; i++ )); do 
	awk -v arrayY=${arrayY[$i]} -v arrayX=${arrayX[$i]} -v r=$r -v g=$g -v b=$b -F "\u2589" 'BEGIN{OFS = "\u2589"}{if(NR == arrayY) {$(arrayX) = "\033[38;2;" r ";" g ";" b "m\u2588\033[0m"}} {print($0)}' graph.txt > editedGraph.txt
	cat editedGraph.txt > graph.txt
done

echo "test"
cat editedGraph.txt 
