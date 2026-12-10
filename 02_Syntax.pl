#!/usr/bin/perl

# the above is called shebang / hashbang
# it tells system which program to use for running this file

use strict;
use warnings;
# the above are called pragma {pragmatic modules}
# changes the way how the perl compiler behaves
# enforces good coding practices
# also helps to catch potential errors early
print "Hello Shebang \n";
#pretty obvious but still mentioning \n is for next line

=good morning
multi line comments 
anything written in these blocks
are considered comments
and ignored by the compiler hmmm
cut so we cut lol xD
=cut

# my is for scope our public my local
# case sensitive cuh name and Name are different!
my $name = "Mithil";
my $Name = "Dhure";

print "Hello $name $Name \n";

if (1 == 1){
    print "True Condition \n";
}else {
    print "False condition \n"
}

# Perl has 3 main data types, SCALAR, ARRAY and HASHES