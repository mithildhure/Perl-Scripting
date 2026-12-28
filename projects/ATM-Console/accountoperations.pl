package ATM::Operations;

use strict;
use warnings;

# auth (no register coz idk)
sub login_user {

    my ($dbh, $username, $password) = @_;

    my $sql = "select usr_id, usr_username from users where usr_username = ? and usr_password = SHA2(?,256)";

    my $sth = $dbh->prepare($sql);   # prepare statements that supports placeholders ?
    $sth->execute($username, $password); # order matters in parameters for execute aight

    my ($usr_id, $usr_username) = $sth->fetchrow_array();

    return undef unless defined $usr_id;

    my $session = {
        usr_id => $usr_id,
        usr_username => $usr_username
    };

    return $session;

}

# search user through credentials
sub fetch_user_account {

    my ($dbh, $session) = @_;

    my $sql = "select acc_id, acc_type, acc_balance from accounts where usr_id = ?";
    my $sth = $dbh->prepare($sql);
    $sth->execute($session->{usr_id});

    return $sth->fetchall_arrayref();

}

sub get_balance {
    
    my ($dbh, $session, $acc_id) = @_;

    my $sql = "select acc_balance from accounts where acc_id = ? and usr_id = ?";

    my $sth = $dbh->prepare($sql);
    $sth->execute($acc_id, $session->{usr_id});

    my ($balance) = $sth->fetchrow_array();

    return $balance; 

}