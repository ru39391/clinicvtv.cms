<div class="{$classMod ?: 'container zi-2'}{if $hasIcon} wiggle-icon-holder{/if}">
    {if $hasIcon}<div class="section-intro-icon wiggle-icon">{include 'file:chunks/icons/branch-icon.tpl'}</div>{/if}
    <div class="section-title{if $desc} section-title_mb_none{else} {$titleClassMod}{/if}">{$title}</div>
    {if $desc}<div class="section-desc">{$desc}</div>{/if}
    {$output}
</div>