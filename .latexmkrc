$lualatex = 'lualatex -interaction=nonstopmode -file-line-error %O %S';

$bibtex = 'bibtex %O %B';

# Glossaries: main glossary (.glo -> .gls) AND acronyms (.acn -> .acr).
# Without the acn/acr dep, makeglossaries never runs for acronym-only
# documents and \mystmdprintacronyms renders an empty list.
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
sub makeglossaries {
  my ($base_name, $path) = fileparse( $_[0] );
  pushd $path;
  my $return = system("makeglossaries", $base_name);
  popd;
  return $return;
}
