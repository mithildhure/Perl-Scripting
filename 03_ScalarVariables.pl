#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';
use feature 'state';

# SCALAR VARIABLES

# datatypes
=Undef {null in java here undef}
Number {can contain both integer or float or decimal etc as it is}
String {can be single letter (like char in java) or multiple as usual both same}
=cut

my $name = "Maggi";
my $price = 25.15;
my $code = 30;
my $discount = undef;
my $backup = "Product Name : ".$name."\nPrice : ".$price."\nCoupon Code : ".$code."\nDiscount : ".$discount." \n";
print $backup;

=Wondering why no booleans lol
Perl has no boolean data type.
A scalar variable, in an if statement evaluates to boolean false if the data is
one of the following eg : undef, number 0, string "", string"0"
perl claims function do return true or false in situations
usualyy returns {1 when true} and {"" when false} aka empty string
=cut




# later part about operators 
# WEAK TYPING
# my $str1 = "5G";
# my $str2 = "5H";

# print $str1 . $str2 ."\n";
# print $str1 + $str2 ."\n";
# print $str1 eq $str2 ."\n";
# print $str1 == $str2 ."\n";

# print "yes" == "no";

# Scope of variable

# 1 Global Scope (our) -  Accessible Throughout The Entire Script
# 2 Lexical Scope (my) -  Restricted to block of subroutine
# 3 Persistent Scope (state) - Retains value accross multiple function calls

# 1 Global

our $globalVar = 10;
sub showGlobal {
    my $lexiVar = 10;
    say "Global Variable : $globalVar";
    say "Lexical Variable : $lexiVar";
}
showGlobal();

sub counter {
    state $count = 0;
    $count++;
    say "Count : $count";
}

counter();
counter();
counter();