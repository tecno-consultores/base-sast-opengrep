<?php
function run_unsafe(string $cmd): ?string {
    return shell_exec($cmd);
}
