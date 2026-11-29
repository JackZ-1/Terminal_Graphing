#!/bin/bash

xLength=10
yLength=10
arrayX=()
arrayY=()
regex=-1

#scales graph
maxX=$xLength
maxY=$yLength

#color
r=222
g=134
b=10
dataLength=$(awk 'END{print(NR)}' xy.txt)

#Allow for saving graph
save=0
hist=0

#flag options
while getopts "r:g:b:x:y:shHzm:n:" flag; do
	case $flag in 
	r)
		r=$OPTARG
	;;
	g)
		g=$OPTARG
	;;
	b)
		b=$OPTARG
	;;
	x)
		xLength=$OPTARG
	;;
	y)	
		yLength=$OPTARG
	;;
	m)
		maxX=$OPTARG
	;;
	n)
		maxY=$OPTARG
	;;
	s)
		save=1
	;;
	H)
		hist=1
	;;
	z)
		echo "Reverted"
		cat savedGraph.txt > graph.txt
		cat graph.txt
		exit 0
	;;
	h)
		cat guide.txt
		exit 0
	;;
	\?)
		cat guide.txt
		exit 1
	;;
	esac
done

#makes the arrays
arrayX+=($(awk 'BEGIN{ORS=" "} {print($1)}' xy.txt))
arrayY+=($(awk -v maxY=$maxY 'BEGIN{ORS=" "} {print(maxY-$2)}' xy.txt))

#applies scale of graph. Uses bc/basic calc command to prevent rounding
scaleX=$(echo "scale=3; ($maxX/2)/$xLength" | bc)
scaleY=$(echo "scale=3; $maxY/$yLength" | bc)

# Removes the previous graph and makes new one
if [[ $save -ne 1 ]]; then
	rm graph.txt
	for (( i=0; i<yLength; i++ )); do 
		for (( j=0; j<xLength; j++)); do
			echo -n $'\u2588\u2589' >> graph.txt
		done
		echo >> graph.txt
	done
fi

#Makes graph
for (( i=0; i<$dataLength; i++ )); do 
	#Determines which regex to color in
	regex=$(echo "scale=0; (${arrayX[$i]}/$scaleX)%2" | bc)
if [[ $regex -eq 1 ]]; then
	#This is what colors the graph
	#Becuase of how the FS nuance, you need to add 1 to both x. 
	awk -v arrayY=$(echo "scale=0; 1+${arrayY[$i]}/$scaleY" | bc) -v arrayX=$(echo "scale=0; 1+(${arrayX[$i]}/$scaleX)/2" | bc) -v r=$r -v g=$g -v b=$b -F "\u2589" 'BEGIN{OFS = "\u2589"} {if(NR == arrayY) {$(arrayX) = "\033[38;2;" r ";" g ";" b "m\u2588\033[0m"}} {print($0)}' graph.txt > editedGraph.txt
	else
	awk -v arrayY=$(echo "scale=0; 1+${arrayY[$i]}/$scaleY" | bc) -v arrayX=$(echo "scale=0; 1+(${arrayX[$i]}/$scaleX)/2" | bc) -v r=$r -v g=$g -v b=$b -F "\u2588" 'BEGIN{OFS = "\u2588"} {if(NR == arrayY && arrayX > 1) {$(arrayX) = "\033[38;2;" r ";" g ";" b "m\u2589\033[0m"}} {print($0)}' graph.txt > editedGraph.txt
	fi
	cat editedGraph.txt > graph.txt
done

#Updates saved grph if -h was selected
if [[ $hist -eq 1 ]]; then
	cat editedGraph.txt > savedGraph.txt
fi
cat editedGraph.txt 
