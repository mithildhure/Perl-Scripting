#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

# guess game

say "================ Welcome ==================";
my $random = int(rand(10)) + 1;
my $guess;
say "Type any number between 1-10";
while(1){
say "Enter : ";
$guess = <STDIN>;
chomp($guess);
next unless $guess =~ /^\d+$/;
if($guess == $random){
    print "Congratulations you guesses it right";
    last;
}elsif($guess > $random){
    print "Lower\n";
}else {
    print "Higher\n";
}
}
