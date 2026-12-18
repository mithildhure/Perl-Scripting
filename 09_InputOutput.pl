#!/usr/bin/perl

use strict;
use warnings;
use feature 'say'; #was introduced in perl 5 btw

# =========================================================================
# Commit will happen in blocks so more commits u feel me no commits for now
# =========================================================================

print "Cuh\n";
# no need for lyk writing \n
say "Hello World";
say "Aight";

# Input Output

say "Enter You name : ";
my $name = <STDIN>;
chomp($name); # we use chomp to remove \n + recommended
say "Hello, $name";

say "Enter Your Name : ";
my $name = <STDIN>;
chomp($name);

say "Enter Your Age : ";
my $age = <STDIN>;
chomp($age);

say "Enter Your Address : ";
my $address = <STDIN>;
chomp($address);

say "Hello $name, You are $age years old and You Live in $address";

# Reading multiple line of input

say "Enter Your Details : ";
while(my $details = <STDIN>){
    chomp($details);
    last if $details eq "STOP";
    say "$details";
}