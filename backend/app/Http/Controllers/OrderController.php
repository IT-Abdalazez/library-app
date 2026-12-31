<?php

namespace App\Http\Controllers;

use App\Http\Requests\StoreOrderRequest;
use App\Models\Book;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class OrderController extends Controller
{
    // الطلب 3: إنشاء طلب استعارة
    public function store(StoreOrderRequest $request)
    {
        $data = $request->validated();

        $order = DB::transaction(function () use ($request, $data) {

            $order = Order::create([
                'user_id' => $request->user()->id,
                'address' => $data['address'],
                'payment_method' => $data['payment_method'],
            ]);

            foreach ($data['items'] as $item) {

                $book = Book::where('id', $item['book_id'])
                    ->lockForUpdate()
                    ->firstOrFail();

                $quantity = $item['quantity'] ?? 1;

                if ($book->quantity < $quantity) {
                    throw ValidationException::withMessages([
                        'quantity' => 'Requested quantity is not available for book: ' . $book->name,
                    ]);
                }
                   

                $order->items()->create([
                    'book_id' => $book->id,
                    'quantity' => $quantity,
                    'return_date' => $item['return_date'],
                ]);
            }

            return $order;
        });

        return response()->json([
            'message' => 'Order created successfully',
            'data' => $order->fresh(['items.book']),
        ], 201);
    }
    

     public function index(Request $request)
    {
        $orders = Order::with('items.book')
            ->where('user_id', $request->user()->id)
            ->latest()
            ->get();

        return response()->json($orders, 200);
    }

    // الطلب 4: عرض طلب واحد (يجب أن يكون للمستعير نفسه)
    public function show(Request $request,int $id)
    {
        $order = Order::with('items.book')
            ->where('user_id', $request->user()->id)
            ->findOrFail($id);

        return response()->json($order, 200);
    }
public function updateStatus(Request $request, int $id)
{
    $data = $request->validate([
        'status' => 'required|in:preparing,sent,received',
    ]);

    $order = DB::transaction(function () use ($request, $data, $id) {
        $order = Order::where('user_id', $request->user()->id)
            ->lockForUpdate()
            ->findOrFail($id);

        $next = ['preparing' => 'sent', 'sent' => 'received'];

        if (($next[$order->status] ?? null) !== $data['status']) {
            throw ValidationException::withMessages([
                'status' => 'Invalid status change',
            ]);
        }

        if ($data['status'] === 'sent') {
            foreach ($order->items as $item) {
                $book = Book::lockForUpdate()->findOrFail($item->book_id);

                if ($book->quantity < $item->quantity) {
                    throw ValidationException::withMessages([
                        'quantity' => 'Not enough quantity for book: ' . $book->name,
                    ]);
                }

                $book->decrement('quantity', $item->quantity);
            }
        }

        $order->status = $data['status'];
        $order->save();

        return $order;
    });

    return response()->json([
        'message' => 'Order status updated successfully',
        'data' => $order->load('items.book'),
    ], 200);
}



public function adminIndex()
{
    $orders = Order::with(['user', 'items.book'])->latest()->get();

    return response()->json($orders, 200);
}

// الطلب 5: تغيير حالة أي طلب
public function adminUpdateStatus(Request $request, int $id)
{
    $data = $request->validate([
        'status' => 'required|in:preparing,sent,received',
    ]);

    $order = DB::transaction(function () use ($data, $id) {
        $order = Order::lockForUpdate()->findOrFail($id);

        $next = ['preparing' => 'sent', 'sent' => 'received'];

        if (($next[$order->status] ?? null) !== $data['status']) {
            throw ValidationException::withMessages([
                'status' => 'Invalid status change',
            ]);
        }

        if ($data['status'] === 'sent') {
            foreach ($order->items as $item) {
                $book = Book::lockForUpdate()->findOrFail($item->book_id);

                if ($book->quantity < $item->quantity) {
                    throw ValidationException::withMessages([
                        'quantity' => 'Not enough quantity for book: ' . $book->name,
                    ]);
                }

                $book->decrement('quantity', $item->quantity);
            }
        }

        $order->status = $data['status'];
        $order->save();

        return $order;
    });

    return response()->json($order->load('items.book'), 200);
}

// الطلب 5: حالة الدفع
public function updatePaymentStatus(Request $request, int $id)
{
    $data = $request->validate([
        'payment_status' => 'required|in:unpaid,paid',
    ]);

    $order = Order::findOrFail($id);
    $order->payment_status = $data['payment_status'];
    $order->save();

    return response()->json($order, 200);
}













}