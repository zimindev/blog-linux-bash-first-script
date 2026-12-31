# Your First Bash Script: Variables, if and Loops 📜

![Your First Bash Script: Variables, if and Loops](cover.png)

> Write your first Bash script: shebang, variables and quotes, arguments, if, case, loops, functions and reading input, with a live demo.

📖 Read on the blog: [blog.zimin.dev/bash-script-tutorial-variables-if-loops](https://blog.zimin.dev/bash-script-tutorial-variables-if-loops/)

▶️ Live demo: [zimindev.github.io/blog-linux-bash-first-script](https://zimindev.github.io/blog-linux-bash-first-script/)

Hi, friends! If you typed the same five commands three days in a row, it is time to write them into a file. This is a script: no magic. The demo is a small program that tidies up a folder with downloads.

```bash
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
```

## Create and run

```bash
nano tidy.sh          # write the text
chmod +x tidy.sh      # allow it to run
./tidy.sh
./tidy.sh ~/Desktop   # with an argument
```

The first line `#!/bin/bash` says who should read the file. Without `./` the shell looks for a program only in the folders from `$PATH`.

## Variables

```bash
name="Olena"              # there must be no spaces around =
echo "Hi, $name"
echo "File: ${name}_2027.txt"
today=$(date +%F)         # the output of a command
count=$((count + 1))      # arithmetic
```

In double quotes variables are replaced, in single ones they are not.

## Quotes everywhere

```bash
file="my report.pdf"
rm $file      # deletes "my" and "report.pdf"
rm "$file"    # right
```

Most mistakes in scripts are missing quotes. Make it a habit: `"$variable"`.

## Arguments

- `$1`, `$2`: the first, the second. `"$@"`: all of them.
- `$#`: how many. `$0`: the name of the script.
- `${1:-text}`: a value by default.
- `$?`: the code of the last command, 0 means success.

```bash
if [[ $# -lt 1 ]]; then
  echo "Usage: $0 folder" >&2
  exit 1
fi
```

## Conditions

```bash
if [[ -f $file ]]; then echo "a file"; fi
[[ -d $dir ]]            # a folder exists
[[ -z $text ]]           # empty
[[ $a == "yes" ]]        # texts
[[ $name == *.jpg ]]     # by a pattern, without quotes on the right
(( age >= 18 ))          # numbers
if grep -q root /etc/passwd; then echo "found"; fi
```

`if` simply looks at the code of a command. So any program can stand there, not only brackets.

## Loops

```bash
for i in {1..5}; do echo "$i"; done

for file in *.txt; do
  [[ -e $file ]] || continue      # if there are no such files at all
  echo "$file"
done

while IFS= read -r line; do
  echo "Line: $line"
done < list.txt
```

Do not write `for file in $(ls)`: it will fall apart on the first space.

## Functions

```bash
greet() {
  local name="$1"        # local: do not touch the variable outside
  echo "Hi, $name"
}
greet "Max"
```

A function returns text through `echo` and success or failure through `return`.

## Ask the user

```bash
read -rp "Delete the files? [y/N] " answer
[[ $answer == [yY] ]] || exit 0
```

## Find the mistake

```bash
bash -n tidy.sh      # check the syntax without running
bash -x tidy.sh      # show each command
shellcheck tidy.sh   # advice from an experienced friend
```

[ShellCheck](https://www.shellcheck.net/) works in a browser too and finds the same missing quotes.

## Where Bash ends

Up to a hundred lines, files and running programs: this is Bash. Complex data, tables, API: take Python, PHP or Node.js.

## Code examples

The demo is in `index.html`, `style.css` and `script.js`. It runs a real Linux in the browser with [v86](https://github.com/copy/v86) and the system from [blog-linux-playground](https://github.com/zimindev/blog-linux-playground). All snippets from the article as separate files:

- [01-intro.sh](examples/01-intro.sh)
- [02-create-and-run.sh](examples/02-create-and-run.sh)
- [03-variables.sh](examples/03-variables.sh)
- [04-quotes-everywhere.sh](examples/04-quotes-everywhere.sh)
- [05-arguments.sh](examples/05-arguments.sh)
- [06-conditions.sh](examples/06-conditions.sh)
- [07-loops.sh](examples/07-loops.sh)
- [08-functions.sh](examples/08-functions.sh)
- [09-ask-the-user.sh](examples/09-ask-the-user.sh)
- [10-find-the-mistake.sh](examples/10-find-the-mistake.sh)

---

Author: [Sasha Zimin](https://zimin.dev) · Blog: [blog.zimin.dev](https://blog.zimin.dev)
