@extends('layout.app')

@section('content')

<h2>Genrate Short Url</h2>

<form method="POST" action="/inviteUser">
    @csrf

    <div class="form-group">
        <label for="name">Name</label>
        <input type="text" name="name" class="form-control" id="name" placeholder="name">
        @error('name')
            <span class="text-danger">{{ $message }}</span>
        @enderror
    </div>
    <div class="form-group">
        <label for="email">Email</label>
        <input type="text" name="email" class="form-control" id="email" placeholder="email">
        @error('email')
            <span class="text-danger">{{ $message }}</span>
        @enderror
    </div>
    
    <div class="form-group">
        <label for="role">Role</label>
        <select class="form-control"  name="inviteTo" id="role">
        </select>
        @error('inviteTo')
            <span class="text-danger">{{ $message }}</span>
        @enderror
    </div>
    <button type="submit">Save</button>
</form>
@endsection

@push('scripts')
<script>
    $(document).ready(function() {
        $.ajax({
            url: '/teamMembersList',
            type: 'POST',
            dataType: 'json',
            data:{
                _token: $('meta[name="csrf-token"]').attr('content')
            },
            success: function(data) {
                console.log('Data:', data);
                $('#role').empty().append('<option value="">Select Role</option>');

                $.each(data, function (index, item) {
                    $('#role').append(
                        '<option value="' + item.id + '">' + item.name + '</option>'
                    );
                });
            },
            error: function(jqXHR, status, error) {
                console.error('Error fetching data:', error);
            }
        });
    });
</script>
@endpush