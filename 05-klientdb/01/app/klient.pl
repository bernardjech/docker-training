use strict;
use warnings;
use DBI;

$| = 1;

my $host     = $ENV{DB_HOST};
my $db       = $ENV{DB_NAME};
my $user     = $ENV{DB_USER};
my $password = $ENV{DB_PASSWORD};

my $dsn = "dbi:Pg:dbname=$db;host=$host";
my $dbh = DBI->connect($dsn, $user, $password, { RaiseError => 1 });
my $last_seen_id = 0;

$SIG{INT} = \&stop;
$SIG{TERM} = \&stop;

while (1) {
    my ($latest_id) = $dbh->selectrow_array(
        'SELECT COALESCE(MAX(klient_id), 0) FROM prepazka'
    );

    if ($latest_id > $last_seen_id) {
        $last_seen_id = $latest_id;
        print_last_six_rows($dbh);
    }

    sleep 1;
}

sub stop {
    print "\nStopping klientapp...\n";
    $dbh->disconnect if $dbh;
    exit 0;
}

sub print_last_six_rows {
    my ($dbh) = @_;
    my $rows = $dbh->selectall_arrayref(
        q{
            SELECT klient_id, prepazka
            FROM (
                SELECT klient_id, prepazka
                FROM prepazka
                ORDER BY klient_id DESC
                LIMIT 6
            ) last_rows
            ORDER BY klient_id
        }
    );

    print "klient | prepazka\n";
    print "-------+---------\n";

    for my $row (@$rows) {
        printf "%6d | %d\n", $row->[0], $row->[1];
    }

    print "\n";
}
