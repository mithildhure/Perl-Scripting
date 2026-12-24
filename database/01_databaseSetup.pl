use strict;
use warnings;
use DBI;

my $dbh = DBI->connect(
    "dbi:ODBC:DSN=EcomDB",
    "root",
    "",
    {
        RaiseError => 1,
        PrintError => 0,
        AutoCommit => 1
    }
);

print "Database connected successfully!\n";

my ($version) = $dbh->selectrow_array("SELECT VERSION()");
print "MariaDB Version: $version\n";

$dbh->disconnect();

print "Connection closed.\n";