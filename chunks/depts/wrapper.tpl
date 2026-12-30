{set $depts_content}
    <div class="cards-wrapper" itemscope itemtype="https://schema.org/ItemList">
        <meta itemprop="name" content="Услуги {$_modx->config.site_name}" />
        <meta itemprop="itemListOrder" content="https://schema.org/ItemListOrderAscending" />
        {$output}
    </div>
{/set}

{$_modx->getChunk('@FILE chunks/blocks/section-container.tpl', [
    'title' => 'Услуги',
    'classMod' => 'section container js-section',
    'hasIcon' => 1,
    'output' => $depts_content
])}