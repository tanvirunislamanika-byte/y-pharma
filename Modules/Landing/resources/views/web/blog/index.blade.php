@extends('landing::layouts.web.master')

@section('title')
    {{ __('Blog') }}
@endsection

@section('main_content')
<div class="custom-container mb-4">

    <div class="banner-bg blog-header p-4"
        style="
            background: url('{{ asset('assets/images/icons/blog-banner.jpg') }}');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 350px;
            display: flex;
            align-items: center;
        ">

        <div class="container">
            <p class="mb-0 fw-bolder custom-clr-white"
               style="font-size: 40px;">
                {{ __('Home') }}
                <span class="font-monospace">></span>
                {{ __('Blog') }}
            </p>
        </div>

    </div>

</div>
    @include('landing::web.components.blog')
@endsection
