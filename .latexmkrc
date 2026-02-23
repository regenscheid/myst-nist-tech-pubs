$lualatex = 'lualatex -interaction=nonstopmode -file-line-error %O %S';

# If you're using bibtex (as in your command list)
$bibtex = 'bibtex %O %B';

# Tell latexmk how to build glossaries
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
sub makeglossaries {
  my ($base_name, $path) = fileparse( $_[0] );
  return system("makeglossaries \"$base_name\"");
}