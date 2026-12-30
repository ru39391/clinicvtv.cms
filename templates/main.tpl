{extends 'file:templates/base.tpl'}

{block 'main'}
    {include 'file:chunks/blocks/promo.tpl'}

    {$_modx->getChunk('@FILE chunks/blocks/content.tpl', [
        'classMod' => 'container section_py_md content_type_grid',
    ])}

    {include 'file:chunks/blocks/depts.tpl'}

    {include 'file:chunks/blocks/team.tpl'}

    {include 'file:chunks/blocks/price.tpl'}

    {'pdoResources' | snippet: [
        'class' => 'testimonialItem',
        'loadModels' => 'testimonial',
        'limit' => 10,
        'sortby' => '{"createdAt":"DESC"}',
        'where' => [
            'rating:>' => 3,
            'is_hidden' => 0
        ],
        'tplWrapper' => '@FILE chunks/testimonials/wrapper.tpl',
        'tpl' => '@FILE chunks/testimonials/item.tpl',
    ]}

    {include 'file:chunks/blocks/content-section.tpl'}

    {include 'file:chunks/blocks/examples.tpl'}

    {include 'file:chunks/blocks/gallery.tpl'}
{/block}