<?php
declare(strict_types=1);

function safe_hash(string $data): string {
    return hash('sha256', $data);
}
