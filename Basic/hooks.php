<?php
/**
 * WISECP · Web Hosting Billing and Digital Services Platform
 *
 * Copyright (c) WISECP LLC — All rights reserved.
 * Unlicensed copying, distribution or use is prohibited.
 *
 * Terms of service: https://wisecp.com/terms-of-service
 */


Hook::add("filter:template.variables", 1, function ($template, $data) {
    $tpl = str_replace('\\', '/', (string) $template);
    if (str_ends_with($tpl, '/domain.php') || str_ends_with($tpl, '/account/sms.php') || str_ends_with($tpl, '/account/domain-detail.php') || str_ends_with($tpl, '/content/blog-detail.php'))
        $data["plural_js"] = Utility::asset('templates/admin/js/plural.js');

    $pay_theme  = Theme::active();
    $pay_field  = $pay_theme->settings()["fields"]["footer_payment_logos"] ?? [];
    $pay_labels = [];
    foreach ((array) $pay_theme->setting("footer_payment_logos") as $pay_key)
        if (is_string($pay_key) && $pay_key !== '') $pay_labels[] = (string) ($pay_field["options"][$pay_key] ?? $pay_key);
    $data["payment_methods_text"] = implode((string) Language::gc("website/index/footer-payment-methods-separator") ?: ', ', $pay_labels);

    return $data;
});
