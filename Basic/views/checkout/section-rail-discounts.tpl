{if $checkout_summary.discounts.any}
{if $checkout_summary.discounts.promotions.rows}
<div class="order-summary-line">
    <span class="summary-label text-success-emphasis"><i class="bi bi-tags me-1"></i>{lang key='website/cart/summary-promotions'}</span>
    <span class="summary-value num-tabular text-success-emphasis">-{$checkout_summary.discounts.promotions.total_fmt}</span>
</div>
{/if}
{if $checkout_summary.discounts.reseller.rows}
<div class="order-summary-line">
    <span class="summary-label text-success-emphasis"><i class="bi bi-shop-window me-1"></i>{lang key='website/cart/summary-reseller'}</span>
    <span class="summary-value num-tabular text-success-emphasis">-{$checkout_summary.discounts.reseller.total_fmt}</span>
</div>
{/if}
{if $checkout_summary.discounts.group.rows}
<div class="order-summary-line">
    <span class="summary-label text-success-emphasis"><i class="bi bi-people me-1"></i>{lang key='website/cart/summary-group'}</span>
    <span class="summary-value num-tabular text-success-emphasis">-{$checkout_summary.discounts.group.total_fmt}</span>
</div>
{/if}
{foreach $checkout_summary.discounts.coupons as $c}
<div class="order-summary-line">
    <span class="summary-label text-success-emphasis"><i class="bi bi-tag me-1"></i>{$c.code}{if $c.rate_fmt} <span class="opacity-75">{$c.rate_fmt}</span>{/if}</span>
    <span class="summary-value num-tabular text-success-emphasis">-{$c.amount_fmt}</span>
</div>
{/foreach}
{/if}
