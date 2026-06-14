@extends('landing::layouts.web.master')

@section('title')
    {{ __('Plan') }}
@endsection

@section('main_content')
<div class="custom-container">

    <section class="banner-bg page-header p-4"
        style="
            background: url('{{ asset('assets/images/icons/pricing-banner.jpg') }}');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 350px;
            display: flex;
            align-items: center;
        ">

        <div class="container">
            <p class="mb-0 fw-bolder custom-clr-white"
   style="font-size: 32px;">
    {{ __('Home') }}
    <span class="font-monospace">></span>
    {{ __('Pricing Plan') }}
</p>
        </div>

    </section>

</div>
  @include('landing::web.components.plan')

@endsection
