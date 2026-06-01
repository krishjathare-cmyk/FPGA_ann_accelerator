# Simulation Result

This result is from the 5-MAC ANN accelerator testbench using the fixed-point
input vector generated from dataframe row 40.

## Input Vector

The original floating-point values were scaled by `256` in Python and passed to
the HDL as signed 16-bit fixed-point integers:

```text
x0  = 188
x1  = 414
x2  = -182
x3  = 157
x4  = 66
x5  = 139
x6  = 245
x7  = 184
x8  = -56
x9  = 61
x10 = 43
```

## Final HDL Output

At the end of the forward pass:

```text
y_out     = 2076
class_out = 1
done      = 1
```

`y_out` is the final Q8 fixed-point logit:

```text
real_logit = 2076 / 256 = 8.109375
```

The final class is produced using the sigmoid threshold rule:

```text
sigmoid(logit) >= 0.5  <=>  logit >= 0
```

Since the logit is positive, the predicted class is:

```text
class_out = 1
```

## Layer Activations Visible In Waveform

The waveform confirms that the full network has progressed through the final
layer:

```text
layer_idx  = 3
neuron_idx = 0
state      = IDLE
result_reg = 2076
class_reg  = 1
```

Visible hidden-layer values include:

```text
layer0_out = {153, 211, 353, 0, 0, 347, 0, 401, 0, 0, 407, 0, 307, 0, 378, 279, 132, 0, ...}
layer2_out = {0, 0, 0, 1099, 565, 0, 724, 0}
layer4_out = {0, 882, 1201, 1389}
```

