<?php

defined('BASEPATH') or exit('No direct script access allowed');


$active_group  = 'default';
$query_builder = true;

$db['default'] = [
    'dsn'          => '',
     'hostname'     => 'db',
    'username'      => 'root',
    'password'      => '1982',
    'database'      => 'db_proyecto_code4_2',
    'dbdriver'     => 'mysqli',
    'dbprefix'     => 'sma_',
    'pconnect'     => false,
    'db_debug'     => false,
    'cache_on'     => false,
    'cachedir'     => '',
    'char_set'     => 'utf8',
    'dbcollat'     => 'utf8_general_ci',
    'swap_pre'     => '',
    'encrypt'      => false,
    'compress'     => false,
    'stricton'     => false,
    'failover'     => [],
    'save_queries' => false,
];
