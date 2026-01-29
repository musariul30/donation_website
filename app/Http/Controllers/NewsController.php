<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Http;

class NewsController extends Controller
{
    public function getNews()
    {
        // Ambil API key dari .env
        $apiKey = env('HP-F9fe-xP9nMHmKgEN-l9MUAgZJoGAE6JbjJr2VQt6JGxfW');

        // URL untuk mendapatkan berita terkini menggunakan Currents API
        $url = 'https://api.currentsapi.services/v1/latest-news?country=ID&&category=disaster&apiKey=HP-F9fe-xP9nMHmKgEN-l9MUAgZJoGAE6JbjJr2VQt6JGxfW' . $apiKey;

        // Request ke API menggunakan Laravel HTTP Client
        $response = Http::get($url);

        // Cek apakah request berhasil
        if ($response->successful()) {
            // Ambil data dari API
            $data = $response->json();

            // Kirimkan data sebagai JSON ke frontend
            return response()->json($data);
        } else {
            return response()->json([
                'status' => 'error',
                'message' => 'Failed to load news.'
            ]);
        }
    }
}
