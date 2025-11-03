<?php
header('Content-Type: application/json');

echo json_encode([
    'hostname' => gethostname()
], JSON_PRETTY_PRINT);

