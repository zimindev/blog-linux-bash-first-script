if [[ -f $file ]]; then echo "a file"; fi
[[ -d $dir ]]            # a folder exists
[[ -z $text ]]           # empty
[[ $a == "yes" ]]        # texts
[[ $name == *.jpg ]]     # by a pattern, without quotes on the right
(( age >= 18 ))          # numbers
if grep -q root /etc/passwd; then echo "found"; fi
