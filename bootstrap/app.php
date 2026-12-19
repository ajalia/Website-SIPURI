<?php
use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;
return Application::configure(basePath: dirname(__DIR__))
 ->withRouting(web:__DIR__.'/../routes/web.php',commands:__DIR__.'/../routes/console.php',health:'/up')
 ->withMiddleware(function(Middleware $middleware): void {
    $middleware->alias(['resident.email'=>\App\Http\Middleware\EnsureResidentEmailVerified::class,'credentials'=>\App\Http\Middleware\EnsureCredentialSession::class,'account'=>\App\Http\Middleware\EnsureAccountAccess::class,'role'=>\App\Http\Middleware\RequireRole::class]);
    $middleware->redirectGuestsTo(fn()=>route('login'));
    $middleware->redirectUsersTo(fn()=>route('dashboard'));
    $middleware->validateCsrfTokens();
 })
 ->withExceptions(function(Exceptions $exceptions): void {$exceptions->dontFlash(['current_password','email_password','password','password_confirmation','token']);})->create();
