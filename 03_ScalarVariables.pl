#!/usr/bin/perl

use strict;
use warnings;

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