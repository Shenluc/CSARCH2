# CSARCH2 – x86-64 vs. C Dot Product Kernel Benchmark

## i. Comparative Execution Times & Performance Analysis

### Debug Mode (`-O0 -g`, Optimization Disabled)

| Implementation | $2^{20}$ Vector Size | $2^{24}$ Vector Size | $2^{28}$ Vector Size |
| :--- | :---: | :---: | :---: |
| **C** | 2.2972 | 36.6788 | 564.7006 |
| **x86-64 Assembly** | 0.7558 | 12.2741 | 209.4920 |
| **Assembly Speedup** | **67.10%** | **66.54%** | **62.90%** |

### Release Mode (`-O2`, GCC Optimization Enabled)

| Implementation | $2^{20}$ Vector Size | $2^{24}$ Vector Size | $2^{28}$ Vector Size |
| :--- | :---: | :---: | :---: |
| **C** | 0.6060 | 12.2883 | 248.6696 |
| **x86-64 Assembly** | 0.6073 | 14.6069 | 197.9314 |
| **Performance Difference** | C faster by **0.21%** | C faster by **15.87%** | Asm faster by **20.40%** |

> **Speedup Formula:** $\frac{\text{Time}_{\text{C}} - \text{Time}_{\text{Asm}}}{\text{Time}_{\text{C}}} \times 100$

### Performance Analysis
* **Debug Mode (`-O0 -g`):** With compiler optimizations disabled, the x86-64 Assembly kernel consistently outperforms C across all vector sizes, reducing execution time by roughly **63% to 67%**. Because GCC emits unoptimized stack-heavy memory operations in debug mode, hand-written Assembly registers provide a substantial speed advantage.
* **Release Mode (`-O2`):** With GCC optimizations enabled, neither implementation guarantees faster execution across every workload. C performs marginally faster on the smallest vector size ($2^{20}$ by `0.21%`) and noticeably faster at $2^{24}$ (`15.87%`), whereas x86-64 Assembly pulls ahead on the largest vector size ($2^{28}$ by `20.40%`). Across repeated runs, overall performance between `-O2` C and x86-64 Assembly is roughly equivalent.

---

## ii-iii. Program Output & Correctness Check (C Kernel & Assembly Kernel)

Both the C and x86-64 implementations produced identical dot product results across all tested vector sizes ($2^{20}$, $2^{24}$, and $2^{28}$).

### Debug Mode Output (`-O0 -g`)
![Debug Output](../Debug.png)

### Release Mode Output (`-O2`)
![Release Output](../Release.png)

---

## iv. Video Demonstration (Source Code, Compilation & Execution)

A 5–10 minute walkthrough covering the C and x86-64 Assembly source code, compilation flags (`-O0 -g` and `-O2`), and live execution benchmarks:

* **Video Link:** [Watch Demonstration Video](https://drive.google.com/file/d/1TUzHsoRMvjuwzXHPPeAg9Ws-P8pLdbBz/view?usp=sharing)
