# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

### Compare and contrast One Hot and Binary encodings
  * In one hot encoding, each state has a unique value representing it, whereas binary
    encoding uses binary number as the inditifying tag for each state. That means, for
    each state, there are fewer larger value that need to be represented, since
    one hot represents states like 001, 010, 100 and binary as 001, 010, 011.

### Which method did your team find easier, and why?
  * The One Hot method felt easier, since it feel more direct than the binary encodings.
    Each state had a different value that we could easily use for our output, whereas the
    binary implementation needed the kmaps to find the relations between the states and
    output.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
  * One hot is better for speed, but bonary uses less resources due to how the states
    are represented. Binary uses less D-FFs compared to one hot, but the logic of binary
    often leads to invalid states that don't need to be represented / will never be reached.

