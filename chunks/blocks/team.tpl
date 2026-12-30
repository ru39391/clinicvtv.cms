{*
    ////////////////////////////////////////////
    ///  Наша команда (общая выборка), табы  ///
    ////////////////////////////////////////////

    // TODO: настроить кнопку "Все врачи"
    // TODO: настроить вычисление количества врачей для каждой специализации
    // TODO: настроить кэширование запросов
    // TODO: создать таблицы связей
    // TODO: настроить lazy load
*}

{set $team_content}
    {$output ?: 'pdoResources' | snippet: [
        'parents' => 7,
        'resources' => '-17',
        'limit' => 0,
        'depth' => 0,
        'sortby' => '{"menuindex":"ASC"}',
        'tplWrapper' => '@FILE chunks/tabs/tab-nav-row.tpl',
        'tpl' => '@FILE chunks/tabs/btn-toggler.tpl',
        'classMod' => 'btn-toggler_bg_dark',
        'action' => 'team',
        'tv' => 'tv_team_category'
    ]}
{/set}

<div class="section section_bg_alt js-section js-team-tabs">
    {include 'file:chunks/blocks/section-bg.tpl'}
    {$_modx->getChunk('@FILE chunks/blocks/section-container.tpl', [
      'title' => 'Наша команда',
      'hasIcon' => 1,
      'output' => $team_content
    ])}
</div>