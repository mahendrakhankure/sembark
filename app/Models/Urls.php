<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Urls extends Model
{
    //
    protected $fillable = [
        'shortUrl',
        'longUrl',
        'hits',
        'createdBy',
    ];
}
