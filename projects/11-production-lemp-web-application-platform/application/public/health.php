<?php

declare(strict_types=1);

require_once dirname(__DIR__) . '/src/database.php';

header('Content-Type: application/json');

$result = [
    'status' => 'ok',
    'application' => 'ok',
    'database' => 'unknown',
];

try {
    $pdo = databaseConnection();

    $statement = $pdo->query('SELECT 1');

    $statement->fetch();

    $result['database'] = 'ok';

    http_response_code(200);
} catch (Throwable $exception) {
    $result['status'] = 'degraded';
    $result['database'] = 'failed';

    error_log(
        'Health check database failure: ' .
        $exception->getMessage()
    );

    http_response_code(503);
}

echo json_encode(
    $result,
    JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES
);
