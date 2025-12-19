<?php

namespace App\Http\Controllers;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\Request;
use App\Models\User;
use App\Models\Urls;
use App\Models\Invitation;
use PHPOpenSourceSaver\JWTAuth\Facades\JWTAuth;
use Yajra\DataTables\Facades\DataTables;
use Carbon\Carbon;
use Illuminate\Support\Facades\Auth;
class AdminController extends Controller
{
    //login
    public function login(Request $request)
    {
        // die(Hash::make('12345678'));
        $data = $request->validate([
            'email' => 'required|string|email|exists:users,email',
            'password' => 'required|string',
        ]);

        $admin = User::where('email', $data['email'])->first();

        if (!$admin || !Hash::check($request->password, $admin->password)) {
            return response()->json([
                'message' => 'Invalid credentials',
                'status'=>401,
                'errors' => [
                    'email' => ['The provided credentials do not match our records.']
                ]
            ], 401);
        }
        try{
            Auth::login($admin);
            return redirect()
            ->to('/dashboard')
            ->with('success', 'URL saved successfully');
        }catch(error $e){
            die($e);
        }
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect('/login')->with('status', 'You have been logged out.');
    }

    public function dashboard(Request $request)
    {
        return view('dashboard');
    }
    public function dashboardData(Request $request)
    {
        if ($request->ajax()) {
            $data = User::query();
            return DataTables::of($data)
                ->addIndexColumn()
                ->addColumn('action', function($row){
                    return '<button class="btn btn-sm btn-primary">Edit</button>';
                })
                ->rawColumns(['action'])
                ->make(true);
        }
    }

    public function storeUrl(Request $request)
    {
        $data = $request->validate([
            'shortUrl' => 'required|string|unique:urls',
        ]);
        
        $admin = Urls::create([
            'shortUrl' => $data['shortUrl'],
            'longUrl' => $data['shortUrl'],
            'createdBy' => auth()->user()->id,
        ]);
        if ($admin) {
            return redirect()
                ->to('/dashboard')
                ->with('success', 'URL saved successfully');
        }
        return back()->with('error', 'Something went wrong');
    }

    public function teamMembersData(Request $request)
    {
        if ($request->ajax()) {
            $data = User::query(); // Use query() for server-side processing
            return DataTables::of($data)
                ->addIndexColumn()
                ->addColumn('action', function($row){
                    return '<button class="btn btn-sm btn-primary">Edit</button>';
                })
                ->rawColumns(['action'])
                ->make(true);
        }
    }

    public function teamMembersList(Request $request)
    {
        if ($request->ajax()) {
            $data = User::query()->select('id', 'name')->get()->toArray(); // Use query() for server-side processing
            return json_encode($data);
        }
    }

    public function dashboardDataUrls(Request $request)
    {
        if ($request->ajax()) {
            $data = Urls::query(); // Use query() for server-side processing
            if (!empty($request->input('created_at'))) {
                
                if(auth()->user()->role=='Member'){
                    $data->where('createdBy', auth()->user()->id);
                }
                $createdOn = $request->input('created_at');
                if($createdOn=='LastMonth'){
                    $startOfLastMonth = Carbon::now()->subMonth()->startOfMonth();
                    $endOfLastMonth   = Carbon::now()->subMonth()->endOfMonth();
                    $data->whereBetween('created_at', [
                        $startOfLastMonth,
                        $endOfLastMonth
                    ]);
                }else if($createdOn=='LastWeek'){
                    $startOfLastWeek = Carbon::now()->subWeek()->startOfWeek();
                    $endOfLastWeek   = Carbon::now()->subWeek()->endOfWeek();
                    $data->whereBetween('created_at', [
                        $startOfLastWeek,
                        $endOfLastWeek
                    ]);
                }else if($createdOn=='today'){
                    $data->whereBetween('created_at', [
                        date('Y-m-d') . ' 00:00:00',
                        date('Y-m-d')   . ' 23:59:59'
                    ]);
                }
            }
            return DataTables::of($data)
                ->addIndexColumn()
                ->addColumn('action', function($row){
                    return '<button class="btn btn-sm btn-primary">Edit</button>';
                })
                ->rawColumns(['action'])
                ->make(true);
        }
    }

    public function inviteUser(Request $request)
    {
        $data = $request->validate([
            'email' => 'required|string|email|unique:invitations,email',
            'name' => 'required|string',
            'inviteTo' => 'required|string',
        ]);
        $admin = Invitation::create([
            'name' => $data['name'],
            'email' => $data['email'],
            'inviteTo' => $data['inviteTo'],
            'inviteBy' => auth()->user()->id,
        ]);
        if ($admin) {
            return redirect()
                ->to('/dashboard')
                ->with('success', 'URL saved successfully');
        }
        return back()->with('error', 'Something went wrong');
    }

    public function inviteUserData(Request $request)
    {
        if ($request->ajax()) {
            $data = Invitation::query()
                ->join('users as u1', 'u1.id', '=', 'invitations.inviteTo')
                ->join('users as u2', 'u2.id', '=', 'invitations.inviteBy')
                ->select(
                    'invitations.*',
                    'u1.name as inviteToName',
                    'u2.name as inviteByName'
                )
                ->get();
            return DataTables::of($data)
                ->addIndexColumn()
                ->addColumn('action', function($row){
                    return '<button class="btn btn-sm btn-primary">Edit</button>';
                })
                ->rawColumns(['action'])
                ->make(true);
        }
    }


    public function addHits(Request $request)
    {
        $data = $request->validate([
            'id' => 'required|numeric',
        ]);
        
        $hits = Urls::where('id', $data['id'])->increment('hits');
        if ($hits) {
            return response()->json([
                'status' => 200,
                'message' => "Hits increased successfully" // Fixed typo "massage"
            ], 200);
        }
        return response()->json([
            'status' => 401,
            'message' => "Somthing went wrong"
        ], 404);
    }
    
    
}
