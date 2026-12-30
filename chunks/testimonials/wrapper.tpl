{set $isSlide = $isPlainRow != 1}

{set $testimonials_content}
<div class="swiper js-carousel" data-loop="0" data-slides-counter="2">
    <div class="swiper-intro">
        <a class="readmore-link" href="{63 | url}">Все отзывы <span aria-hidden="true">→</span></a>
    </div>
    <div class="testimonials-wrapper swiper-wrapper">{$output}</div>
</div>
{/set}

{if $isSlide}
<div class="section section_bg_alt js-section">
    {$_modx->getChunk('@FILE chunks/blocks/section-bg.tpl', [
        'classMod' => 'section__bg_pos_right'
    ])}
    {$_modx->getChunk('@FILE chunks/blocks/section-container.tpl', [
        'title' => 'Отзывы наших пацентов',
        'titleClassMod' => 'section-title_mb_md'
        'hasIcon' => 1,
        'output' => $testimonials_content
    ])}
</div>
{else}
<div class="testimonials-wrapper testimonials-wrapper_type_grid">{$output}</div>
{/if}