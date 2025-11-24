
const sep = "."

export def file-names-split [ls: closure] {
  do $ls | get name | file-names-parse-split
}

def file-names-parse-split [] {
  sort | each { file-name-parse-split }
}

def file-name-parse-split [] {
  path parse | split-stem
}

def split-stem [] {
  update stem ($in.stem | split row $sep)
}

def join-stems-path-join [] {
  each { join-stem | path join }
}

def join-stem [] {
  update stem ($in.stem | str join $sep)
}

def stem-length [] {
  $in.stem | length
}

export def get-level-zero [ls: closure] {
  file-names-split $ls | where ($it | stem-length) == 1 | join-stems-path-join
}

const none_kind = 'none'
export def get-children [parent: string ls: closure] {
  if ($parent == $none_kind) { return (get-level-zero $ls)}
  let split_files = (file-names-split $ls)
  let split_parent = ($parent | file-name-parse-split)
  $split_files | where {
    ($split_parent | stem-length) + 1 == ($in | stem-length) and ($in.stem | first ($split_parent | stem-length)) == $split_parent.stem
  } | join-stems-path-join
}

export def build-file-name [words: string] {
  let parent_file = $in
  let new_file_name = ($words | str replace -a '.' '' | str snake-case)

  mut new_file = {
    parent: ''
    stem: [$new_file_name]
    extension: "md"
  }
  if ($parent_file != 'none') {
    let split_parent = ($parent_file | file-name-parse-split)
    let new_stem = ($new_file.stem | prepend $split_parent.stem)
    $new_file = ($new_file | update stem $new_stem)
  }
  $new_file | join-stem | path join
}


const child_kind = 'child'
const parent_kind = 'parent'
const none_kind = 'none'

export def note-new [dir: string ls: closure] {
  mut selected = {file: null kind: $child_kind}
  mut parent = {file: $none_kind kind: $parent_kind}
  while ($selected.kind == $child_kind) {
    let children = (get-children $parent.file $ls | each { {file: $in kind: $child_kind} })
    let options = ($parent | append $children)
    $selected = ($options | input list -f -d file "Select Parent: ")
    $parent = ($selected | merge {kind: $parent_kind})
  }
  let file_name = ($selected.file | build-file-name (input "File Name: "))
  let file_path = ($dir | path join $file_name)
  $"# ($file_name) (date now | format date '%F')" | save $file_path
  hx $file_path
}

export def note-edit [dir: string ls: closure] {
  mut selected = {file: null kind: $child_kind}
  mut parent = {file: $none_kind kind: $parent_kind}
  while ($selected.kind == $child_kind) {
    let children = (get-children $parent.file $ls | each { {file: $in kind: $child_kind} })
    let options = ([$parent] | where file != $none_kind | append $children)
    $selected = ($options | input list -f -d file "Select Parent: ")
    $parent = ($selected | merge {kind: $parent_kind})
  }
  hx ($dir | path join $parent.file)
}

export def content-search [dir: string] {
  let search_for = (input "search: ")
  cd $dir
  rg $search_for
}
