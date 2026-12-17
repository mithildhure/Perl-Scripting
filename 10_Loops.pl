#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

say "Welcome";

# While loop
my $x = 5;
while ($x > 0){
    say "Yoo";
    $x = $x - 1;
}

# opposite of While (!($y >= 5))
my $y = 0;
until ($y == 5){
    say "Ok";
    $y = $y + 1;
}

# For loop
my @array = (10,20,30,40,50);
for(my $i = 0; $i < scalar @array; $i++){
    say $array[$i] . " from for loop";
}

# for each
foreach my $item (@array) {
    say $item . " from for each loop";
}