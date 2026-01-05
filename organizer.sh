#!/bin/bash

#create directory variable from argument
directory="$1"

#loop through directory
for i in "$directory"/*; do
	echo "Processing: $i"
	
	#check if object is a file and create directory based on extension
	if [ -f $i ]; then
		filenext=$(echo "$i" | awk -F'.' '{ print $NF }')
		new_dir="${directory}/${filenext}"
		echo "$new_dir"

		#check if directory exists and create directory if it doesn't
		if [ -d "$new_dir" ]; then
			echo "Directory already exist."
		else
			mkdir $new_dir
			echo "Directory $filenext has been created."
		fi

		#move file to new directory based on extension
		mv $i $new_dir
		echo "$i has been moved to $new_dir"
	fi
done


