#!/usr/bin/perl

use strict;
use warnings;

my $name = "Raghav";
our $college = "Somaiya";

# print "Student Name : " . $name . "\nCollege Name : " . $college . "\n";


# Arithemtic

my $val1 = 10;
my $val2 = 20;
my $val3 = $val1 lt $val2;
# print $val3;


# String concatenation

my $str1 = "Raghav";
my $str2 = "Sharma";
my $str3 = $str1 ." ". $str2;

# print $str3;

# Create an array and access elements;

my @array1 = ("Monitor","Earphones","Keyboard","Mouse","Speaker","Ethernet Cable","Connector","Laptop");
# print $array1[0] . "\n";
# print $array1[1] . "\n";
# print "Electronics : " . "@array1";

# push pop shift and unshift

# push(@array1, "Headphones");
# print "@array1\n";
# pop(@array1);
# print "@array1\n";

unshift(@array1, "Headphones");
print "@array1\n";
shift(@array1);
print "@array1\n";