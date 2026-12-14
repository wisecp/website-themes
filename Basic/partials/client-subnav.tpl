{$subnav = $subnav_active|default:''}
{function name=basic_client_icon icon=[] fallback=''}{if ($icon.type|default:'') == 'image'}<img src="{$icon.value}" alt="" style="width:1em;height:1em;object-fit:contain">{elseif ($icon.value|default:'') != ''}<i class="{$icon.value}"></i>{else}<i class="{$fallback}"></i>{/if}{/function}
{function name=basic_client_link key='' title='' icon=[] link='' target=false fallback='bi bi-link-45deg'}<li><a class="client-subnav-link{if $key != '' && $subnav == $key} active{/if}"{if $key != '' && $subnav == $key} aria-current="page"{/if} href="{$link}"{if $target} target="_blank" rel="noopener"{/if}>{call name=basic_client_icon icon=$icon fallback=$fallback}{$title}</a></li>{/function}
{function name=basic_client_entry key='' title='' icon=[]}{$r = ''}{$fi = ''}{$bk = ''}{$ba = ''}
{if $key == 'dashboard'}{$r = 'my-account'}{$fi = 'bi bi-grid-1x2-fill'}{capture assign=n}{lang key='website/index/subnav-dashboard'}{/capture}
{elseif $key == 'services' && $show_services}{$r = 'services'}{$fi = 'bi bi-hdd-stack'}{$bk = 'services'}{capture assign=n}{lang key='website/index/subnav-services'}{/capture}{if ($client_badges.services|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-services' count=$client_badges.services attr=1}{/capture}{/if}
{elseif $key == 'domains' && !empty($show_domains)}{$r = 'domains'}{$fi = 'bi bi-globe2'}{$bk = 'domains'}{capture assign=n}{lang key='website/index/subnav-domains'}{/capture}{if ($client_badges.domains|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-domains' count=$client_badges.domains attr=1}{/capture}{/if}
{elseif $key == 'sms' && !empty($show_sms)}{$r = 'sms'}{$fi = 'bi bi-chat-dots'}{capture assign=n}{lang key='website/index/subnav-sms'}{/capture}
{elseif $key == 'billing' && $show_invoices}{$r = 'invoices'}{$fi = 'bi bi-receipt'}{$bk = 'invoices'}{capture assign=n}{lang key='website/index/subnav-billing'}{/capture}{if ($client_badges.invoices|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-invoices' count=$client_badges.invoices attr=1}{/capture}{/if}
{elseif $key == 'support' && !empty($show_support)}{$r = 'tickets'}{$fi = 'bi bi-life-preserver'}{$bk = 'support'}{capture assign=n}{lang key='website/index/subnav-support'}{/capture}{if ($client_badges.support|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-support' count=$client_badges.support attr=1}{/capture}{/if}
{/if}
{if $r != ''}<li><a class="client-subnav-link{if $subnav == $key} active{/if}"{if $subnav == $key} aria-current="page"{/if} href="{link route=$r}">{call name=basic_client_icon icon=$icon fallback=$fi}{if $title != ''}{$title}{else}{$n nofilter}{/if}{if $ba != ''}<span class="client-subnav-badge" aria-label="{$ba nofilter}">{$client_badges_text.$bk}</span>{/if}</a></li>{/if}{/function}
{function name=basic_client_group item=[]}<li class="dropdown" data-subnav-group="{$item.title}"><button type="button" class="client-subnav-link" data-bs-toggle="dropdown" aria-expanded="false">{call name=basic_client_icon icon=$item.icon fallback='bi bi-folder2'}{$item.title}<i class="bi bi-chevron-down ms-1 small" aria-hidden="true"></i></button><ul class="dropdown-menu nav-dropdown">{foreach $item.children|default:[] as $c}<li><a class="dropdown-item" href="{$c.link}"{if $c.target} target="_blank" rel="noopener"{/if}>{call name=basic_client_icon icon=$c.icon fallback='bi bi-link-45deg'}{$c.title}</a></li>{/foreach}</ul></li>{/function}
{function name=basic_client_item item=[]}{if $item.type == 'group'}{call name=basic_client_group item=$item}{elseif $item.type == 'system'}{call name=basic_client_entry key=$item.key title=$item.title icon=$item.icon}{else}{call name=basic_client_link key=$item.key title=$item.title icon=$item.icon link=$item.link target=$item.target}{/if}{/function}
<nav class="client-subnav" aria-label="{lang key='website/index/subnav-aria'}">
    <div class="container client-subnav-inner">
        <ul class="client-subnav-nav">
            {if $client_menu.custom|default:false}
            {foreach $client_menu.items|default:[] as $mi}{call name=basic_client_item item=$mi}{/foreach}
            {else}
            {foreach ['dashboard', 'services', 'domains', 'sms', 'billing', 'support'] as $sk}{call name=basic_client_entry key=$sk}{/foreach}
            {foreach $client_addon_links|default:[] as $al}{call name=basic_client_link key="addon-`$al.key`" title=$al.name icon=$al.icon link=$al.link fallback='bi bi-puzzle'}{/foreach}
            {foreach $client_menu.items|default:[] as $mi}{call name=basic_client_item item=$mi}{/foreach}
            {/if}
            {hook name='ui:client.subnav.items'}
            <li class="dropdown client-subnav-more d-none" data-role="subnav-more">
                <button type="button" class="client-subnav-link" data-bs-toggle="dropdown" aria-expanded="false" aria-label="{lang key='website/index/subnav-more'}"><i class="bi bi-three-dots"></i></button>
                <ul class="dropdown-menu dropdown-menu-end nav-dropdown" data-role="subnav-more-menu"></ul>
            </li>
        </ul>

        {if !empty($switch_accounts) && $switch_accounts|@count > 1}
        {$active_acc = $switch_accounts[0]}
        {foreach $switch_accounts as $a}{if $a.is_active}{$active_acc = $a}{/if}{/foreach}
        <div class="dropdown account-switcher" data-switch-url="{link route='my-account'}">
            <button class="account-switcher-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false" aria-label="{lang key='website/index/switcher-aria'}">
                <span class="account-switcher-ava">{$active_acc.initials}</span>
                <span class="account-switcher-text">
                    <span class="account-switcher-name">{$active_acc.name}</span>
                    <span class="account-switcher-role">{if $active_acc.is_self}{lang key='website/index/account-owner'}{else}{lang key='website/index/account-member'}{/if}</span>
                </span>
                {if !empty($active_acc.reseller)}<span class="badge bg-primary-subtle text-primary-emphasis account-switcher-reseller bs-tooltip" data-bs-title="{lang key='website/index/switcher-reseller'}" aria-label="{lang key='website/index/switcher-reseller'}"><i class="bi bi-shop"></i></span>{/if}
                <i class="bi bi-chevron-expand account-switcher-caret" aria-hidden="true"></i>
            </button>
            <div class="dropdown-menu dropdown-menu-end nav-dropdown account-switcher-menu">
                <div class="account-switcher-label">{lang key='website/index/switcher-title'}</div>
                {foreach $switch_accounts as $a}
                <button type="button" class="dropdown-item account-switcher-item{if $a.is_active} is-active{/if}" data-action="switch-account" data-account-id="{$a.owner_id}"{if $a.is_active} aria-current="page"{/if}>
                    <span class="account-switcher-ava">{$a.initials}</span>
                    <span class="account-switcher-item-text">
                        <span class="account-switcher-name">{$a.name}</span>
                        <span class="account-switcher-sub">{if $a.is_self}{lang key='website/index/switcher-owner-self'}{else}{lang key='website/index/account-member'}{/if}</span>
                    </span>
                    {if !empty($a.reseller)}<span class="badge bg-primary-subtle text-primary-emphasis account-switcher-tag"><i class="bi bi-shop me-1"></i>{lang key='website/index/switcher-reseller'}</span>{/if}
                    <i class="bi bi-check2 account-switcher-check" aria-hidden="true"></i>
                </button>
                {/foreach}
                <hr class="dropdown-divider">
                <a class="dropdown-item" href="{link route='sub-accounts'}"><i class="bi bi-person-badge"></i>{lang key='website/index/switcher-manage'}</a>
            </div>
            {csrf form='account-switch'}
        </div>
        {/if}
    </div>
</nav>
