# Ginger

Ginger is a Python framework for metamorphic testing of SMT solvers on the SMT-LIBv2 floating-point theory. Starting from SMT-LIBv2 floating-point benchmarks, Ginger applies semantics-preserving normalization and rewrite rules, executes SMT solvers on both the original and transformed benchmarks, and compares their performance to identify potential performance issues.

This repository contains the source code for Ginger.

## SEFM 2026 Artifact

The complete artifact accompanying the manuscript

> **Metamorphic Testing for Floating-Point Performance Issues in SMT Solvers**  
> Rosa Abbasi and Eva Darulova

is available on Zenodo:

**https://doi.org/10.5281/zenodo.21500108**

The Zenodo artifact includes:

- the complete Ginger source code;
- an Ubuntu 24.04 LTS virtual machine (OVA) with all required software and SMT solvers pre-installed;
- all benchmark suites used in the evaluation;
- experiment scripts for reproducing the results;
- the **Artifact Description** PDF containing detailed instructions for reproducing every experiment, expected outputs, generated figures, and execution times.

For reproducing the experiments reported in the accompanying manuscript, we recommend using the complete artifact available on Zenodo rather than this GitHub repository alone, as the virtual machine provides a fully configured and tested execution environment.
