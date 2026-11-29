# Terminal_Graphing

Creates rough graph of basic functions in terminal. 

## The Problem

It's often inconvenient to switch between programs while working. Imagine you need to graph something while working in terminal, it would feel clunky to switch to another program.

## How It Works

This program takes a file containing a list of x and y and creates a graph from it. It does this by using awk to modify an empty text-based graph to show the datapoints. Awk is used again to create the graphical graph, and the result is printed to the terminal. 

![System diagram](images/diagram.png)

## MVP Scope
1. Create a file that represents the outline of the graph with row y and column x. A The x and y will represent        column/row 1 to 1. 
2. Uses awk  o place the special characters on the file outline of the graph using a given list of x and y. 
3. Use awk and bash format to turn outline of graph into graph printed to terminal. The graph will be made with         Unicode character U0002588

## Tech Stack

- **Language:** Bash / Awk
- **Libraries:** None
- **External tools:** None

## Setup

1. Clone the repo
2. Make a xy.txt file. Separate x and y with space. y can not exceed the width defined. x can not exceed twice the length defined. Ex if y=10 x=10, y can not exceed 10 and x can not exceed 20.
3. run './graphScript.sh <x> <y>' to make graph. <x> and <y> is the length and width of the graph.

```bash
git clone https://github.com/you/your-project
cd Terminal_Graphing
vim xy.txt
./graphScript.sh 10 10
```

## Usage

```bash
#Creates linear graph
echo "1 1
2 1
3 2
4 2
5 3
6 3
7 4
8 4
9 5
10 5
11 6
12 6
13 7
14 7
15 8
16 8
17 9
18 9
19 10
20 10" > xy.txt
./graphScript.sh 10 10
```

## Roadmap

- [ ] Ability to scale graph to differnt size
- [ ] Allow for other customizations. 
![Eisenhower Matrix](images/Eisenhower_Matrix.png)

## Author

Jack Zheng, [GitHub.](https://github.com/JackZ-1)
