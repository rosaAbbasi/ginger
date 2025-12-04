import argparse
import csv
import logging
import os
import subprocess
import time
import re
import shutil
import random

from parser.parser import parse_smtlib_file
from rules_lists import normalization_rules
from rules_lists import rewrite_rules

round_dec_dig = 4


def run_solver(solver, file_path, timeout):
    if solver == "z3":
        base = ["z3", file_path]
    elif solver == "cvc5":
        base = ["cvc5", "--lang=smt", file_path]
    elif solver == "cvc4":
        base = ["cvc4", "--lang=smt2", file_path]
    elif solver == "mathsat":
        base = ["mathsat", file_path]
    elif solver == "bitwuzla":
        base = ["bitwuzla", file_path]
    else:
        raise ValueError("Unsupported solver.")

    timeout_bin = shutil.which("timeout") or shutil.which("gtimeout")
    if not timeout_bin:
        raise RuntimeError(
            "Neither 'gtimeout' nor 'timeout' found in PATH. "
        )
    cmd = ["time", timeout_bin, f"{timeout}s"] + base

    try:
        result = subprocess.run(cmd, capture_output=True, text=True)

        # GNU `timeout` returns:
        #  - 124 when the command times out (SIGTERM)
        #  - 137 if it ends up SIGKILLing (128 + 9)
        #  - 143 sometimes seen for SIGTERM (128 + 15)
        if result.returncode in (124, 137, 143):
            elapsed = parse_solver_run_time(result.stderr)
            if elapsed < 0:
                elapsed = float(timeout)  # configured timeout
            return "timeout", elapsed

        solver_output = (result.stdout or "").strip()
        if "error" in solver_output.lower() or "error" in result.stderr:
            solver_output = "error"
        # Parse elapsed time from `time`'s stderr
        elapsed = parse_solver_run_time(result.stderr)
        return solver_output, elapsed

    except Exception as e:
        # Any unexpected failure: propagate as error with sentinel time
        return str(e), -1.0


def parse_solver_run_time(solver_output):
    text = solver_output.strip()

    # 1) number followed by 'real'  e.g., '0.12 real'
    m = re.search(r'\b(\d+(?:\.\d+)?)\s*real\b', text, flags=re.IGNORECASE)
    if m:
        return float(m.group(1))

    # 2) GNU time elapsed: [[H:]MM:]SS[.fff]elapsed  e.g., '0:00.00elapsed', '1:02:03elapsed'
    m = re.search(r'(?:(\d+):)?(\d{1,2}):(\d{2})(?:\.(\d+))?\s*elapsed\b', text, flags=re.IGNORECASE)
    if m:
        hours = int(m.group(1) or 0)
        minutes = int(m.group(2))
        seconds = int(m.group(3))
        frac = m.group(4)
        frac_sec = float(f"0.{frac}") if frac else 0.0
        return hours * 3600 + minutes * 60 + seconds + frac_sec

    # 3) 'real 0m0.12s'
    m = re.search(r'\breal\s+(\d+)m(\d+(?:\.\d+)?)s\b', text, flags=re.IGNORECASE)
    if m:
        return int(m.group(1)) * 60 + float(m.group(2))

    return -1.0


def process_smt_file(file_path, output_directory, solvers, csv_writer, rule_log_writer, raw_times_writer, timeout, seed):
    logging.info(f"Processing file: {file_path} with seed {seed}")

    original_results = []
    rewritten_results = []
    norm_applied_rules = []
    rw_applied_rules = []

    # Parse and normalize the SMT file
    smt_program = parse_smtlib_file(file_path)

    # Apply normalization rules
    normalization_start_time = time.time()
    smt_program.replace_spacial_values()
    smt_program.add_special_value_not_asserts()
    smt_program.add_special_value_not_asserts_for_boundary_conditions()
    smt_program.rewrite_consecutively(normalization_rules)
    normalization_elapsed_time = time.time() - normalization_start_time
    norm_applied_rules = smt_program.get_applied_rules()
    logging.info(f"Normalization rules applied: {norm_applied_rules}")

    # Insert check-sat and exit at the end again, if any new asserts are added
    smt_program.order_end_commands()

    # Apply rewriting rules
    smt_program.clear_applied_rules_list()

    # Make a local copy of rewrite_rules and shuffle it deterministically
    shuffled_rewrite_rules = list(rewrite_rules)
    rng = random.Random(seed)      # local RNG, reproducible
    rng.shuffle(shuffled_rewrite_rules)

    rewrite_start_time = time.time()
    # smt_program.rewrite_consecutively(shuffled_rewrite_rules) # No limit on number of applied rules
    smt_program.rewrite_consecutively(shuffled_rewrite_rules, max_rules_applied=2)
    rewrite_elapsed_time = time.time() - rewrite_start_time
    rw_applied_rules = smt_program.get_applied_rules()
    logging.info(f"Rewrite rules applied: {rw_applied_rules}")

    print("rule application is done")
    os.makedirs(output_directory, exist_ok=True)

    # Save the rewritten SMT-LIB file in the output directory
    modified_file_path = os.path.join(output_directory, os.path.basename(file_path))
    with open(modified_file_path, "w") as modified_file:
        modified_file.write(str(smt_program))

    if rw_applied_rules:
        for solver in solvers:
            logging.info(f"Running {solver} on {file_path}")

            # Run solver on original file
            result_o, orig_e_1 = run_solver(solver, file_path, timeout)
            _, orig_e_2 = run_solver(solver, file_path, timeout)
            _, orig_e_3 = run_solver(solver, file_path, timeout)
            _, orig_e_4 = run_solver(solver, file_path, timeout)
            _, orig_e_5 = run_solver(solver, file_path, timeout)
            elapsed_time = (orig_e_1 + orig_e_2 + orig_e_3 + orig_e_4 + orig_e_5) / 5

            original_results.append((solver, result_o, elapsed_time))
            logging.info(f"Original file: {solver} result: {result_o}, time: {elapsed_time} seconds")

            # Raw times row
            raw_times_writer.writerow(
                [os.path.basename(file_path), "original", solver, orig_e_1, orig_e_2, orig_e_3, orig_e_4, orig_e_5])

            # Run solver on the modified file
            result_rw, rw_e_1 = run_solver(solver, modified_file_path, timeout)
            _, rw_e_2 = run_solver(solver, modified_file_path, timeout)
            _, rw_e_3 = run_solver(solver, modified_file_path, timeout)
            _, rw_e_4 = run_solver(solver, modified_file_path, timeout)
            _, rw_e_5 = run_solver(solver, modified_file_path, timeout)
            elapsed_time = (rw_e_1 + rw_e_2 + rw_e_3 + rw_e_4 + rw_e_5) / 5
            rewritten_results.append((solver, result_rw, elapsed_time))
            logging.info(f"Modified file: {solver} result: {result_rw}, time: {elapsed_time} seconds")
            raw_times_writer.writerow(
                [os.path.basename(file_path), "rewritten", solver, rw_e_1, rw_e_2, rw_e_3, rw_e_4, rw_e_5])

        # Log results in the CSV file
        for original, rewritten in zip(original_results, rewritten_results):
            csv_writer.writerow(
                [os.path.basename(file_path), original[0], original[1], round(original[2], round_dec_dig),
                 rewritten[1], round(rewritten[2], round_dec_dig), round(normalization_elapsed_time,
                                                                         round_dec_dig),
                 round(rewrite_elapsed_time, round_dec_dig)])

        # Log applied rules in the separate CSV file
        rule_log_writer.writerow([os.path.basename(file_path), norm_applied_rules, rw_applied_rules])


def main(input_directory, output_directory, solvers, csv_file, rule_log_file, raw_times_file, timeout):
    with open(csv_file, mode='w', newline='') as csvfile, \
            open(rule_log_file, mode='w', newline='') as rulefile, \
            open(raw_times_file, mode='w', newline='') as rawfile:

        csv_writer = csv.writer(csvfile)
        rule_log_writer = csv.writer(rulefile)
        raw_times_writer = csv.writer(rawfile)

        # Write the headers for the CSV files
        csv_writer.writerow(["Filename", "Solver", "Original Result", "Original Time (s)",
                             "Rewritten Result", "Rewritten Time (s)", "Normalization Time (s)", "Rewrite Time (s)"])
        rule_log_writer.writerow(["Filename", "Normalization Rules Applied", "Rewrite Rules Applied"])
        raw_times_writer.writerow([
            "Filename", "Variant", "Solver", "Run1 Time (s)", "Run2 Time (s)", "Run3 Time (s)", "Run4 Time (s)",
            "Run5 Time (s)"
        ])

        file_counter = 0
        # file_counter = 72 # different starting seed
        for root, dirs, files in os.walk(input_directory):
            # Ensure stable directory and file order
            dirs.sort()
            files.sort()

            for file in files:
                if file.endswith(".smt2"):
                    file_counter += 1
                    seed = file_counter

                    file_path = os.path.join(root, file)
                    process_smt_file(file_path, output_directory, solvers, csv_writer, rule_log_writer,
                                     raw_times_writer, timeout, seed)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Apply rewrites to SMT-LIB files, run solvers and log results.")
    parser.add_argument("--input_directory", type=str, required=True, help="Directory containing the original SMT-LIB files")
    parser.add_argument("--output_directory", type=str, required=True, help="Directory where the rewritten SMT-LIB files will be saved")
    parser.add_argument("--solvers", nargs="+", default=["z3", "cvc5", "mathsat", "bitwuzla"], help="List of solvers to use")
    parser.add_argument("--csv_file", type=str, default="smt_solver_results.csv", help="CSV file to store results")
    parser.add_argument("--rule_log_file", type=str, default="smt_solver_rules_log.csv", help="CSV file to log applied rules")
    parser.add_argument("--log_file", type=str, default="smt_solver_log.txt", help="Log file for detailed output")
    parser.add_argument("--raw_times_file", type=str, default="smt_solver_raw_times.csv", help="CSV file to store per-run raw times (3 runs per solver)")
    parser.add_argument("--timeout", type=int, default=300, help="Timeout in seconds for each solver")

    args = parser.parse_args()

    # Set up logging to file based on user input
    logging.basicConfig(filename=args.log_file, level=logging.INFO, format='%(asctime)s - %(message)s')

    main(args.input_directory, args.output_directory, args.solvers, args.csv_file, args.rule_log_file,
         args.raw_times_file, args.timeout)
