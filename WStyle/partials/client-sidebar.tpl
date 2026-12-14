{$subnav = $subnav_active|default:''}
{function name=wstyle_client_icon icon=[] fallback=''}{if ($icon.type|default:'') == 'image'}<img src="{$icon.value}" alt="" style="width:1em;height:1em;object-fit:contain">{elseif ($icon.value|default:'') != ''}<i class="{$icon.value}"></i>{else}<i class="{$fallback}"></i>{/if}{/function}
{function name=wstyle_client_sep}<li aria-hidden="true"><div class="client-sidebar-sep"></div></li>{/function}
{function name=wstyle_client_link key='' title='' icon=[] link='' target=false fallback='bi bi-link-45deg'}<li><a class="client-sidebar-link{if $key != '' && $subnav == $key} active{/if}"{if $key != '' && $subnav == $key} aria-current="page"{/if} href="{$link}"{if $target} target="_blank" rel="noopener"{/if}><span class="client-sidebar-ico">{call name=wstyle_client_icon icon=$icon fallback=$fallback}</span><span class="client-sidebar-label">{$title}</span></a></li>{/function}
{function name=wstyle_client_entry key='' title='' icon=[]}{$r = ''}{$fi = ''}{$bk = ''}{$role = ''}{$ba = ''}
{if $key == 'dashboard'}{$r = 'my-account'}{$fi = 'bi bi-grid-1x2-fill'}{capture assign=n}{lang key='website/index/subnav-dashboard'}{/capture}
{elseif $key == 'services' && $show_services}{$r = 'services'}{$fi = 'bi bi-hdd-stack'}{$bk = 'services'}{$role = 'service-count'}{capture assign=n}{lang key='website/index/subnav-services'}{/capture}{if ($client_badges.services|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-services' count=$client_badges.services attr=1}{/capture}{/if}
{elseif $key == 'domains' && !empty($show_domains)}{$r = 'domains'}{$fi = 'bi bi-globe2'}{$bk = 'domains'}{$role = 'domain-count'}{capture assign=n}{lang key='website/index/subnav-domains'}{/capture}{if ($client_badges.domains|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-domains' count=$client_badges.domains attr=1}{/capture}{/if}
{elseif $key == 'sms' && !empty($show_sms)}{$r = 'sms'}{$fi = 'bi bi-chat-dots'}{capture assign=n}{lang key='website/index/subnav-sms'}{/capture}
{elseif $key == 'billing' && $show_invoices}{$r = 'invoices'}{$fi = 'bi bi-receipt'}{$bk = 'invoices'}{$role = 'invoice-count'}{capture assign=n}{lang key='website/index/subnav-billing'}{/capture}{if ($client_badges.invoices|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-invoices' count=$client_badges.invoices attr=1}{/capture}{/if}
{elseif $key == 'support' && !empty($show_support)}{$r = 'tickets'}{$fi = 'bi bi-life-preserver'}{$bk = 'support'}{$role = 'ticket-count'}{capture assign=n}{lang key='website/index/subnav-support'}{/capture}{if ($client_badges.support|default:0) > 0}{capture assign=ba}{lang key='website/index/subnav-badge-support' count=$client_badges.support attr=1}{/capture}{/if}
{/if}
{if $r != ''}<li><a class="client-sidebar-link{if $subnav == $key} active{/if}"{if $subnav == $key} aria-current="page"{/if} href="{link route=$r}"><span class="client-sidebar-ico">{call name=wstyle_client_icon icon=$icon fallback=$fi}</span><span class="client-sidebar-label">{if $title != ''}{$title}{else}{$n nofilter}{/if}</span>{if $ba != ''}<span class="client-sidebar-badge" data-role="{$role}" aria-label="{$ba nofilter}">{$client_badges_text.$bk}</span>{/if}</a></li>{/if}{/function}
{function name=wstyle_client_group item=[]}<li class="client-sidebar-grouplabel">{$item.title}</li>{foreach $item.children|default:[] as $c}{call name=wstyle_client_link title=$c.title icon=$c.icon link=$c.link target=$c.target}{/foreach}{/function}
{function name=wstyle_client_item item=[] prev=''}{if $item.type == 'group'}{if $prev != ''}{call name=wstyle_client_sep}{/if}{call name=wstyle_client_group item=$item}{else}{if $prev == 'group'}{call name=wstyle_client_sep}{/if}{if $item.type == 'system'}{call name=wstyle_client_entry key=$item.key title=$item.title icon=$item.icon}{else}{call name=wstyle_client_link key=$item.key title=$item.title icon=$item.icon link=$item.link target=$item.target}{/if}{/if}{/function}
<nav class="client-sidebar chrome-dark" id="client-menu" aria-label="{lang key='website/index/subnav-aria'}">
    <div class="client-sidebar-head">
        <a class="site-brand client-sidebar-brand{if $brand_no_logo} brand-no-logo{/if}" href="{link route='my-account'}" aria-label="{lang key='website/index/account-dashboard'}">
            {if $favicon_link}<img src="{$favicon_link}" alt="{lang key='website/index/logo-alt'}" class="client-sidebar-mark">
            {else}<span class="client-sidebar-mark client-sidebar-mark-text" aria-hidden="true">{$brand_initial}</span>{/if}
            {if $client_logo_dark_link}<img src="{$client_logo_dark_link}" alt="{lang key='website/index/logo-alt'}" class="site-logo client-sidebar-logo">
            {else}<span class="site-brand-text client-sidebar-logo">{$brand_wordmark}</span>{/if}
        </a>
        <button class="client-sidebar-toggle" type="button" data-action="sidebar-toggle" aria-expanded="false" aria-label="{lang key='client_menu_expand'}" data-txt-expand="{lang key='client_menu_expand'}" data-txt-collapse="{lang key='client_menu_collapse'}"><i class="bi bi-chevron-double-right"></i></button>
        <button type="button" class="btn-close btn-close-white d-lg-none ms-auto" data-action="client-drawer-close" aria-label="{lang key='client_menu_close'}"></button>
    </div>

    <div class="client-sidebar-scroll">
        <ul class="client-sidebar-nav">
            {if $client_menu.custom|default:false}
            {$cprev = ''}
            {foreach $client_menu.items|default:[] as $mi}{call name=wstyle_client_item item=$mi prev=$cprev}{$cprev = $mi.type}{/foreach}
            {else}
            {foreach ['dashboard', 'services', 'domains', 'sms', 'billing', 'support'] as $sk}{call name=wstyle_client_entry key=$sk}{/foreach}
            {foreach $client_addon_links|default:[] as $al}{call name=wstyle_client_link key="addon-`$al.key`" title=$al.name icon=$al.icon link=$al.link fallback='bi bi-puzzle'}{/foreach}
            {$cprev = 'link'}
            {foreach $client_menu.items|default:[] as $mi}{call name=wstyle_client_item item=$mi prev=$cprev}{$cprev = $mi.type}{/foreach}
            {/if}
            {capture assign=client_menu_hook}{hook name='ui:client.subnav.items'}{/capture}
            {if $client_menu_hook != ''}{if $cprev == 'group'}{call name=wstyle_client_sep}{/if}{$client_menu_hook nofilter}{/if}
        </ul>
    </div>

    <div class="client-sidebar-foot">
        {capture assign=locale_aria}{lang key='client_locale_aria'}{/capture}
        {include file='components/locale-switcher.tpl' idsuffix='-s' wrapclass='dropup client-sidebar-locale' toggleclass='client-sidebar-link' menuclass='dropdown-menu locale-menu' icon='bi-translate' icoclass='client-sidebar-ico' labelclass='client-sidebar-label' arialabel=$locale_aria}
        <button class="client-sidebar-link" type="button" data-action="theme-toggle" aria-label="{lang key='website/account/display-mode'}">
            <span class="client-sidebar-ico"><i class="bi bi-moon-stars"></i></span>
            <span class="client-sidebar-label">{lang key='website/account/display-mode'}</span>
        </button>
        {if !$only_client_panel}<a class="client-sidebar-link" href="{link route='home'}"><span class="client-sidebar-ico"><i class="bi bi-box-arrow-up-right"></i></span><span class="client-sidebar-label">{lang key='client_back_to_site'}</span></a>{/if}
    </div>
</nav>
