#!/usr/bin/perl

use strict;
use warnings;

print 'In this line \n will be ignored and treated like a normal string '."\n";
print "not here tho \nthis now starts from new line \n";

# String concatenation (.)
my $var1 = "Example of : ";
my $var2 = "Concatenation\n";
print $var1 . $var2;

