#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

# functions for calculator;
sub addNumber {
    my ($num1, $num2) = @_;
    return $num1 + $num2;
}

sub subNumber {
    my ($num1, $num2) = @_;
    return $num1 - $num2;
}

sub mulNumber {
    my ($num1, $num2) = @_;
    return $num1 * $num2;
}

sub divNumber {
    my ($num1, $num2) = @_;
    return $num1 / $num2;
}

say "================= Calculator =====================";

while (1){
    say "===============================================";
    say "Enter Operation : ";
    say "1. Addition";
    say "2. Subtraction";
    say "3. Multiplication";
    say "4. Division";
    say "5. Exit";
    say "===============================================";
    my $operation = <STDIN>;
    chomp($operation);
    next unless $operation =~ /^\d+$/;
    if($operation == 1){
        say "Enter First Number : ";
        my $num1 = <STDIN>;
        chomp($num1);
        next unless $operation =~ /^\d+$/;
        say "Enter Second Number : ";
        my $num2 = <STDIN>;
        chomp($num2);
        next unless $operation =~ /^\d+$/;
        say "Result : " . addNumber($num1, $num2);
        say "===============================================";
    }elsif($operation == 2) {
        say "Enter First Number : ";
        my $num1 = <STDIN>;
        chomp($num1);
        next unless $operation =~ /^\d+$/;
        say "Enter Second Number : ";
        my $num2 = <STDIN>;
        chomp($num2);
        next unless $operation =~ /^\d+$/;
        say "Result : " . subNumber($num1, $num2);
        say "===============================================";
    }elsif ($operation == 3){
        say "Enter First Number : ";
        my $num1 = <STDIN>;
        chomp($num1);
        next unless $operation =~ /^\d+$/;
        say "Enter Second Number : ";
        my $num2 = <STDIN>;
        chomp($num2);
        next unless $operation =~ /^\d+$/;
        say "Result : " . mulNumber($num1, $num2);
        say "===============================================";
    }elsif ($operation == 4){
        say "Enter First Number : ";
        my $num1 = <STDIN>;
        chomp($num1);
        next unless $operation =~ /^\d+$/;
        say "Enter Second Number : ";
        my $num2 = <STDIN>;
        chomp($num2);
        next unless $operation =~ /^\d+$/;
        say "Result : " . divNumber($num1, $num2);
        say "===============================================";
    }elsif($operation == 5) {
        say "Bye Bye";
        last;
    }else {
        say "Wrong Choice";
    }
}
