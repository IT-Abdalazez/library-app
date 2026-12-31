<?php
use Illuminate\Support\Facades\Route;
 use App\Http\Controllers\FirstController;
use App\Http\Controllers\User1Controller;
 Route::get('/welco', function () {

    return view('w');
});

Route::get('/welcom', function () {

    return  'welcome to the web' ;
});
 