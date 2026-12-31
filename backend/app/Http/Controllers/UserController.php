<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
class UserController extends Controller
{
     public function register(Request $request)
  {
    $request->validate([

      'name' => 'required|string|max:255',
      'phone' => 'required|string|max:15|unique:users,phone',
      'password' => 'required|string|min:8|confirmed'
    ]);

    $user = User::create([
      'name' => $request->name,
      'phone' => $request->phone,
      'password' => Hash::make($request->password)

    ]);

    return response()->json([

      "massage" => "User Registered successfully",
      'User' => $user
    ], 201);
  }









   public function login(Request $request)
  {
    $request->validate([

      'phone' => 'required|string',
      'password' => 'required|string'
    ]);
  if (!Auth::attempt($request->only('phone', 'password'))) {
      return response()->json([
        'message' => 'Invalid login details'
      ], 401);
    }

    $user = User::where('phone', $request->phone)->firstOrFail();

    $token = $user->createToken('auth_token')->plainTextToken;

    return response()->json([
      'message' => ' LoggeIn successfully',
      'User' => $user,
      'Token' => $token
      
    ], 201);

  }


  public function logout(Request $request) {
  
    $request->user()->currentAccessToken()->delete();

    return response()->json([
        'message' => 'Logged out successfully'
    ]);

  }


}
