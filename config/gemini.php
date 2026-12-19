<?php
return [
    'enabled' => (bool) env('GEMINI_ENABLED', false),
    'api_key' => env('GEMINI_API_KEY', ''),
    'model' => 'gemini-3.1-flash-lite',
    'requests_per_minute' => 5,
    'requests_per_day' => 50,
    'cache_seconds' => 86400,
];
