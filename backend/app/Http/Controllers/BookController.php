<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreBookRequest;
use App\Models\Book;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class BookController extends Controller
{
    public function Store(StoreBookRequest $request)
    {
        $validatedData = $request->validated();

        $book = Book::create($validatedData);

        return response()->json([
            'message' => 'Book created successfully',
            'data' => $book,
        ], 201);



    }
public function index(Request $request)
{
    $query = Book::where('quantity', '>', 0);

   if ($request->has('category_id')) {

        $request->validate([
            'category_id' => 'required|integer|exists:categories,id'
        ]);

        $query->where('category_id', $request->category_id);
    }

    $books = $query->get();

    return response()->json($books, 200);
}

   
     public function Search(Request $request)
{
    $books = Book::query();

    if ($request->name) {
        $books->where('name', 'LIKE', '%' . $request->name . '%');
    }

    if ($request->category) {
        $books->whereHas('category', function ($q) use ($request) {
            $q->where('name', 'LIKE', '%' . $request->category . '%');
        });
    }

    return response()->json($books->get(), 200);
} 
public function show($id)
{
    $book = Book::with('category')->findOrFail($id);

    return response()->json($book, 200);
}
}

