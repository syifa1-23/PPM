<?php

namespace App\Http\Controllers;

use App\Models\Transaksi;
use Illuminate\Http\Request;

class TransaksiController extends Controller
{
    public function index()
    {
        return response()->json([
            'status' => true,
            'data' => Transaksi::all()
        ]);
    }

    public function store(Request $request)
    {
        $transaksi = Transaksi::create([
            'id_produk' => $request->id_produk,
            'qty' => $request->qty,
            'total_harga' => $request->total_harga
        ]);

        return response()->json([
            'status' => true,
            'data' => $transaksi
        ]);
    }
}
