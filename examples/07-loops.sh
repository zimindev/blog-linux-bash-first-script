for i in {1..5}; do echo "$i"; done

for file in *.txt; do
  [[ -e $file ]] || continue      # if there are no such files at all
  echo "$file"
done

while IFS= read -r line; do
  echo "Line: $line"
done < list.txt
