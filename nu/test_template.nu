#!/usr/bin/env -S nu --stdin
def main [] {
  let method = ($in| str trim | str kebab-case | str downcase)
$"def ($method) [] {
  let input = 
  let expected = 
  let actual = 
  test-equality '($method)' $expected $actual
}
($method)
"
}
