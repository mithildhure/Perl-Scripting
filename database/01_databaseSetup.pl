use strict;
use warnings;
use DBI;

# most of config is done in the odbc drivers manually
# so no need to specify port or driver

my $dbname = "EcomDB";
my $dns = "dbi:ODBC:DSN=$dbname";
my $username ="root";
my $password = "";

my $dbh = DBI->connect(
    $dns,
    $username,
    $password,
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