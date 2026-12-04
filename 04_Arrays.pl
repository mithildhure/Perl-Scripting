#!/usr/bin/perl

use strict;
use warnings;

# ARRAYS (@) - Used to store list of data
# can store different type of data inside a single array
# accessed by index number 0 to whatever size
# -1 starts from reverse lol

my @colors = ("Red","Blue","Green","Yellow","Black","White","Violet","Brown","Orange");

# print $colors[-9] . "\n";
# print "$colors[1] \n";

my @book = ("Animal Farm","George Orwell",1945,521.27);

# print $book[2] . "\n";

# they are different but to avoid confusion its better to use different names;
my $var = 10;
my @var = (20,30,40,50);

# print $var . "\n";
# print $var[2] . "\n";

# Array operations
# to append

# to add element in the end
push(@colors, "Neon");
# print $colors[-1] . "\n";
# to remove element from the end
pop(@colors);
# print $colors[-1] . "\n";

# to add element in the start
unshift(@book, "Book Id");
# print "@book \n";
shift(@book);
# print "@book \n";

# to print whole array
print "@colors \n";

# to store sum email we need to use @ but it can cause sum runtime error
# to avoid that u can use \ or ''

print '@colors \n';

# to print the size of the array
print "\nArray Size : " . scalar @colors . "\n";

# sorting and reversing array
print "\n\n\n";
my @arrayOfNums = (70,30,20,50,80,10,90);
my @sortedArrayOfNums = sort @arrayOfNums;
my @reverseArrayOfNums = reverse @arrayOfNums;
print "@sortedArrayOfNums\n";
print "@reverseArrayOfNums";
