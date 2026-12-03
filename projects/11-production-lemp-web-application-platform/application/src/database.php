<?php

declare(strict_types=1);

function loadEnvironmentFile(string $path): array
{
    if (!is_readable($path)) {
        throw new RuntimeException(
            'Application configuration is not readable.'
        );
    }

    $lines = file(
        $path,
        FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES
    );

    if ($lines === false) {
        throw new RuntimeException(
            'Unable to load application configuration.'
        );
    }

    $config = [];

    foreach ($lines as $line) {
        $line = trim($line);

        if ($line === '' || str_starts_with($line, '#')) {
            continue;
        }

        $parts = explode('=', $line, 2);

        if (count($parts) !== 2) {
            continue;
        }

        $key = trim($parts[0]);
        $value = trim($parts[1]);

        $config[$key] = $value;
    }

    return $config;
}

function databaseConnection(): PDO
{
    $config = loadEnvironmentFile(
        '/etc/veriqta-portal/portal.env'
    );

    $required = [
        'DB_HOST',
        'DB_NAME',
        'DB_USER',
        'DB_PASSWORD',
    ];

    foreach ($required as $key) {
        if (
            !isset($config[$key]) ||
            $config[$key] === ''
        ) {
            throw new RuntimeException(
                "Missing configuration value: {$key}"
            );
        }
    }

    $dsn = sprintf(
        'mysql:host=%s;dbname=%s;charset=utf8mb4',
        $config['DB_HOST'],
        $config['DB_NAME']
    );

    return new PDO(
        $dsn,
        $config['DB_USER'],
        $config['DB_PASSWORD'],
        [
            PDO::ATTR_ERRMODE =>
                PDO::ERRMODE_EXCEPTION,

            PDO::ATTR_DEFAULT_FETCH_MODE =>
                PDO::FETCH_ASSOC,

            PDO::ATTR_EMULATE_PREPARES =>
                false,
        ]
    );
}
