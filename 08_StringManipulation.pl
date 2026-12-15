#!/usr/bin/perl

use strict;
use warnings;

print 'In this line \n will be ignored and treated like a normal string '."\n";
print "not here tho \nthis now starts from new line \n";

# String concatenation (.)
my $var1 = "Example of : ";
my $var2 = "Concatenation\n";
print $var1 . $var2;

# String repetiton (x not *)
my $var3 = "PRINT THIS 5 TIMES\n";
print $var3 x 5;

# Length of string
my $var4 = " Mithil ";  # 8 as spaces also
print "Length Of $var4 : ".length($var4);