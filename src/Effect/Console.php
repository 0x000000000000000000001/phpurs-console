<?php
declare(strict_types=1);

namespace Effect\Console;

function log(string $s): void
{
    echo $s . "\n";
}

function warn(string $s): void
{
    \file_put_contents('php://stderr', $s . "\n");
}

function error(string $s): void
{
    \file_put_contents('php://stderr', $s . "\n");
}

function info(string $s): void
{
    echo $s . "\n";
}

function debug(string $s): void
{
    echo $s . "\n";
}

function time(string $s): void {}

function timeLog(string $s): void {}

function timeEnd(string $s): void {}

function clear(): void {}

function group(string $s): void {}

function groupCollapsed(string $s): void {}

function groupEnd(): void {}
