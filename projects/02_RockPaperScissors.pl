#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

# rock paper scissors

my @options = ("rock","paper","scissors");
my $choice;

while (1){
    say "\nEnter Your Choice : (rock, paper, scissors) or type 'x' to exit";
    $choice = lc(<STDIN>);
    chomp($choice);

    last if $choice eq 'x';

    if($choice ne 'rock' && $choice ne 'paper' && $choice ne 'scissors'){
        say "Invalid Choice";
        next;
    }

    my $random = $options[rand @options];
    say "Computer Chooses : $random";
    if($choice eq $random){
        say "TIE";
    }elsif($choice eq 'rock' && $random eq 'scissors' 
         ||$choice eq 'paper' && $random eq 'rock'
         ||$choice eq 'scissors' && $random eq 'paper'){
            say "You Win";
    }else {
        say "You Lose";
    }

}