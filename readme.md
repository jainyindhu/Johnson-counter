Johnson Counter Using Verilog

📌 Project Overview

This project implements a 4-bit Johnson Counter using Verilog HDL.

A Johnson Counter, also known as a Twisted Ring Counter, is a shift register in which the inverted output of the last flip-flop is connected to the input of the first flip-flop.

A 4-bit Johnson Counter produces 2⁴ = 8 unique states.

🎯 Objectives

- Design a 4-bit Johnson Counter using Verilog HDL.
- Understand the working principle of a Johnson Counter.
- Implement synchronous shifting using a clock signal.
- Verify the design using a Verilog testbench.
- Observe the counter sequence using waveform simulation.

🛠️ Technologies Used

- Verilog HDL
- Digital Electronics
- Icarus Verilog / ModelSim / Vivado
- GTKWave
- GitHub

📂 Project Structure

johnson-counter/
│
├── README.md
├── johnson_counter.v
├── johnson_counter_tb.v
└── simulation/
    └── johnson_counter_waveform.png

⚙️ Working Principle

The Johnson Counter is constructed using a shift register.

For a 4-bit counter, the inverted value of the most significant bit is fed back to the least significant bit.

The counting sequence is:

0000
0001
0011
0111
1111
1110
1100
1000
0000

Therefore, the counter has 8 unique states.

State Sequence

Clock| Output
Reset| 0000
1| 0001
2| 0011
3| 0111
4| 1111
5| 1110
6| 1100
7| 1000
8| 0000

💻 Verilog Design

The main design file is "johnson_counter.v".

The design contains:

- "clk" – Clock input
- "reset" – Reset input
- "q[3:0]" – 4-bit counter output

🧪 Testbench

The testbench "johnson_counter_tb.v":

1. Generates a clock signal.
2. Applies reset.
3. Releases reset.
4. Allows the Johnson Counter to run.
5. Displays the counter output.
6. Generates waveform data for simulation.

▶️ Simulation Using Icarus Verilog

Step 1: Compile the design and testbench

iverilog -o johnson_counter_sim johnson_counter.v johnson_counter_tb.v

Step 2: Run the simulation

vvp johnson_counter_sim

Step 3: Generate waveform

Add the following line to the testbench if waveform generation is required:

$dumpfile("johnson_counter.vcd");
$dumpvars(0, johnson_counter_tb);

Then compile and run:

iverilog -o johnson_counter_sim johnson_counter.v johnson_counter_tb.v
vvp johnson_counter_sim

Step 4: Open waveform using GTKWave

gtkwave johnson_counter.vcd

📊 Expected Result

The output should follow the Johnson Counter sequence:

0000 → 0001 → 0011 → 0111 → 1111 → 1110 → 1100 → 1000 → 0000

The waveform should show the output changing on every rising edge of the clock.

🌐 Applications

Johnson Counters are used in:

- Sequence generation
- Timing circuits
- Frequency division
- Digital control circuits
- Counter circuits
- Ring counter applications
- Digital communication systems

✅ Conclusion

A 4-bit Johnson Counter was successfully designed and verified using Verilog HDL. The simulation confirms that the counter generates 8 unique states, demonstrating the correct operation of the twisted-ring counter.

👩‍💻 Author

JAINY INDHU

Electronics and Communication Engineering Student