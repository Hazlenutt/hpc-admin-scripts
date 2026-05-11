# hpc-admin-scripts
Core bash scripts for HPC administration (using Claude)

🔧 Stage 1 — Bash Fundamentals (Warm-up)
Exercise 1.1 — Disk usage reporter
Write a script that:

Accepts a directory path as an argument
Prints the top 5 largest files/subdirectories
Exits with an error message if no argument is given or the path doesn't exist

Exercise 1.2 — User audit script
Write a script that:

Lists all users with a UID ≥ 1000 (real users, not system accounts)
Shows their home directory and whether it actually exists on disk
Outputs a warning line for any user whose home dir is missing


🔁 Stage 2 — Loops, Conditionals & Functions
Exercise 2.1 — Batch file organizer
Write a script that:

Takes a source directory as input
Moves .log files older than 7 days into an archive/ subdirectory
Prints a summary of how many files were moved

Exercise 2.2 — Service health checker
Write a script that:

Accepts a list of service names as arguments (e.g., ./check_services.sh sshd crond firewalld)
Checks whether each is active using systemctl
Prints a color-coded status (green = running, red = stopped)


📊 Stage 3 — Log Parsing & Reporting (HPC-relevant)
Exercise 3.1 — Failed login report
Write a script that:

Parses /var/log/secure (or auth.log)
Counts failed SSH login attempts per username
Outputs a sorted report (most attempts first)

Exercise 3.2 — Job log summarizer (simulates HPC log work)
I'll give you a sample SLURM-style log to parse. Write a script that extracts: job ID, user, status (COMPLETED/FAILED), and run time.

⚙️ Stage 4 — SLURM-Specific Scripts
Exercise 4.1 — Queue snapshot
Write a script that runs squeue and formats output into a readable per-user summary (job count, total nodes requested).
Exercise 4.2 — Job submission wrapper
Write a script that generates and submits a basic SLURM batch script with variables for job name, nodes, cores, and walltime — passed as arguments.

How would you like to work through this? A few options:

Guided — I give you hints and review your code as you go
Challenge mode — You write it, paste it here, I give feedback
Show me first — I show you a worked example, then give you a similar one to try
