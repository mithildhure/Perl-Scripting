# Perl DBI + MariaDB — Quick Reference

## 1. One-time software setup

| Component | Purpose |
|---|---|
| Strawberry Perl | Perl interpreter and compiler |
| DBI | Perl database interface |
| DBD::ODBC | Connects Perl DBI to ODBC |
| MariaDB Connector/ODBC | ODBC driver |
| XAMPP MariaDB | Database server |

Install Perl modules:

```bash
cpanm DBI
cpanm DBD::ODBC
```

Check installation:

```bash
perl -MDBI -e "print qq(DBI OK\n)"
perl -MDBD::ODBC -e "print qq(ODBC OK\n)"
```

## 2. Creating a new DSN connection

Whenever you need a new DSN:

1. Open **64-bit ODBC Data Sources** in Windows (win+r => cmd => odbcad32.exe).
2. Go to User DSN.
3. Click Add.
4. Select MariaDB ODBC 3.2 Driver.
5. Enter connection details:

| Setting | Value |
|---|---|
| DSN | EcomDB |
| Server | 127.0.0.1 |
| Port | 3306 |
| Username | root |
| Password | Blank |
| Database | ecom |

6. Test the connection.
7. Keep advanced settings at defaults for local development.
8. Finish.

**Remember:** DSN stores connection configuration. DBD::ODBC lets Perl use that configuration.

## 3. Basic connection code

Create `01_databaseSetup.pl`:

```perl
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
```

Run:

```bash
perl 01_databaseSetup.pl
```

## 4. Understanding the code

**`use strict;`**

Forces you to declare variables properly. Helps prevent accidental variable mistakes.

**`use warnings;`**

Displays warnings about potentially problematic code.

**`use DBI;`**

Loads Perl's Database Interface module.

**`my $dbh = DBI->connect(...)`**

- `my` declares a lexical variable.
- `$dbh` is our database handle.
- `DBI->connect()` establishes the database connection.
- `dbi:ODBC:DSN=EcomDB` tells DBI to use the ODBC driver and our DSN.
- `root` is the database username.
- `""` is the blank password.

### Connection attributes

| Attribute | Meaning |
|---|---|
| `RaiseError => 1` | Automatically throws an error if a DBI operation fails. |
| `PrintError => 0` | Prevents DBI from separately printing warnings for errors. |
| `AutoCommit => 1` | Automatically commits successful database changes. |

**Why RaiseError and PrintError together?**

We use `RaiseError` to handle failures through exceptions rather than relying on automatic warning messages. This is useful when we introduce `eval` and proper error handling later.

### Understanding `$version`

```perl
my ($version) = $dbh->selectrow_array("SELECT VERSION()");
```

- `selectrow_array()` executes a SELECT query and returns the first row as a list of column values.
- `($version)` receives the returned value.
- The parentheses allow list assignment.
- `$version` is a scalar because we're retrieving just one column.

For example, the returned value is:

```text
10.11.19-MariaDB
```

### Disconnecting

```perl
$dbh->disconnect();
```

Closes the database connection and releases its resources.

## 5. Important DBI methods to learn

| Method | Purpose |
|---|---|
| `connect()` | Establish connection |
| `disconnect()` | Close connection |
| `do()` | Execute INSERT, UPDATE, DELETE, etc. |
| `prepare()` | Prepare an SQL statement |
| `execute()` | Execute a prepared statement |
| `fetchrow_array()` | Fetch one row |
| `fetchall_arrayref()` | Fetch multiple rows |
| `selectrow_array()` | Fetch one row directly |
| `finish()` | Finish statement processing |