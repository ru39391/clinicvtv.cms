{*
    /////////////////////////////////////////////
    ///  Примеры работ (общая выборка), табы  ///
    /////////////////////////////////////////////
*}

{set $examples_content}
    {$output ?: 'pdoResources' | snippet: [
        'parents' => 7,
        'resources' => '-17',
        'limit' => 0,
        'depth' => 0,
        'sortby' => '{"menuindex":"ASC"}',
        'tplWrapper' => '@FILE chunks/tabs/tab-nav-row.tpl',
        'tpl' => '@FILE chunks/tabs/btn-toggler.tpl',
        'classMod' => 'btn-toggler_bg_dark',
        'action' => 'examples',
        'tv' => 'tv_example_category'
    ]}
{/set}

<div class="section section_bg_alt js-section js-example-tabs">
    {include 'file:chunks/blocks/section-bg.tpl'}
    {$_modx->getChunk('@FILE chunks/blocks/section-container.tpl', [
      'title' => 'Примеры работ',
      'desc' => 'Результаты лечения: сравнение «до» и «после» и краткое описание работы. Часть фотографий заменена заглушками.',
      'hasIcon' => 1,
      'output' => $examples_content
    ])}
</div>