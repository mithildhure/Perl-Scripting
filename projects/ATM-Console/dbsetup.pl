use strict;
use warnings;
use DBI;

sub connect_database {

    my $dsn = "dbi:ODBC:DSN=AtmDb";
    my $username = "root";
    my $password = "";

    my $dbh = DBI->connect (
        $dsn,
        $username,
        $password,
        {
            RaiseError => 1,
            PrintError => 0,
            AutoCommit => 1
        }
    );

    print "Database Connected Succesfull!\n";

    return $dbh; # return connection obj

}

1; # files loaded succefully