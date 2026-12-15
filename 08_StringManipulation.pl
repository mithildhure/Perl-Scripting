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
print "Length Of $var4 : ".length($var4)."\n";

# uppercase and lowercase (uc and lc)
print "Uppercase : ". uc($var4) ."\n";
print "Lowercase : ". lc($var4) ."\n";

# only first character (ucfirst and lc first)
my $var5 = "bAKRI";
my $var6 = "Bakri";
print "First Character UpperCase : ".ucfirst($var5) . "\n";   
print "First Character LowerCase : ".lcfirst($var6) . "\n";
# above functions will not ignore "" so writing " bakri" and using
# ucfirst or lcfirst will have no effect.

# Substring of a String (substr(String, Number, Number))
# substring takes 3 input
# substr($variable, startingIndex, numberOfCharactersFromStartIndex)
# Example : 

my $exampleString = "Hello, YourName";
print "\n" . substr($exampleString,7,8) ."\n";

# String Replacement
=Need Binding Operator (~)
syntax 
$alreadyDefinedVariableWithValues =~ s/ValueToBeReplaced/ReplacementValue/;
if ValueToBeReplaced doesnt Exist it simply prints and does nothing
=cut

my $varReplacement = "I Love Perl";
$varReplacement =~ s/Perl/Rust/;
print $varReplacement . "\n";

# Splitting String (split(string,string))
# split function takes first parameter input as how to split
# eg to split on the basis of , or " " or any other value, 
# the value in the first parameter will be removed from the string and remaining will be inserted as array
# 2nd parameter input is the variable we want to be splitted

my $numeros = "1 2,3 4 5";
my @numeros = split(",",$numeros);
print $numeros[1]."\n";  #op 3 4 5

# Join String (join(string, array))
# first parameter how to join lik comma or " "
# 2nd param the array we wanna join
my @fruits = ("Apple","Banana","Watermelon");
my $fruit = join(", ",@fruits);
print "$fruit \n";