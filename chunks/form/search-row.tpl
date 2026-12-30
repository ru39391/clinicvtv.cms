{set $btnClassMod = 'search-form__btn' ~ ($isBtnToggler ? ' js-search-toggler' : '')}
{set $btn}
    {if $isBtnToggler}
        <span class="search-form__icon search-form__icon_type_show">{include 'file:chunks/icons/search-icon.tpl'}</span>
        <span class="search-form__icon search-form__icon_type_hide">&times;</span>
    {else}
        {include 'file:chunks/icons/search-icon.tpl'}
    {/if}
{/set}

<button class="{$btnClassMod}"{if $isBtnToggler} data-target="js-search"{/if} type="button">{$btn}</button>
<input class="search-form__field" type="text" placeholder="Поиск" />