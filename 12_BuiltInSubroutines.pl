#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

say "Built In Functions";

# String functions
my $var = "Yooooo";
say "======STRING=====";
say length($var);
say uc($var);
say lc($var);
say ucfirst($var);
say lcfirst($var);

# Numeric Functions
say "======NUMERIC========";
say int(5.9); #5
say rand(10); #0-9
say sqrt(25); #5
# Array & List Functions

# File Handling Functions
# Time and Date Functions