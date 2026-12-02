#!/usr/bin/env perl

# LaTeX
$lualatex = 'lualatex -synctex=1 -halt-on-error -file-line-error %O %S';
$pdf_mode = 4;
$max_repeat = 5;

# BibTeX / Biber
$bibtex = 'upbibtex %O %S';
$biber = 'biber %O %S';

# Index
$makeindex = 'upmendex %O -o %D %S';

# Preview
$pvc_view_file_via_temporary = 0;
if ($^O eq 'linux') {
    $pdf_previewer = 'xdg-open %S';
} elsif ($^O eq 'darwin') {
    $pdf_previewer = 'open %S';
} else {
    $pdf_previewer = 'start %S';
}
