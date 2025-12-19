@extends('layout.app')

@section('content')
@if(auth()->user() && auth()->user()->role === 'Admin'))
<div class="container mt-5">
<a href="/addUrls" class="btn btn-primary"><p>Genrate Short Url</p></a>
<select id="sDate">
    <option value='today'>Today<option>
    <option value='LastWeek'>Last Week<option>
    <option value='LastMonth'>Last Month<option>
</select>
    <table class="table table-bordered" id="user-table1">
        <thead>
            <tr>
                <th>No</th>
                <th>Short Url</th>
                <th>Long Url</th>
                <th>Hits</th>
                <th>Created On</th>
            </tr>
        </thead>
    </table>
</div>
<div class="container mt-5">
    <h2 class="mb-4">Team Members</h2><a href="/invite" class="btn btn-primary"><span class="btn btn-primary" style="float:left">Invide</span></a>
    <table class="table table-bordered" id="user-table">
        <thead>
            <tr>
                <th>No</th>
                <th>Name</th>
                <th>Email</th>
                <th>Role</th>
                <th>Total Genrated Url</th>
                <th>Total Url Hits</th>
            </tr>
        </thead>
    </table>
</div>
@endif
@if(auth()->user() && (auth()->user()->role === 'Member'))
<div class="container mt-5">
<a href="/addUrls" class="btn btn-primary"><p>Genrate Short Url</p></a>
<select id="sDate">
    <option value='today'>Today<option>
    <option value='LastWeek'>Last Week<option>
    <option value='LastMonth'>Last Month<option>
</select>
    <table class="table table-bordered" id="user-table1">
        <thead>
            <tr>
                <th>No</th>
                <th>Short Url</th>
                <th>Long Url</th>
                <th>Hits</th>
                <th>Created On</th>
            </tr>
        </thead>
    </table>
</div>
@endif
@if(auth()->user() && auth()->user()->role === 'Super Admin'))
<div class="container mt-5">
    <h2 class="mb-4">Clients</h2><a href="/invite" class="btn btn-primary"><span class="btn btn-primary" style="float:left">Invite</span></a>
    <table class="table table-bordered" id="user-table2">
        <thead>
            <tr>
                <th>No</th>
                <th>Client Name</th>
                <th>Users</th>
                <th>Invite By</th>
                <th>Invite To</th>
                <th>Created On</th>
            </tr>
        </thead>
    </table>
</div>
<div class="container mt-5">
<select id="sDate">
    <option value='today'>Today<option>
    <option value='LastWeek'>Last Week<option>
    <option value='LastMonth'>Last Month<option>
</select>
    <table class="table table-bordered" id="user-table1">
        <thead>
            <tr>
                <th>No</th>
                <th>Short Url</th>
                <th>Long Url</th>
                <th>Hits</th>
                <th>Created On</th>
            </tr>
        </thead>
    </table>
</div>
@endif
@endsection

@push('scripts')
<script>
    $(document).ready(function() {
        console.log('working')
        const token = localStorage.getItem('token');
        console.log(token)
        var table = $('#user-table').DataTable({
            searching: false,
            processing: true,
            serverSide: true,
            ajax: {
                url: "/dashboardData",
                type: "GET", // Use "GET" or "POST" inside the ajax object
                error: function (xhr, error, thrown) {
                    console.log("XHR Error:", xhr.responseText);
                }
            },
            columns: [
                {data: 'DT_RowIndex', name: 'DT_RowIndex', orderable: false, searchable: false},
                {data: 'name', name: 'name'},
                {data: 'email', name: 'email'},
                {data: 'role', name: 'role'},
                {data: 'genratedUrl', name: 'genratedUrl'},
                {data: 'urlHits', name: 'urlHits'},
            ]
        });




        var table1 = $('#user-table1').DataTable({
            searching: false,
            processing: true,
            serverSide: true,
            dom: 'Bfrtip',
            buttons: [
                'copy',
                'csv',
                'excel',
                'pdf',
                'print'
            ],
            ajax: {
                url: "/dashboardDataUrls",
                type: "POST",
                data: function (d) {
                    d._token = $('meta[name="csrf-token"]').attr('content');
                    d.created_at = $('#sDate').val();
                }
            },
            columns: [
                { data: 'DT_RowIndex', orderable: false, searchable: false },
                { data: 'shortUrl' },
                {
                    data: 'longUrl',
                    render: function (data, type, row) {
                        if (type === 'display') {
                            return `<span onclick="addHits(${row.id},'${row.longUrl}')">${data}</span>`;
                        }
                        return data;
                    }
                },
                {
                    data: 'hits',
                    render: function (data, type, row) {
                        if (type === 'display') {
                            return `<span id="${row.id}">${data}</span>`;
                        }
                        return data;
                    }
                },
                { data: 'created_at' }
            ]
        });

        $('#sDate').on('change', function () {
            table1.ajax.reload(); // 👈 re-hit API with param
        });


        var table2 = $('#user-table2').DataTable({
            searching: false,
            processing: true,
            serverSide: true,
            ajax: {
                url: "/inviteUserData",
                type: "GET", // Use "GET" or "POST" inside the ajax object
                error: function (xhr, error, thrown) {
                    console.log("XHR Error:", xhr.responseText);
                }
            },
            columns: [
                {data: 'DT_RowIndex', name: 'DT_RowIndex', orderable: false, searchable: false},
                {data: 'name', name: 'name'},
                {data: 'email', name: 'email'},
                {data: 'inviteByName', name: 'inviteByName'},
                {data: 'inviteToName', name: 'inviteToName'},
                {data: 'created_at', name: 'created_at'},
            ]
        });
    });

    function addHits(id,url){
        $.ajax({
            url: '/addHits',
            type: 'POST',
            dataType: 'json',
            data:{
                _token: $('meta[name="csrf-token"]').attr('content'),
                id:id
            },
            success: function(data) {
                if(data.status==200){
                    console.log('working');
                    let currentHits = parseInt($('#' + id).text()) || 0;
                    $('#' + id).text(currentHits + 1);
                    window.open(url, "_blank")
                }
                console.log('Data:', data);
            },
            error: function(jqXHR, status, error) {
                console.error('Error fetching data:', error);
            }
        });
    }
</script>
@endpush