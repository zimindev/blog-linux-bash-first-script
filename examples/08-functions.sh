greet() {
  local name="$1"        # local: do not touch the variable outside
  echo "Hi, $name"
}
greet "Max"
