<?php

declare(strict_types=1);

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Storage;
use Symfony\Component\HttpFoundation\BinaryFileResponse;

class StorageFileController extends Controller
{
    /**
     * Serve uploaded public storage images when hosting disables symlinks (e.g. InfinityFree).
     */
    public function __invoke(string $path): BinaryFileResponse
    {
        $cleanPath = ltrim($path, '/');

        if (
            $cleanPath === ''
            || str_contains($cleanPath, '..')
            || str_contains($cleanPath, '\\')
            || str_contains($cleanPath, "\0")
        ) {
            abort(404);
        }

        $allowedPrefixes = ['menus/'];
        $hasAllowedPrefix = false;
        foreach ($allowedPrefixes as $prefix) {
            if (str_starts_with($cleanPath, $prefix)) {
                $hasAllowedPrefix = true;
                break;
            }
        }

        if (! $hasAllowedPrefix) {
            abort(404);
        }

        $extension = strtolower(pathinfo($cleanPath, PATHINFO_EXTENSION));
        $allowedExtensions = ['jpg', 'jpeg', 'png', 'webp', 'gif', 'svg'];

        if (! in_array($extension, $allowedExtensions, true)) {
            abort(404);
        }

        if (! Storage::disk('public')->exists($cleanPath)) {
            abort(404);
        }

        return response()->file(Storage::disk('public')->path($cleanPath), [
            'Cache-Control' => 'public, max-age=31536000',
        ]);
    }
}
