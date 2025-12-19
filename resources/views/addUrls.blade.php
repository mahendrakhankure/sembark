@extends('layout.app')

@section('content')

<h2>Genrate Short Url</h2>
<form method="POST" action="/storeUrl">
    @csrf

    <div>
        <label>Short URL</label>
        <input type="text" name="shortUrl" placeholder="shortUrl">
        @error('shortUrl')
            <span class="text-danger">{{ $message }}</span>
        @enderror
    </div>
    <button type="submit">Save</button>
</form>
@endsection
