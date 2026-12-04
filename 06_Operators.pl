#!/usr/bin/perl

use strict;
use warnings;

# Operators
# Arithmetic Operators
my $add1 = 10 + 20;
my $add2 = 10 + 20;
# addition
my $add3 = $add1 + $add2;
# subtraction
my $add4 = $add1 - $add2;
# multiplication
my $add5 = $add1 * $add2;
# division
my $add6 = $add1 / $add2;
# Modulus (Remainder)
my $add7 = $add1 % $add2;
# Exponentiation
my $add8 = $add1 ** $add2;
print $add8."\n";

# Numeric Comparison Operators

my $num1 = 10;
my $num2 = 20;

# Equal To ==
print "Equal to ? ".($num1 == $num2)."\n";   # Will Return "" i.e false

# Not Equal To !=
print "\nNot Equal to ? ".($num1 != $num2)."\n"; # Will Return 1 i.e true

# Greater than
print "\nGreater Than ? ".($num1 > $num2)."\n"; # Will Return ""

# Less than
print "\nLess Than ? ".($num1 < $num2)."\n"; # Will Return 1

# Greater Than Equal To
print "\Greater Than Equal To ? ".($num1 >= $num2)."\n"; # Will Return ""
# Less Than Equal To
print "\nLess Than Equal To ? ".($num1 <= $num2)."\n"; # Will Return 1

# String Comparison Operators

my $str1 = "Apple";
my $str2 = "Banana";
print "\nString operators\n";
print "\nConcatenation : ".($str1 . $str2)."\n";
print "\nEqualt to ? ".($str1 eq $str2)."\n"; # Will Return ""
print "\nNot Equal to ? ".($str1 ne $str2)."\n"; # Will Return 1
print "\nGreater Than ? ".($str1 gt $str2)."\n"; # Will Return ""
print "\nLess Than ? ".($str1 lt $str2)."\n"; # Will Return 1
print "\nGreater Than Equal To ? ".($str1 ge $str2)."\n"; # Will Return ""
print "\nLess Than Equal To ? ".($str1 le $str2)."\n"; # Will Return 1

# cmp and x idk what they about but yaa.