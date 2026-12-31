<?php

use App\Http\Controllers\BookController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\OrderController;
Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');


Route::post('/register', [UserController::class, 'register']);
Route::post('/login', [UserController::class, 'login']);
Route::post('/logout', [UserController::class, 'logout'])->middleware('auth:sanctum');

Route::middleware('auth:sanctum','CheckUser')->group(function () {
  Route::post('/books', [BookController::class, 'Store']) ;
  Route::post('/categories', [CategoryController::class, 'Store']);
 // Route::get('/books', [BookController::class, 'index']);
 Route::get('/admin/orders', [OrderController::class, 'adminIndex']);
    Route::patch('/admin/orders/{id}/status', [OrderController::class, 'adminUpdateStatus']);
    Route::patch('/admin/orders/{id}/payment', [OrderController::class, 'updatePaymentStatus']);
});
Route::middleware('auth:sanctum')->group(function () {

    Route::post('/orders', [OrderController::class, 'store']);

    Route::get('/orders', [OrderController::class, 'index']);

    Route::get('/orders/{id}', [OrderController::class, 'show']);
    Route::patch('/orders/{id}/status', [OrderController::class, 'updateStatus']);

});
  Route::get('/books', [BookController::class, 'index']);
  Route::get('/books/{id}', [BookController::class, 'show']);

 Route::get('/bookSearch', [BookController::class, 'Search']);
 