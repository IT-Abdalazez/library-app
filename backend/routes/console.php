<?php

use Illuminate\Foundation\Inspiring;
/** @noinspection PhpUndefinedClassInspection */
use Illuminate\Support\Facades\Artisan;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');
