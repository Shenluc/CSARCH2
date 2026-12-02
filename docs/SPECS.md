### General Directions:
1. If this is assigned to a group, only **one** member will submit.
2. **Submissions:**
   * **1st Attempt:** A screenshot of the specifications.
   * **2nd Attempt:** A `.zip` file containing these five items:
     1. C code
     2. ASM code
     3. Batch script to assemble, compile, and run
     4. Screenshot of the specifications
     5. Screenshot of 1 working test case
3. Write the names of all group members as a comment at the top of both the C and ASM code.
4. Follow the directions found in the specifications below.
5. Take a screenshot of your project specification for reference purposes. *(Note: The first project specification given is your official specification regardless of the number of attempts).*

---

### Project Specifications:
Write the kernel in **(1) C program** and **(2) x86-64 assembly language**. The kernel is to perform a dot product between vector `A` and vector `B` and place the result in `sdot`.

* **Required:** Use functional scalar SIMD registers.
* **Required:** Use functional scalar SIMD floating-point instructions.

**Input:** 
* Scalar variable `n` (integer) contains the length of the vector.
* Vectors `A` and `B` are both double-precision floats. 
* Scalar `sdot` is a double-precision float.

**Process:** 
$$\text{sdot} = \sum_{i=1}^{n} a_i b_i = a_1 b_1 + a_2 b_2 + \dots + a_n b_n$$

**Output:** 
* Store the result in memory location `sdot`. 
* Display the result for all versions of the kernel (i.e., C and x86-64).

### Notes & Requirements:
1. **Main Program:** Write a C main program to call the kernels of the C version and x86-64 assembly language.
2. **Timing:** Time the kernel portion only, for both **Debug mode** and **Release mode**.
3. **Vector Sizes:** For each kernel version, time the process for vector sizes $n = 2^{20}, 2^{24}, \text{ and } 2^{30}$. *(Note: If $2^{30}$ is impossible due to memory limits, you may reduce it to the point your machine can support, e.g., $2^{28}$ or $2^{29}$).*
4. **Averaging:** You must run each version at least **20 times** to get the average execution time.
5. **Initialization:** For the data, you may initialize each vector with the same or different random values.
6. **Correctness Check:** You will need to check the correctness of your output. Using the C version as your "sanity check answer key," verify the output of the x86-64 version against the C version and output the status correspondingly (e.g., *"The x86-64 kernel output is correct"*).
7. **GitHub Submission** *(ensure the repository is publicly accessible)*:
   * **a.) GitHub README** containing the following (for x86-64):
     * **i.)** Comparative execution times and a short performance analysis of the kernels.
     * **ii.)** A screenshot of the program output with the correctness check (C).
     * **iii.)** A screenshot of the program output, including the correctness check (x86-64).
     * **iv.)** A short video (5–10 mins) showing your source code, compilation, and execution of the C and x86-64 programs.
   * **b.) Visual Studio Project Folder:** Must contain complete files (source code: C, x86-64, and all other required project files) so others can load and execute your program.
