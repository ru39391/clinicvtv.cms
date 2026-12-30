{set $props = $properties[1].tvs}
{set $name = $props[$tv] ? ($props[$tv] | handleCategoryData) : $pagetitle}

<button
    class="btn-toggler js-tabs-link {$classMod}{if $idx == 1} is-active{/if}"
    data-action="{$action}{$query ?: ''}"
    data-id="{$id}"
    data-pane="{$action}-tab-{$id}"
    type="button"
>
    {$name}
</button>