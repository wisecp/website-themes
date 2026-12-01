{if $payment_methods}
<div class="card" data-payment-state="methods">
    <div class="card-body p-4">
        <div class="checkout-head">
            <span class="icon-disc"><i class="bi bi-credit-card"></i></span>
            <div>
                <h2 class="h6 fw-semibold mb-0">{lang key='website/checkout/payment-title'}</h2>
                <p class="fs-8 text-body-secondary mb-0">{lang key='website/checkout/payment-sub'}</p>
            </div>
        </div>

        {hook name='ui:client.checkout.payment.before'}

        {include file='components/payment-methods.tpl'}

        {include file='components/checkout-pay-footer.tpl'}
    </div>
</div>
{elseif $payment_country_pending|default:false || ($payment_state|default:'') == 'member' || ($payment_state|default:'') == 'none'}
{assign var=pay_note value=$payment_state|default:'pending'}
<div class="card" data-payment-state="{$pay_note}">
    <div class="card-body p-4">
        <div class="checkout-head">
            <span class="icon-disc"><i class="bi bi-credit-card"></i></span>
            <div>
                <h2 class="h6 fw-semibold mb-0">{lang key='website/checkout/payment-title'}</h2>
                <p class="fs-8 text-body-secondary mb-0">{lang key='website/checkout/payment-sub'}</p>
            </div>
        </div>

        <div class="pay-detail-list" role="status">
            <div class="pay-detail">
                <i class="bi bi-info-circle text-body-secondary" aria-hidden="true"></i>
                {if $pay_note == 'member'}
                {if $registration_enabled|default:false}
                <span>{lang key='website/checkout/payment-member-only-register'} <button class="btn btn-link p-0 ms-1 align-baseline text-decoration-none fw-semibold" type="button" data-account-switch="login" data-pay-locked-cta>{lang key='website/checkout/locked-login'}</button> <span class="text-body-secondary" aria-hidden="true">&middot;</span> <a class="btn btn-link p-0 align-baseline text-decoration-none fw-semibold" href="{link route='sign-up'}" data-pay-register-link>{lang key='website/checkout/locked-register'}</a></span>
                {else}
                <span>{lang key='website/checkout/payment-member-only'} <button class="btn btn-link p-0 ms-1 align-baseline text-decoration-none fw-semibold" type="button" data-account-switch="login" data-pay-locked-cta>{lang key='website/checkout/locked-login'}</button></span>
                {/if}
                {elseif $pay_note == 'none'}
                <span>{lang key='website/checkout/payment-unavailable'}</span>
                {else}
                <span>{lang key='website/checkout/payment-country-pending'}</span>
                {/if}
            </div>
        </div>
    </div>
</div>
{else}
<div class="card" data-payment-state="free">
    <div class="card-body p-4">
        <div class="checkout-head">
            <span class="icon-disc"><i class="bi bi-cart-check"></i></span>
            <div>
                <h2 class="h6 fw-semibold mb-0">{lang key='website/checkout/review-title'}</h2>
                <p class="fs-8 text-body-secondary mb-0">{lang key='website/checkout/review-sub'}</p>
            </div>
        </div>

        {include file='components/checkout-pay-footer.tpl'}
    </div>
</div>
{/if}
