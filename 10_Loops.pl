#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

say "Welcome";

# While loop
my $x = 5;
while ($x > 0){
    say "Yoo";
    $x--;
}

# opposite of While (!($y >= 5))
my $y = 0;
until ($y == 5){
    say "Ok";
    $y++;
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

# do while
my $num = 1;
do {
    say "number : $num";
    $num++;
}while ($num <= 5);

#loops with conditions next if and last if

my @nums = (1,2,3,4,5);

foreach my $n (@nums){
    if($n == 2){
        next;    # jump to next iteration
    }
    if($n == 4){
        last;    # closes the loop
    }
    print "$n\n";
}

# redo
my @questions = ("Enter Your Age : ","Enter Your Pin : ");

foreach my $q (@questions){
    print $q;
    my $input = <STDIN>;
    chomp($input);
    if($input !~ /^\d+$/){
        print "Numbers Only \n";
        redo;
    }
}