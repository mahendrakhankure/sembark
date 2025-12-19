<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/login', function () {
    return view('login');
})->name('login');

Route::get('/addUrls', function () {
    return view('addUrls');
});

Route::get('/invite', function () {
    return view('invite');
});


Route::post('/adminLogin', [\App\Http\Controllers\AdminController::class, 'login']);
Route::post('/logout', [\App\Http\Controllers\AdminController::class, 'logout']);
// Route::middleware(['jwt.auth'])->group(function () {
Route::middleware(['auth'])->group(function () {
    Route::get('/dashboard', [\App\Http\Controllers\AdminController::class, 'dashboard']);
    Route::get('/dashboardData', [\App\Http\Controllers\AdminController::class, 'dashboardData']);
    Route::post('/teamMembersData', [\App\Http\Controllers\AdminController::class, 'teamMembersData']);
    Route::post('/storeUrl', [\App\Http\Controllers\AdminController::class, 'storeUrl']);
    Route::post('/dashboardDataUrls', [\App\Http\Controllers\AdminController::class, 'dashboardDataUrls']);
    Route::post('/inviteUser', [\App\Http\Controllers\AdminController::class, 'inviteUser']);
    Route::get('/inviteUserData', [\App\Http\Controllers\AdminController::class, 'inviteUserData']);
    Route::post('/teamMembersList', [\App\Http\Controllers\AdminController::class, 'teamMembersList']);
    Route::post('/addHits', [\App\Http\Controllers\AdminController::class, 'addHits']);
    
    
});