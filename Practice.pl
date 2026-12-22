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

sub getMinMax {
    my @numbers = @_;
    
    my $min = $numbers[0];
    my $max = $numbers[1];

    foreach my $num (@numbers) {
        $min = $num if $num < $min;
        $max = $num if $num > $max;
    }

    return "Min : $min Max : $max\n";
}

say getMinMax(20,30,10,50,60,40);