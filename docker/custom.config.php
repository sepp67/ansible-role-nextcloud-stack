<?php

$CONFIG = [
  'memcache.local' => '\OC\Memcache\APCu',
  'memcache.locking' => '\OC\Memcache\Redis',

  'redis' => [
    'host' => getenv('REDIS_HOST') ?: 'redis',
    'port' => 6379,
  ],

  'overwriteprotocol' => getenv('OVERWRITEPROTOCOL') ?: 'http',

  'trusted_proxies' => array_filter(
    explode(' ', getenv('TRUSTED_PROXIES') ?: '')
  ),
];
