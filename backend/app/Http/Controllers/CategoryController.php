<?php

namespace App\Http\Controllers;

use App\Models\Category;
use Illuminate\Http\Request;

class CategoryController extends Controller
{
    public function store(Request $request)
{
    $request->validate([
        'name' => 'required|string|max:255|unique:categories,name',
    ]);

    $category = Category::create([
        'name' => $request->name,
    ]);

    return response()->json([
        'message' => 'Category created successfully',
        'data' => $category
    ], 201);
}
 public function index()
  {
    $category = Category::all();
    return response()->json($category, 200);
  }
}
