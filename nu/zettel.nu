const path_self = (path self)
const zettel_dir = ($path_self | path dirname | path parse | get parent)
use common.nu *

# Adding new notes
export def project-note-new [] {
  note-new (project-dir) (projects-ls)
}
export alias pnn = project-note-new

export def area-note-new [] {
  note-new (area-dir) (areas-ls)
}
export alias ann = area-note-new

export def reference-note-new [] {
  note-new (reference-dir) (references-ls)
}
export alias rnn = reference-note-new

## Editing existing Notes
export def project-note-edit [] {
  note-edit (project-dir) (projects-ls)
}
export alias pne = project-note-edit

export def area-note-edit [] {
  note-edit (area-dir) (areas-ls)
}
export alias ane = area-note-edit


export def reference-note-edit [] {
  note-edit (reference-dir) (references-ls)
}
export alias rne = reference-note-edit

## Edit the whole directory
export def areas-edit [] {
  hx (area_dir)
}
alias ae = areas-edit

export def projects-edit [] {
  hx (project_dir)
}
alias pe = projects-edit

export def references-edit [] {
  hx (reference_dir)
}
alias re = references-edit

## Searching

export def projects-search [] {
  content-search (project-dir) 
}
alias ps = projects-search

export def references-search [] {
  content-search (reference-dir) 
}
alias ps = references-search

const working_dirs = {
  areas: areas
  projects: projects
  references: references
}

def projects-ls [] {
  {|| ls -s (project-dir) }
}

def project-dir [] {
  ($zettel_dir | path join $working_dirs.projects)
}

def areas-ls [] {
  {|| ls -s (area-dir) }
}

def area-dir [] {
  ($zettel_dir | path join $working_dirs.areas)
}
def references-ls [] {
  {|| ls -s (reference-dir) }
}

def reference-dir [] {
  ($zettel_dir | path join $working_dirs.references)
}
