#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

# wap to check if number odd or even

sub checkIfNumberOddOrEven {
    my ($num1) = @_;
    if($num1 % 2 == 0){
        return "$num1 is EVEN";
    }else {
        return "$num1 is ODD";
    }
}

# say checkIfNumberOddOrEven(12);

# wap to sort array asc

sub sortArray {
    my (@array) = @_;
    my $length = scalar @array;
    for(my $i = 0; $i < $length; $i++){
        for(my $j = $i + 1; $j < $length; $j++){
            if($array[$i] > $array[$j]){
                $array[$i] = $array[$i] + $array[$j];
                $array[$j] = $array[$i] - $array[$j];
                $array[$i] = $array[$i] - $array[$j];
            }
        }
    }
    return @array;
}

my @array1 = (40,30,20,80,60,50,10);
my @example = sortArray(@array1);
# say "@example";

# wap to reverse array

sub reverseArray {
    my (@array) = @_;
    my $length = scalar @array;
    my $start = 0;
    my $end = $length - 1;
    while($start < $end){
        $array[$start] = $array[$start] + $array[$end];
        $array[$end] = $array[$start] - $array[$end];
        $array[$start] = $array[$start] - $array[$end];
        $start++;
        $end--;
    }
    return @array;
}

# my @example = (10,20,30,40,50,60,70,80);
my @rever = reverseArray(@example);
# say "@rever";

# rock paper scissors

my @choices = ("rock","paper","scissors");
my $choice;

while(1){
    say "\nEnter Your Choice (rock, paper, scissors) or type 'x' to exit";
    $choice = lc(<STDIN>);
    chomp($choice);

    last if $choice eq 'x';

    if($choice ne 'rock' && $choice ne 'paper' && $choice ne 'scissors'){
        say 'Invalid Choice!';
        next;
    }
    my $random = $choices[rand @choices];
    say "Computer Chooses : $random";
    if($choice eq $random){
        say "TIE";
    }elsif ($choice eq "rock" && $random eq "scissors"
          || $choice eq "paper" && $random eq "rock"
          || $choice eq "scissors" && $random eq "paper"){
            say "You Win";
    }else {
        say "You Lose";
    }
}
