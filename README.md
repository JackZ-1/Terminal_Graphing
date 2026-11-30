# Terminal_Graphing

Creates rough graph in terminal. 

## The Problem

It's often inconvenient to switch between programs while working. Imagine you need to graph something while working in terminal, it would feel clunky to switch to another program.

## How It Works

This program takes a file containing a list of x and y and creates a graph from it. It does this by using awk to modify an empty text-based graph to show the datapoints. The graph is printed to the terminal. 

![System diagram](images/diagram.png)

## MVP Scope
1. Create a file that represents the outline of the graph with row y and column x. A The x and y will represent        column/row 1 to 1. 
2. Uses awk  to indenfiy datapoint on a graph using a given list of x and y. 
3. Use awk to modify graph to show datapoints. Output graph to the terminal. 

## Tech Stack

- **Language:** Bash / Awk
- **Libraries:** None
- **External tools:** None

## Setup

1. Clone the repo
2. Make sure graphScript.sh is executable
3. Make a xy.txt file. Separate x and y with space. y can not exceed the width defined. x can not exceed twice the length defined. Ex if y=10 x=10, y can not exceed 10 and x can not exceed 20.
4. run './graphScript.sh' to make graph. 

```bash
git clone https://github.com/JackZ-1/Terminal_Graphing
cd Terminal_Graphing
chmod +x graphScript
vim xy.txt
./graphScript.sh
```

## Usage
1. There is also a makefile that show some example graphs
2. Make sure you have make installed. Run make -- version. If you don't have make, follow the install instructions in terminal.
3. cd into src, the directory with Makefile
4. run the follwing make commands to get some example graphs.
5. You can run ./graphScript.sh -h for usage detail. 
```bash
cd Terminal_Graphing/src
make -- version
#Creates linear graph
make linear
#Creates a rainbow
make rainbow
#Creates a parabola
make parabola
./graphScript.sh -h
```
## Video Walkthrough
https://drive.google.com/file/d/11sNCRFtP07CPh7n5Z8rQikdenoBLGkTU/view?usp=sharing
## Roadmap

- [✓] Ability to scale graph to differnt size 
- [✓] Allow for other customizations. 
![Eisenhower Matrix](images/Eisenhower_Matrix.png)

## Author

Jack Zheng, [GitHub.](https://github.com/JackZ-1)

