#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

sub addNumbers {
    my($num1, $num2) = @_;
    return $num1 + $num2;
}

say addNumbers(10,10);