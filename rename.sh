#!/bin/bash
shopt -s nullglob

function instructions() {
    echo ""
    echo "Usage: ./rename.sh [directory]"
    echo "The files are required to have the same extension e.g (txt, png, jpg, html)."
}

# Use argument or current directory
dir="${1:-.}"

if [ ! -d "$dir" ]; then
    echo "Error: Directory '$dir' does not exist."
    instructions
    exit 1
fi

instructions

read -r -p "Enter extension for each file: " ext
read -r -p "Enter new name of each file: " name

counter=0

for file in "$dir"/*.$ext; do
    ((counter++))
    dirname=$(dirname "$file")
    newName="${dirname}/${counter}_${name}.${ext}"
    mv "$file" "$newName"
done

if [ $counter -eq 0 ]; then
    echo "No files found with extension: $ext in $dir"
else
    echo "Total files renamed: $counter"
    echo "Renaming done."
fi
shopt -s nullglob

function instructions() {
    echo ""
    echo "The files is required to have the same extension e.g (txt, png, img, html)."
}

instructions

read -r -p "Enter extension for each file: " ext
read -r -p "Enter new name of each file: " name
read -r -p "Enter folder name: (Enter if current directory): " folder

directory="${folder:-.}"

for file in *.$ext; do
    ((counter++))
    newName="${counter}_${name}.${ext}"
    echo $directory
    mv "$directory/$file" "$directory/$newName"
done

echo "Total file renamed: $counter"
echo "Renaming done."

