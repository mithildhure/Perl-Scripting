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
    say "Press 'x' to exit";
    print "Enter Choice : ";

    my $choice = <STDIN>;
    chomp($choice);

    if($choice eq "1"){
        my $accounts = ATM::Operations::fetch_user_account($dbh, $session);
        say "================================================================";
        say "Your Accounts : $session->{usr_username}";

        foreach my $account (@$accounts){
            print "ID      : $account->[0] | ";
            print "Type    : $account->[1] |";
            print "Balance : $account->[2]\n";
        }
        say "================================================================";
    }elsif ($choice eq "2"){
        print "Enter Account ID : ";
        my $acc_id = <STDIN>;
        chomp($acc_id);

        my $balance = ATM::Operations::get_balance($dbh, $session, $acc_id);

        if(defined $balance){
            say "================================================================";
            print "Current Balance : $balance \n";
            say "================================================================";
        }else {
            print "Account Not Found !";
        }
    } elsif ($choice eq "3" || $choice eq "4") {
        print "Enter Account Id : ";
        my $acc_id = <STDIN>;
        chomp($acc_id);

        print "Enter Amount : ";
        my $amount = <STDIN>;
        chomp($amount);

        unless ($amount =~ /^\d+(\.\d{1,2})?$/ && $amount > 0){
            print "Invalid Amount\n";
            say "================================================================";
            next;
        }

        my $type = $choice eq "3" ? "CREDIT" : "DEBIT";

        my ($success, $message) = ATM::Operations::update_balance($dbh, $session, $acc_id, $amount, $type); 

        print "$message\n";

    } elsif ($choice  eq "5"){

        print "Enter Account Id : ";
        my $acc_id = <STDIN>;
        chomp($acc_id);

        my $history = ATM::Operations::get_transaction_history($dbh, $session, $acc_id);

        say "================================================================";
        print "Transaction History : \n";

        foreach my $txn (@$history){
            print "ID     : $txn->[0] | ";
            print "Type   : $txn->[1] | ";
            print "Amount : $txn->[2] | ";
            print "Date   : $txn->[3]\n";
        }
        say "================================================================";
    }elsif ($choice eq "x"){
        
        print "Thank You For Using Atm $session->{usr_username} !\n";
        $session = undef;
        
        $dbh->disconnect();
        last;
    }else {
        say "Invalid Choice Try Again";
    }

}