#!/usr/bin/perl

use strict;
use warnings;
use feature 'say';

require "./dbsetup.pl";
require "./accountoperations.pl";

my $dbh = connect_database();

print "\n=========================\n";
print "      Welcome To ATM       \n";
print "==========================\n";

my $session;

while (1){
    print "\nUsername : ";
    my $username = <STDIN>;
    chomp($username);
    print "Password : ";
    my $password = <STDIN>;
    chomp($password);

    $session = ATM::Operations::login_user($dbh, $username, $password);

    if($session){
        print "\n Welcome, $session->{usr_username}!\n";
        last;
    }else {
        print "\nInvalid credentials Try Again.\n";
    }
}

while (1){
    print "\n============= Mini Atm ================\n";
    say "1. View accounts";
    say "2. Check Balance";
    say "3. Credit Amount";
    say "4. Debit Amount";
    say "5. Transaction History";
    say "6. Logout";
    say "Press 'x' to exit";
    print "Enter Choice : ";

}