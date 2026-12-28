use strict;
use warnings;
use DBI;

my $dbname = "AtmDB";
my $dsn = "dbi:ODBC:DSN=$dbname";
my $username = "root";
my $password = "";

my $dbh = DBI->connect($dsn,$username,$password,{
    RaiseError => 1,
    PrintError => 0,
    AutoCommit => 1
});

print "database connected \n";

$dbh->disconnect();
print "connection closed\n";