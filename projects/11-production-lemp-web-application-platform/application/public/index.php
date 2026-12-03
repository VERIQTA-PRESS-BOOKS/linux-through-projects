<?php

declare(strict_types=1);

require_once dirname(__DIR__) . '/src/database.php';

$databaseStatus = 'unavailable';
$serviceName = 'Unknown';
$serviceStatus = 'Unknown';
$updatedAt = 'Unknown';

try {
    $pdo = databaseConnection();

    $statement = $pdo->query(
        'SELECT service_name, status, updated_at
         FROM service_status
         ORDER BY id DESC
         LIMIT 1'
    );

    $row = $statement->fetch();

    if ($row !== false) {
        $databaseStatus = 'connected';
        $serviceName = $row['service_name'];
        $serviceStatus = $row['status'];
        $updatedAt = $row['updated_at'];
    }
} catch (Throwable $exception) {
    http_response_code(500);

    error_log(
        'Application database failure: ' .
        $exception->getMessage()
    );
}

function escape(string $value): string
{
    return htmlspecialchars(
        $value,
        ENT_QUOTES | ENT_SUBSTITUTE,
        'UTF-8'
    );
}

?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1"
    >

    <title>VERIQTA Operations Portal</title>
</head>

<body>

<h1>VERIQTA Operations Portal</h1>

<p>Production LEMP Web Application Platform</p>

<h2>Platform Status</h2>

<ul>
    <li>
        Database:
        <?= escape($databaseStatus) ?>
    </li>

    <li>
        Service:
        <?= escape($serviceName) ?>
    </li>

    <li>
        Status:
        <?= escape($serviceStatus) ?>
    </li>

    <li>
        Last Update:
        <?= escape($updatedAt) ?>
    </li>
</ul>

</body>
</html>
