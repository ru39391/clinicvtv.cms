{set $currIcon = $icon ? 'file:chunks/icons/' ~ $icon ~ '-icon.tpl' : ''}
{set $classValue = $hasClassMod ? 'contacts__item_color_secondary text-nowrap' : $classMod}
{set $row}
    {include $currIcon}
    {$value}
{/set}

{if $isRow}
<div class="contacts__item {$classValue}">{$row}</div>
{else}
<a class="contacts__item {$classValue}" href="tel:{$value | formatPhoneValue}">{$row}</a>
{/if}