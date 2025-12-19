<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>Admin Login</title>
    <link rel="stylesheet" href="/css/app.css">
    <style>
        body { font-family: ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Ubuntu, Cantarell, Noto Sans, Helvetica Neue, Arial, "Apple Color Emoji", "Segoe UI Emoji"; background:#0f172a; color:#e2e8f0; }
        .container { max-width:420px; margin:8vh auto; padding:24px; background:#111827; border-radius:12px; box-shadow:0 10px 25px rgba(0,0,0,.4); }
        h1 { margin:0 0 16px; font-size:22px; }
        label { display:block; margin:12px 0 6px; font-size:14px; color:#cbd5e1; }
        input { width:100%; padding:10px 12px; border-radius:8px; border:1px solid #374151; background:#0b1220; color:#e2e8f0; }
        button { width:100%; margin-top:16px; padding:10px 12px; border-radius:8px; border:0; background:#2563eb; color:#fff; font-weight:600; cursor:pointer; }
        button:disabled { opacity:.6; cursor:not-allowed; }
        .muted { color:#94a3b8; font-size:13px; margin-top:8px; }
        .card { margin-top:18px; padding:12px; border:1px solid #1f2937; border-radius:8px; background:#0b1220; }
        .error { color:#fca5a5; font-size:14px; margin-top:8px; }
        .success { color:#86efac; font-size:14px; margin-top:8px; }
    </style>
    <script>
        async function login(e){
            e.preventDefault();
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value.trim();
            const out = document.getElementById('status');
            
            const token = document.querySelector('meta[name="csrf-token"]').getAttribute('content');
            out.textContent = '';
            if(!email){ out.textContent = 'Enter Email ID'; out.className='error'; return; }
            try{
                const res = await fetch('/adminLogin', { method:'POST', headers:{'Content-Type':'application/json','X-CSRF-TOKEN': token}, body: JSON.stringify({ email,password }) });
                
                const data = await res.json();
                console.log(data)
                if(res.status===200){ 
                    localStorage.setItem('token', data.token);
                    window.location.href = '/dashboard';
                }
                else { out.textContent = data.message || 'Failed to send OTP'; out.className='error'; }
            }catch(err){ out.textContent = 'Network error'; out.className='error'; }
        }
    </script>
    </head>
<body>
    <div class="container">
        <h1>Admin Login</h1>
        <!-- <form onsubmit="login(event)"> -->
        <form action="/adminLogin" method="post">
            @csrf 
            <label for="email">Email</label>
            <input name="email" id="email" placeholder="email" type="email" />
            
            <label for="password">Password</label>
            <input name="password" id="password" placeholder="Password" type="password" />
            <button type="submit">Submit</button>
        </form>
        <div id="status" class="muted"></div>
    </div>
</body>
</html>


