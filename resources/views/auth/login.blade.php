@extends('layouts.auth.app')

@section('title')
    {{ __('Login') }}
@endsection

@section('main_content')
    <div class="footer position-relative">
        <div class="mybazar-login-section d-flex" style="height: 100vh !important;">
           <div class="login-container d-flex align-items-center m-auto justify-content-center"
     style="max-width: 900px; width: 100%; padding: 20px; overflow: hidden;">

                <div class="mybazar-login-wrapper w-100 m-auto">
                    <div class="login-columns">
                        <div class="login-wrapper">
                            <div class="login-body w-100">
                            @php
                                $demoAccounts = [
                                    [
                                        'title' => __('Super Admin Demo'),
                                        'email' => 'superadmin@gmail.com',
                                        'password' => '12345678',
                                    ],
                                    [
                                        'title' => __('Pharmacy Store Demo'),
                                        'email' => 'userstore@gmail.com',
                                        'password' => '12345678',
                                    ],
                                ];
                            @endphp
                            @if ($errors->any())
                                <div class="alert alert-danger">
                                    <ul class="mb-0">
                                        @foreach ($errors->all() as $error)
                                            <li>{{ $error }}</li>
                                        @endforeach
                                    </ul>
                                </div>
                            @endif
                             <h2 class="login-form-title text-center mb-3">
                                    {{ __('Login') }}
                                </h2>
                            <form method="POST" action="{{ route('login') }}" class="login-form">
                                @csrf
                                <div class="input-group">
                                    <span><img src="{{ asset('assets/images/icons/user.png') }}" alt="img"></span>
                                    <input type="email" name="email" class="form-control email"
                                        placeholder="{{ __('Enter your Email') }}" value="{{ old('email') }}">
                                </div>

                                <div class="input-group">
                                    <span><img src="{{ asset('assets/images/icons/lock.png') }}" alt="img"></span>
                                    <span class="hide-pass">
                                        <img src="{{ asset('assets/images/icons/Hide.svg') }}" alt="img">
                                        <img src="{{ asset('assets/images/icons/show.svg') }}" alt="img">
                                    </span>
                                    <input type="password" name="password" class="form-control password" placeholder="{{ __('Password') }}">
                                </div>

                                <div class="mt-lg-3 mb-0 forget-password">
                                    <label class="custom-control-label">
                                        <input type="checkbox" name="remember" class="custom-control-input" {{ old('remember') ? 'checked' : '' }}>
                                        <span>{{ __('Remember me') }}</span>
                                    </label>
                                    <a href="{{ route('password.request') }}">{{ __('Forgot Password?') }}</a>
                                </div>

                                <button type="submit" class="btn login-btn submit-btn">{{ __('Log In') }}</button>
                                <div class="demo-credentials">
                                    @foreach ($demoAccounts as $account)
                                        <div class="demo-credentials-row">
                                            <div class="demo-credentials-title">{{ $account['title'] }}</div>
                                            
                                            <div class="demo-credential-inline">
                                                <span class="demo-credential-text">{{ __('User') }}: <code class="text-red">{{ $account['email'] }}</code></span>
                                                <button
                                                    class="demo-copy-btn"
                                                    type="button"
                                                    data-copy-text="{{ $account['email'] }}"
                                                    aria-label="{{ __('Copy user') }}">
                                                    <i class="far fa-copy"></i>
                                                </button>
                                            </div>
                                            <div class="demo-credential-inline">
                                                <span class="demo-credential-text">{{ __('Password') }}: <code class="text-red">{{ $account['password'] }}</code></span>
                                                <button
                                                    class="demo-copy-btn"
                                                    type="button"
                                                    data-copy-text="{{ $account['password'] }}"
                                                    aria-label="{{ __('Copy password') }}">
                                                    <i class="far fa-copy"></i>
                                                </button>
                                            </div>
                                        </div>
                                    @endforeach
                                </div>


                                <div class="row d-flex flex-wrap mt-2 justify-content-between">
                                    <div class="col">
                                        <a href="{{ route('home') }}">{{ __("Back to Home") }}</a>
                                    </div>
                                    <div class="col text-end">
                                        <a class="text-primary" href="javascript:void()" data-bs-target="#registration-modal" data-bs-toggle="modal">{{ __("Create an account.") }}</a>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                    
                    <div class="login-aside shadow-sm  bg-white p-4">
                        <!-- Logo -->
                        <div class="text-center mb-4 mt-3">
                            <img src="{{ asset('assets/images/login/login-logo.svg') }}"
                                 alt="Logo"
                                 class="aside-logo img-fluid">
                        </div>

                        <!-- Welcome Text -->
                        <h2 class="text-center login-title mb-4">{{ __('Welcome to') }}<span>{{ __(env('APP_NAME')) }}</span></h2>
                        <h6 class="text-center login-para mb-4">{{ __('Welcome back, Please login in to your account') }}</h6>

                        <!-- Illustration -->
                        <div class="aside-graphic text-center mb-4">
                            <img src="{{ asset('assets/images/icons/login.png') }}"
                                 alt="{{ __('Pharmacy illustration') }}"
                                 class="img-fluid floating-graphic">
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
    </div>
    <input type="hidden" data-model="Login" id="auth">
@endsection

@push('modal')
@include('landing::web.components.signup')
@endpush

@push('js')
<script src="{{ asset('assets/js/auth.js') }}"></script>
<script>
        document.addEventListener('DOMContentLoaded', () => {
            const copyButtons = document.querySelectorAll('.demo-copy-btn');

            copyButtons.forEach((button) => {
                const defaultMarkup = button.innerHTML;

                button.addEventListener('click', async () => {
                    try {
                        await navigator.clipboard.writeText(button.dataset.copyText || '');
                        button.textContent = 'Copied';
                        button.classList.add('copied');

                        setTimeout(() => {
                            button.innerHTML = defaultMarkup;
                            button.classList.remove('copied');
                        }, 1600);
                    } catch (error) {
                        // Keep the interaction silent if clipboard access is unavailable.
                    }
                });
            });
        });
    </script>
@endpush

@push('css')
<style>
    .demo-credentials {
        display: grid;
        gap: 8px;
        margin: 12px 0 8px;
    }

    .demo-credentials-row {
        display: block;
        align-items: center;
        flex-wrap: wrap;
        gap: 8px 12px;
        padding: 8px 10px;
        border: 1px solid rgba(0, 0, 0, 0.08);
        border-radius: 10px;
        background: #f8fafc;
    }

    .demo-credentials-title {
        font-size: 13px;
        font-weight: 700;
        color: #0f172a;
        margin-right: 4px;
    }

    .demo-credential-inline {
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .demo-credential-text {
        color: #0f172a;
        font-size: 12px;
        line-height: 1.4;
        word-break: break-all;
    }

    .demo-credential-text code {
        padding: 0;
        background: transparent;
        color: #0f172a;
        font-size: inherit;
    }

    .demo-copy-btn {
        border: 0;
        background: transparent;
        color: #2563eb;
        font-size: 13px;
        font-weight: 600;
        line-height: 1;
        padding: 0;
        flex-shrink: 0;
    }

    .demo-copy-btn.copied {
        color: #16a34a;
    }

    .mybazar-login-wrapper {
        width: 100%;
        overflow: hidden;
         /* 🔥 added to fix height overflow issue */
    }

    .aside-logo {
        max-width: 180px;
        height: auto;
    }

    /* LAYOUT */
    .login-columns {
    display: flex;
    align-items: stretch;
    justify-content: center;
    gap: 0;
    width: 100%;
}

    

    /* LEFT FORM */
.login-wrapper {
    flex: 0 0 50%;
    max-width: 50%;
    width: 50%;
    margin: 0;


        /* ONLY LEFT SIDE ROUND */
        border-top-left-radius: 16px !important;
        border-bottom-left-radius: 16px !important;
        border-top-right-radius: 0 !important;
        border-bottom-right-radius: 0 !important;

        overflow: hidden;
    }

   @media (max-width: 768px) {
    .login-columns {
        justify-content: center;
        align-items: center;
    }

    .login-wrapper {
        flex: 0 0 100%;
        max-width: 100%;
        width: 100%;
        margin: 0 auto;
    }

    .login-aside {
        display: none !important;
    }
}


@media (max-width: 768px) {
    .login-wrapper {
        flex: 0 0 100%;
        max-width: 100%;
        width: 100%;

        margin: 0 auto; /* 🔥 center fix */
    }

    .login-aside {
        display: none !important;
    }

    .login-columns {
        justify-content: center; /* 🔥 extra safety center */
    }

    .mybazar-login-wrapper {
        display: flex;
        justify-content: center;
        align-items: center;
    }
}

   /* RIGHT SIDE */
        .login-aside {
        flex: 0 0 50%;
        max-width: 50%;
        width: 50%;
        margin: 0;

        box-shadow: 0 24px 60px rgba(15, 23, 42, 0.08);

        /* ONLY RIGHT SIDE ROUND */
        border-top-left-radius: 0 !important;
        border-bottom-left-radius: 0 !important;
        border-top-right-radius: 16px !important;
        border-bottom-right-radius: 16px !important;

        overflow: hidden;
    } 

    

    /* TEXT */
    .login-title {
        font-size: 26px !important;
        line-height: 1.3;
        font-weight: 700;
    }

    .login-para {
        font-size: 14px !important;
        line-height: 1.5;
        color: #64748b;
    } 

    /* INPUT ROUND STYLE */
.input-group {
    border-radius: 12px;
    overflow: hidden;
}

.input-group .form-control {
    border-radius: 12px !important;
}

    .avatar-img {
        width: 150px;
        height: 150px;
        object-fit: cover;
        border: 6px solid #f8fafc;
    }

    .aside-graphic {
        position: relative;
    }

    .floating-graphic {
        max-width: 200px; /* এখানে size control করবে */
    width: 100%;
    height: auto;
        animation: float 6s ease-in-out infinite;
    }

    @keyframes float {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-18px); }
    }

    .login-aside h3 {
        font-size: 1.5rem;
        font-weight: 700;
    }

    .login-aside p {
        color: #475569;
        line-height: 1.6;
    }

    /* RESPONSIVE */
    @media (max-width: 992px) {
        .login-columns {
            flex-wrap: wrap;
        }

        .login-wrapper,
        .login-aside {
            max-width: 100%;
        }

        .login-wrapper {
            border-radius: 16px 16px 0 0 !important;
        }

        .login-aside {
            border-radius: 0 0 16px 16px !important;
        }

        .login-title {
            font-size: 22px !important;
        }

        .login-para {
            font-size: 13px !important;
        }
    }
</style>
@endpush