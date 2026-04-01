# DevOps Bash Toolkit Assignment

## Overview
This repository contains a set of Bash scripts developed as part of the TS Academy DevOps Bash Toolkit Assignment.

## Scripts Implemented

### Mandatory Scripts ✅
- *user_info.sh* - Collects user name, age, country with validation and logging
- *system_check.sh* - Displays system resources (disk, memory, CPU), warnings, and top processes
- *file_manager.sh* - Supports create, delete, list, rename operations with logging
- *backup.sh* - Creates compressed backups of directories and maintains only last 5 backups

### Features
- Proper input validation
- Comprehensive logging to logs/ directory
- Error handling
- Clean and commented code

## How to Run

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Examples:
./scripts/user_info.sh
./scripts/system_check.sh
./scripts/file_manager.sh list
./scripts/backup.sh .
