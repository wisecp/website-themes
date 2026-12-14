{$prack = $block.rack|default:$plan_rack}
{if $prack.tabs|default:false}
{$rid = $prack.uid|default:'plans'}
<section class="plans-rack chrome-dark py-5{if $prack.background.image || $prack.background.video} has-band-bg{/if}" data-billing="{$prack.default_cycle}" data-price-mode="{$price_mode}" data-save-text="{lang key='website/products/category-save'}" data-reveal>
    {include file='components/band-bg.tpl' bg=$prack.background}
    <div class="container">
        <div class="section-head">
            <span class="eyebrow">{lang key='home_plans_eyebrow'}</span>
            <h2 class="tracking-tight">{if $prack.title}{$prack.title}{else}{lang key='home_plans_title'}{/if}</h2>
            <p class="section-lead">{if $prack.description}{$prack.description}{else}{lang key='home_plans_lead'}{/if}</p>
        </div>
        <div class="rack-shell">
            <div class="rack-bar">
                <ul class="nav nav-pills gap-1 mb-0" role="tablist">
                    {foreach $prack.tabs as $tab}
                    <li class="nav-item" role="presentation"><button class="nav-link{if $tab@first} active{/if}" id="home-tab-{$rid}-{$tab.id}" data-bs-toggle="tab" data-bs-target="#home-pane-{$rid}-{$tab.id}" type="button" role="tab" aria-controls="home-pane-{$rid}-{$tab.id}" aria-selected="{if $tab@first}true{else}false{/if}" data-cat-link="{$tab.link}">{if $tab.icon_image|default:''}<img src="{$tab.icon_image}" alt="" class="me-1" style="height:1em;vertical-align:-0.125em">{else}<i class="{$tab.icon} me-1"></i>{/if}{$tab.title}</button></li>
                    {/foreach}
                </ul>
                {if count($prack.cycles) > 1}
                <div class="billing-toggle" data-billing-toggle role="group" aria-label="{lang key='home_billing_aria'}">
                    {foreach $prack.cycles as $cycle}
                    <button class="billing-option{if $cycle.key == $prack.default_cycle} active{/if}" type="button" data-action="set-billing" data-cycle="{$cycle.key}">{$cycle.label}</button>
                    {/foreach}
                </div>
                {/if}
            </div>
            <div class="tab-content">
                {foreach $prack.tabs as $tab}
                <div class="tab-pane fade{if $tab@first} show active{/if}" id="home-pane-{$rid}-{$tab.id}" role="tabpanel" aria-labelledby="home-tab-{$rid}-{$tab.id}" tabindex="0">
                    {if $tab.layout == 'rows'}
                    {include file='components/plan-rows.tpl' plans=$tab.plans billing_cycles=$prack.cycles uid=$rid|cat:'-'}
                    {else}
                    {include file='components/plan-grid.tpl' plans=$tab.plans billing_cycles=$prack.cycles uid=$rid|cat:'-'}
                    {/if}
                </div>
                {/foreach}
            </div>
        </div>
        <div class="text-center mt-4">
            <a class="link-arrow fs-7" data-role="rack-view-all" href="{$prack.tabs[0].link|default:''}">{lang key='home_plans_view_all'}<i class="bi bi-arrow-right"></i></a>
        </div>
    </div>
</section>
{/if}
