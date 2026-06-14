# Homework 1 - Bash Scripts and GitHub Classroom

## Team Members
* **Martin Ezequiel Grimberg** 


====================================================================

Developed Scripts Assignment:

This repository contains 5 custom automated utility Bash scripts developed for this assignment. All scripts are located within the 'scripts/' directory, include the mandatory '#!/bin/bash' Shebang, and have been granted executable permissions via 'chmod +x'.

--------------------------------------------------------------------

1. Internet Connectivity Check (internet_check.sh)
- Description: Tests network connection reliability by pinging an external public DNS host.
- Outputs: Displays a color-coded status message on the terminal (Green for success, Red for failure) and appends a timestamped log entry to a persistent file named 'internet_status.log'.
- Usage:
./scripts/internet_check.sh

--------------------------------------------------------------------

2. Random Password Generator (password_generator.sh)
- Description: Securely generates a compliance-ready 10-character password.
- Requirements Met: Dynamically guarantees the inclusion of at least one uppercase letter, one lowercase letter, one numeric digit, and one special character. It uses entropy from /dev/urandom for true randomness and shuffles the character sequence before output.
- Usage:
./scripts/password_generator.sh

--------------------------------------------------------------------

3. Live Weather Fetcher (weather_fetcher.sh)
- Description: Retrieves real-time regional weather updates using an external API wrapper (wttr.in) tailored for clean terminal displays.
- Execution: Supports both direct command-line arguments or interactive input prompting if no argument is passed.
- Usage:
./scripts/weather_fetcher.sh
./scripts/weather_fetcher.sh "Tel Aviv"

--------------------------------------------------------------------

4. Open Ports Scanner (port_scanner.sh)
- Description: A native, dependency-free network utility designed to check for standard open TCP listening ports on a designated target host.
- Implementation: Utilizes Bash's built-in /dev/tcp virtual device abstraction layer instead of external tools like nmap.
- Usage:
./scripts/port_scanner.sh

--------------------------------------------------------------------

5. Current User Information (user_info.sh)
- Description: Extracts environmental metrics from the current active user session using standard Linux/POSIX core system utilities.
- Outputs: Displays the active username, primary home directory path, default configured shell, and associated user group memberships.
- Usage:
./scripts/user_info.sh

====================================================================

Setup and Verification Instructions:

1. Clone the repository down to your local environment.
2. Apply execution permissions across all script targets inside the project directory:
chmod +x scripts/*.sh
3. Execute any script from the project root directory using its relative path.