use common.nu *
use std/assert
print 'beginning tests'

const base_list = ['captech.client.md' 'family.md' 'family.gregory.md' 'captech.workday.md' 'captech.coaching.md' 'captech.internal.md' 'captech.internal.annual_summary.md' 'captech.md' 'captech.coaching.dane_orie.md']

def test-get-level0 [] {
  let ls = (result-closure $base_list)
  let expected = ['captech.md' 'family.md']
  let actual = (get-level-zero $ls)
  test-equality 'test-level-zero' $expected $actual
}
test-get-level0

def test-get-children [] {
  let ls = (result-closure $base_list)
  let expected = ['family.gregory.md']
  let actual = (get-children 'family.md' $ls)
  test-equality 'test-get-children' $expected $actual
}
test-get-children
def test-get-children_1 [] {
  let ls = (result-closure $base_list)
  let expected = ['captech.coaching.dane_orie.md']
  let actual = (get-children 'captech.coaching.md' $ls)
  test-equality 'test-get-children' $expected $actual
}
test-get-children_1

def test-get-children-2 [] {
  let ls = (result-closure $base_list)
  let expected = ['captech.client.md' 'captech.coaching.md' 'captech.internal.md' 'captech.workday.md']
  let actual = (get-children 'captech.md' $ls)
  test-equality 'test-get-children-2' $expected $actual
}
test-get-children-2

def test-get-file-name-with-no-periods [] {
  let input = "Mark is a good. guy"
  let actual = (build-file-name $input)
  let expected = "mark_is_a_good_guy.md"
  test-equality 'test-get-file-name-with-no-periods' $expected $actual
}
test-get-file-name-with-no-periods

def test-get-file-name-with-a-parent [] {
  let input = 'mark is a good guy'
  let expected = 'family.mark_is_a_good_guy.md'
  let actual = ('family.md' | build-file-name $input)
  test-equality 'test-get-file-name-with-a-parent' $expected $actual
}
test-get-file-name-with-a-parent

def test-get-file-name-with-a-parent-deeply-nested [] {
  let input = 'meeting on nov 3'
  let expected = 'captech.coaching.dane_orie.meeting_on_nov_3.md'
  let actual = ('captech.coaching.dane_orie.md' | build-file-name $input)
  test-equality 'test-get-file-name-with-a-parent-deeply-nested' $expected $actual
}
test-get-file-name-with-a-parent-deeply-nested

### Util Methods
def test-equality [test expected actual] {
  if $expected != $actual {
    print $"Test_fail: ($test):"
    print $"Expected: ($expected)"
    print $"Got: ($actual)(ansi reset)"
    return false
  }
  print $"(ansi green1)($test) passed(ansi reset)"
  true
}

def result-closure [words: list<string>] {
  {|| $words | each { {name: $in} } }
}
