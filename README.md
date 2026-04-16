# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Lance Thrall    Calvin McKee
## Summary
In this lab we built two different implementations of a finite state machine, one using a onehot approach and the other using a binary approach. These resulted
in a machine that changes state according to the previous state and an input. The onehot implementation used flip flops for each state while the binary used flipflops to control
individual bits.
## Lab Questions

### Compare and contrast One Hot and Binary encodings
One Hot encodings are easier to implement but require more flip flops. With a state table you can more easily figure out the logic for switching states but this
solution does not scale well due to the requiring of a flip flop for each state. Binary encodings control the state based on a binary array. The logic is then controlled with
flip flops for each bit. This can be more difficult to derive equations for, but is much more efficient due to the lower flip flop count.

### Which method did your team find easier, and why?
The One Hot encoding was easier as we didn't even need Kmaps to find working equations. The binary encoding wouldn't have been too difficult but we accidentally started
with our A state as 001 rather than 000 leading us to have to restart the entire equation finding process.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
In any situation with many states you would want to use binary encoding due to the much more efficient scaling of flip flops required per state. Binary only
adds new flip flops when the number of states requires a new digit while One Hot scales linearly with the number of states.

