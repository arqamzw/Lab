# CSC 410 – Scenario-Based Mini Project (All Five Scenarios)

This repository contains separate Flex lexical analyzers for Scenarios A–E in the lab.

## Requirements
On Ubuntu / GitHub Codespaces:
```bash
sudo apt update
sudo apt install flex gcc -y
```

## Build and run
Run these commands inside the relevant scenario folder:

| Scenario | Flex source | Sample input |
|---|---|---|
| A – Student Marks | `student_marks.l` | `student_marks.txt` |
| B – ATM | `atm_scanner.l` | `atm_commands.txt` |
| C – Online Shopping | `shopping_scanner.l` | `orders.txt` |
| D – Smart Home | `smart_home_scanner.l` | `smart_home.txt` |
| E – Payroll | `payroll_scanner.l` | `payroll.txt` |

Example for Scenario A:
```bash
cd scenario_A_student_marks
flex student_marks.l
gcc lex.yy.c -o scanner -lfl
./scanner student_marks.txt
./scanner student_marks_extra.txt
```

For each other scenario, use its matching `.l` file and sample input listed above. Each scenario folder also includes an extra test input.

## Token design
- `DIGIT`: `[0-9]`
- `LETTER`: `[a-zA-Z_]`
- `ID`: `{LETTER}({LETTER}|{DIGIT})*`
- Scenario A: integer and floating-point constants
- Scenario B: `ACCOUNT_[0-9]+` account identifiers
- Scenario C: `ORDER_[0-9]+` order identifiers
- Scenario E: `E[0-9]+` employee identifiers

Keywords are listed before general identifiers. Longer relational operators (`<=`, `>=`, `==`, `!=`) are listed before single-character relational operators. Flex chooses the longest match; when two rules match the same length, the earlier rule wins.

## Scenario coverage
- A: keywords, identifiers, integer/float constants, relational/arithmetic/assignment operators, separators, ignored whitespace/comments and category summary.
- B: ATM command keywords, account IDs, integer amounts, semicolons, unknown characters and counts.
- C: ORDER/PRICE/CANCEL keywords, product identifiers, order IDs, integer quantities/prices, semicolons and unknown characters.
- D: smart-home keywords, identifiers, integers, assignment/relational operators, separators, unknown characters and line numbers.
- E: payroll keywords, employee IDs, identifiers, integers, assignment/arithmetic operators, separators, unknown characters and token summary.

## Submission
Run both the normal and extra input for every scenario. Keep the `.l` source files and input text files in the repository. Capture screenshots of each successful run if your instructor requires output evidence.
