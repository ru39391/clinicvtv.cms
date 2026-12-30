{set $props = $properties[1].tvs}

<div
    class="card wiggle-icon-holder"
    itemprop="itemListElement"
    itemscope
    itemtype="https://schema.org/ListItem"
>
    <meta itemprop="position" content="{$idx}" />
    <div class="card__media">
        {$_modx->getChunk('@FILE chunks/content/picture.tpl', ['alt' => $pagetitle, 'img' => $props.tv_img])}
    </div>
    <a class="card__title" href="{$id | url}"><span itemprop="name">{$pagetitle}</span></a>
    <div class="card__desc">{$description}</div>
    <div
        class="card__icon wiggle-icon wiggle-icon_holder_card is-infinite"
        itemscope itemtype="https://schema.org/Service"
        itemprop="item"
    >
        <meta itemprop="url" content="{$id | url : ['scheme' => 'full']}">
        <meta itemprop="description" content="{$description}" />
        <meta itemprop="image" content="{'site_url' | config}{$props.tv_img}" />
        {include 'file:chunks/icons/leaf-icon.tpl'}
    </div>
</div>