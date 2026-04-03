# Simple Backup Script
---
## Overview

The Simple Backup Script  is a script to create and restore backups
## Features

- Compress and create a backup of a directory.
- The backup name is based on date and time to create  unique names and add prefix backup.
- Restore the last full backup .
- Uses options and sub-options to specify the source and target directories .

## Prerequisites

- Bash Shell.
- <mark style="background:rgba(101, 108, 118, 0.2);">tar</mark> command available on Unix/Linux systems.
- Memory Availability.

## Usage

1.Make the script executable

`chmod  +x ./backup.sh`

2.Sintax: 

```
./backup.sh -Backup script to create and restore backups
./backup.sh [MODE][OPTIONS]
[MODE]
Usage:
    -c --create Create a backup
    -r --restore Restore a the last backup

[OPTIONS]

Create Options:
    
    -s Source directory to backup
    -b Backup directory

Restore Options:
     
    -b Backup directory  
    -t Target directory to restore


Examples:
 ./backup.sh -c #Create a backup in the default directory.
 ./backup.sh -c -s /path/to/source #Create a backup of a specific directory.
 ./backup.sh -c -b /path/to/backup #Create a backup in a specific directory.
 .backup.sh -c -s /path/to/source -b /path/to/backup  

 ./backup.sh -r Restore a backup in the default directory.
 ./backup.sh -r -b /path/to/backup #Restore the latest backup of a specific directory.
 ./backup.sh -r -t /path/to/target #Restore a backup in a specific directory.
 .backup.sh -r -b /path/to/backup -t /path/to/target

```


