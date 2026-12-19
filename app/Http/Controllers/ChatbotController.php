<?php

namespace App\Http\Controllers;

use App\Enums\Role;
use App\Services\SipuriChatbot;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class ChatbotController extends Controller
{
    public function index(Request $request, SipuriChatbot $chatbot)
    {
        return response()->view('chat.index', ['suggestions' => $chatbot->suggestions($this->financialRole($request))])
            ->header('Cache-Control', 'private, no-store');
    }

    public function message(Request $request, SipuriChatbot $chatbot): JsonResponse
    {
        $validator = Validator::make($request->only('message'), [
            'message' => ['required', 'string', 'max:1000'],
        ]);

        if ($validator->fails()) {
            return response()->json(['message' => 'Silakan tulis pertanyaan sepanjang 1–1.000 karakter.'], 422)
                ->header('Cache-Control', 'private, no-store');
        }

        return response()->json($chatbot->answer($validator->validated()['message'], $this->financialRole($request)))
            ->header('Cache-Control', 'private, no-store');
    }

    private function financialRole(Request $request): ?Role
    {
        // Use the authenticated account and server session, never a submitted role.
        $user = $request->user();
        if (! $user || ! $user->is_active || $user->must_change_password
            || ! in_array($user->role, [Role::Resident, Role::Admin], true)
            || ! $user->isApproved()
            || ($user->role === Role::Resident && ! $user->hasVerifiedEmail())
            || (int) $request->session()->get('credentials.'.$user->getAuthIdentifier(), 0) !== (int) $user->credentials_version) {
            return null;
        }

        return $user->role;
    }
}
