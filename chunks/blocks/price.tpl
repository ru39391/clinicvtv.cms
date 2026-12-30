{*
    ///////////////////////////////////////////
    ///  Прейскурант (общая выборка), табы  ///
    ///////////////////////////////////////////
*}

{set $price_content}
    {$output ?: 'pdoResources' | snippet: [
        'parents' => 7,
        'limit' => 0,
        'depth' => 0,
        'sortby' => '{"menuindex":"ASC"}',
        'tplWrapper' => '@FILE chunks/tabs/tab-nav-row.tpl',
        'tpl' => '@FILE chunks/tabs/btn-toggler.tpl',
        'action' => 'pricelist',
        'tv' => 'tv_price_category'
    ]}
    <div class="disclaimer">Цены примерные и не являются офертой. Уточняйте по телефону.</div>
{/set}


{if $isUnwrapped}
    {$price_content}
{else}
    {$_modx->getChunk('@FILE chunks/blocks/section-container.tpl', [
        'title' => 'Стоимость',
        'desc' => 'Ориентировочные цены. Точную стоимость врач назовёт после осмотра.',
        'classMod' => 'section container js-section js-price-tabs',
        'hasIcon' => 1,
        'output' => $price_content
    ])}
{/if}