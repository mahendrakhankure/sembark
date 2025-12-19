<?php

namespace App\Http\Middleware;

use Illuminate\Auth\Middleware\Authenticate as Middleware;

class Authenticate extends Middleware
{
    /**
     * Get the path the user should be redirected to when they are not authenticated.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return string|null
     */
    protected function redirectTo($request)
    {
        // die('working');
        if (! $request->expectsJson()) {
            // Redirect admins to admin login when using admin_web guard
            if ($request->is('admin/*')) {
                return url('/admin/login');
            }
            return route('login');
        }
    }
}
