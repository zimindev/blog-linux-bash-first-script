#!/bin/bash
# puts files into folders by type

folder="${1:-$HOME/downloads}"

# prepare an example
mkdir -p "$folder"
touch "$folder"/{cat.jpg,dog.PNG,song.mp3,"my report.pdf",notes.txt,unknown.xyz}

kind_of() {
  case "${1,,}" in
    *.jpg | *.png | *.webp) echo pictures ;;
    *.mp3 | *.flac)         echo music ;;
    *.pdf | *.txt)          echo documents ;;
    *)                      return 1 ;;
  esac
}

moved=0
for file in "$folder"/*; do
  [[ -f $file ]] || continue
  name=$(basename "$file")

  if kind=$(kind_of "$name"); then
    mkdir -p "$folder/$kind"
    mv -n -- "$file" "$folder/$kind/"
    echo "$name → $kind"
    ((++moved))
  else
    echo "$name: I do not know what it is"
  fi
done

echo "Moved: $moved"
tree --noreport "$folder"
