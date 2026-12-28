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

# updating balance through checking balance adding depends on type = CREDIT
sub update_balance {

    my ($dbh, $session, $acc_id, $amount, $type) = @_;

    eval {
        $dbh->begin_work();

        my $sql;

        if($type eq "CREDIT"){
            $sql = "update accounts set acc_balance = acc_balance + ? where acc_id = ? and usr_id = ?";
        }else {
            $sql = "update accounts set acc_balance = acc_balance - ? where acc_id = ? and usr_id = ? and acc_balance >= ?";
        }

        my $sth = $dbh->prepare($sql);

        if($type eq "CREDIT"){
            $sth->execute($amount, $acc_id, $session->{usr_id});
        }else {
            $sth->execute($amount, $acc_id, $session->{usr_id}, $amount);
        }

        die "Invalid Account or Insufficient Balance";
        unless $sth->rows == 1;

        my $txn_sql = "insert into transactions (acc_id, txn_type, txn_amount) values (?,?,?)";

        my $txn_sth = $dbh->prepare($txn_sql);
        $txn_sth->execute($acc_id, $typem $amount);

        $dbh->commit();

    };

    if($@){
        my $error = $@;
        eval {$dbh->rollback();};
        return (0, $error);
    }

    return (1, "Transaction Succesfull");

}