# FPGA ANN Accelerator

Fixed-point FPGA implementation of a trained artificial neural network for the
`Power_Quality_Data.csv` dataset. The model is trained in Python/PyTorch and the
weights are exported into VHDL as signed 16-bit fixed-point constants.

## Repository Layout

```text
.
├── data/
│   └── Power_Quality_Data.csv
├── hdl/
│   ├── ann_accelerator.vhd
│   ├── mac.vhd
│   ├── weights.vhd
│   ├── weights_memmory.vhd
│   └── TB_accelerator.vhd
└── notebooks/
    └── training_algorithm.ipynb
```

## Model

The trained network has this structure:

```text
11 inputs -> 32 -> 8 -> 4 -> 1 output logit
```

Hidden layers use ReLU. The last layer produces one logit because the notebook
uses `BCEWithLogitsLoss`. The hardware class decision is equivalent to sigmoid:

```text
sigmoid(logit) >= 0.5  <=>  logit >= 0
```

So `class_out = '1'` means class 1, and `class_out = '0'` means class 0.

## Architecture

```mermaid
flowchart LR
    X[11 fixed-point inputs<br/>Q8 signed] --> C[Layer controller]
    C --> R[Weight ROM<br/>weights.vhd]
    R --> M[5 parallel MAC units]
    C --> M
    M --> A[Accumulator sum + bias]
    A --> L0[Layer 0 ReLU<br/>32 activations]
    L0 --> L2[Layer 2 ReLU<br/>8 activations]
    L2 --> L4[Layer 4 ReLU<br/>4 activations]
    L4 --> L6[Final logit<br/>1 output]
    L6 --> S[Sigmoid threshold<br/>logit >= 0]
    S --> Y[class_out]
```

The accelerator uses 5 MAC lanes per neuron. Each lane receives one activation
and one weight, and the five partial accumulators are summed before adding the
bias.

```mermaid
flowchart TD
    Start[start] --> Idle[IDLE]
    Idle --> Clear[CLEAR_MAC]
    Clear --> SetAddr[SET_ADDR<br/>5 weight addresses]
    SetAddr --> WaitRom[WAIT_ROM]
    WaitRom --> MacRun[MAC_RUN<br/>5 products per step]
    MacRun --> MoreInputs{More inputs?}
    MoreInputs -- yes --> SetAddr
    MoreInputs -- no --> Store[STORE_NEURON<br/>sum lanes + bias]
    Store --> MoreNeurons{More neurons/layers?}
    MoreNeurons -- yes --> Clear
    MoreNeurons -- no --> Done[FINISHED<br/>done = 1]
```

## Fixed-Point Format

Inputs and weights are signed Q8-style fixed-point integers using scale `256`.

Python conversion:

```python
scale = 256
x_fixed = [round(v * scale) for v in values_to_check[:-1]]
```

Example row:

```python
[0.7347657787, 1.6180174675, -0.7126898481, 0.6126279477,
 0.2561111457, 0.5421008214, 0.9587598034, 0.7175929568,
 -0.2182408571, 0.2371072469, 0.1685066862]
```

becomes:

```text
[188, 414, -182, 157, 66, 139, 245, 184, -56, 61, 43]
```

The HDL input ports expect these already-scaled integers. The accelerator does
not multiply inputs by 256 internally.

## HDL Outputs

`ann_accelerator.vhd` exposes:

```vhdl
y_out     : out signed(31 downto 0);
class_out : out std_logic;
done      : out std_logic;
```

`y_out` is the final logit in Q8 fixed-point:

```text
real_logit = y_out / 256
```

`class_out` is valid when `done = '1'`.

## Simulation

From the `hdl/` folder in ModelSim/Questa:

```tcl
vlib work
vcom -work work -2002 -explicit -stats=none weights.vhd weights_memmory.vhd mac.vhd ann_accelerator.vhd TB_accelerator.vhd
vsim -c -do "run -all; quit" work.tb_ann_accelerator
```

Expected testbench report for the included sample vector:

```text
ANN logit Q8 = 2076, sigmoid class = '1'
```

This corresponds to a real logit of approximately:

```text
2076 / 256 = 8.109375
```

The detailed waveform/result notes are stored in
[`results/simulation_result.md`](results/simulation_result.md).

## Timing

With the 5-MAC design and a 10 ns testbench clock, the full forward pass takes
about 620 cycles, or roughly 6.2 microseconds at 100 MHz. The output should be
sampled only after `done` goes high.
