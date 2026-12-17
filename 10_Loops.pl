#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

say "Welcome";

my $x = 5;

while ($x > 0){
    say "Yoo";
    $x = $x - 1;
}

my $y = 0;
until ($y == 5){
    say "Ok";
    $y = $y + 1;
}