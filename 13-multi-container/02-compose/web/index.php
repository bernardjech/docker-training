<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="refresh" content="1">
  <title>Go-Karts</title>
</head>
<body>
  <h1>Go-Karts</h1>
  <?php
    $conn = pg_connect(sprintf(
        "host=%s dbname=%s user=postgres password=%s",
        getenv("POSTGRES_HOST"),
        getenv("POSTGRES_DB"),
        getenv("POSTGRES_PASSWORD")
    ));
    if (!$conn) {
        die("Connection failed");
    }

    $sql = <<<SQL
        SELECT rank() over (order by stop_time - start_time) AS rank,
          nickname, stop_time - start_time AS duration
        FROM person ORDER BY 3
    SQL;

    $result = pg_query($conn, $sql);
    if (!$result) {
        die(pg_last_error($conn));
    }

    echo "<table border='1'>";
    echo "<tr><th>Rank</th><th>Nickname</th><th>Time</th></tr>";
    while ($row = pg_fetch_assoc($result)) {
        echo "<tr>";
        echo "<td>" . htmlspecialchars($row["rank"]) . "</td>";
        echo "<td>" . htmlspecialchars($row["nickname"]) . "</td>";
        echo "<td>" . htmlspecialchars($row["duration"]) . "</td>";
        echo "</tr>";
    }
    echo "</table>";

    pg_close($conn);
  ?>
</body>
</html>
