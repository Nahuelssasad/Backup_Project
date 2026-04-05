#!/usr/bin/env bash

# Default directories

BACKUP_DIR="${BACKUP_DIR:-/home/$USER/backup}"
SOURCE_DIR="${SOURCE_DIR:-./}"
TARGET_DIR="${BACKUP_TARGET:-./}"


#Functions

backup()
{
	#name backup
	BACKUP_NAME="backup_$(date +%Y-%d-%m_%H-%M-%S).tar.gz"

	#Create backup directory if it does not exist
	mkdir -p "$BACKUP_DIR"
	#Create backup
	tar --exclude="tmp" --exclude="$BACKUP_DIR" -czf "$BACKUP_DIR"/"$BACKUP_NAME" -C "$SOURCE_DIR" .
	echo "SUCESS:Backup $BACKUP_NAME created in $BACKUP_DIR"
}
restore_latest_backup()
{

	#Get the latest backup
	LATEST_BACKUP=`find $BACKUP_DIR` -name "backup*tar.gz" -exec basename {} \; | sort -r | head -1`
	
	if [-z "$LATEST_BACKUP"];then
		echo "ERROR:No backup files found in $BACKUP_DIR" >&2
		exit 1
	fi
	#Restore latest backup
	
	tar -xzf "$BACKUP_DIR"/"$LATEST_BACKUP" -C "$TARGET_DIR"
	echo "RESTORE backup $LATEST_BACKUP in $TARGET_DIR" 


}

#Main function

main()
{
case $1 in

	-c | --create)
		shift
		while getopts ":s:b:" opt; do
			
			case $opt in

				s)
					SOURCE_DIR=$OPTARG
					;;
				b)
					BACKUP_DIR=$OPTARG
				
					;;

				\?)
					echo "Invalid Option -$OPTARG" >&2
					exit 1
					;;
				:)
					echo "Option $OPTARG:Requires argument" >&2
					exit 1
					;;
			esac
		done
		echo "MODE:Start creating backup....."
		backup
		echo "Done!!"
		exit 0;
		;;
	
	-r | --restore)

		shift
		while getopts ":t:b:" opt;do

			case $opt in

				t)
					TARGET_DIR=$OPTARG
					;;

				b)
					BACKUP_DIR=$OPTARG
					;;

				\?)
					echo "Invalid Option -$OPTARG" >&2
					exit 1
					;;
				:)
					echo "Option $OPTARG:Requires argument" >&2
					exit 1
			
					;;
			esac
		done

		echo "Mode:Start restoring latest backup"
		restore_latest_backup

		echo "Done!!"
		exit 0
	
		;;

	*)
		echo "Script require a option(-c or -r)" >&2
		exit 1
		;;
esac

}
main "$@"



