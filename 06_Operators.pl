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

print "\n times : ".($str1 x 3)."\n";

# Logical Operators

my $log1 = 10;
my $log2 = 20;

# AND
if($log1 > 5 && $log2 < 30){
    print "\n\nTRUE\n\n";
}else {
    print"\n\nFALSE";
}

# OR
if($log1 >= 20 || $log2 >=20){
    print "\n\n TRUTH \n\n";
}else {
    print "FALSE";
}

# NOT
if(!($log1 > 20)){
    print "FALSE";
}else {
    print "TRUE";
}

# Ternary Operators

my $gain = 10;

print "\nYou Gained : ", $gain, " ",($gain > 1 ? "exp points" : "exp point"),"!\n";