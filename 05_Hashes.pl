#!/usr/bin/perl

use strict;
use warnings;

# HASHES (%)

my %employee = (
    "name" => "Akash Gupta",
    "age" => 23,
    "city" => "Banglore",
    "salary" => 32000.00
);

$employee{"job"} = "Analyst";

print "Name : $employee{'name'}\n";
print "Age : $employee{'age'} \n";
print "City : $employee{'city'} \n";
print "Salary : $employee{'salary'}\n";
print "Job : $employee{'job'} \n";

# to convert hash to array
my @employee = %employee;
print "\n \n @employee \n \n";

delete $employee{'job'};
# to check
print "Exists \n" if exists $employee{'job'};


# key and value can be both string or number
my %book = (
    1 => "bookId",
    "bookName" => "Animal Farm"
);

print $book{1}; 