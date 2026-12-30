<div class="section section_type_row container">
  <div class="section__aside">
    {$_modx->getChunk('@FILE chunks/content/picture.tpl', [
      'alt' => $title,
      'img' => $img,
      'class' => 'section__img img-fluid',
      'options' => 'q=100&h=440',
    ])}
  </div>
  <div class="section__wrapper section__wrapper_type_col">
    <div class="content content_type_divider">{$content}</div>
    <button
      class="btn btn-primary btn-md js-nav-link"
      type="button"
      data-href="#form"
    >
      Записаться на приём
    </button>
  </div>
</div>

[[-
{set $pic = 'pthumb' | snippet: ['input' => $img, 'options' => 'q=100&h=440']}

{set $startClassMod = $first ? ' section_type_start' : ''}
{set $endClassMod = $last ? ' section_type_end' : ''}
{set $innerClassMod = $inner ? ' section_type_inner' : ''}
{set $offsetClassMod = $single ? $startClassMod ~ ' section_type_rounded' : $startClassMod ~ $endClassMod}
{set $bgClassMod = $offsetClassMod ~ $innerClassMod ~ ($isBgWhite ? ' section_bg_white' : '')}

{set $rowClassMod = 'section section_type_row' ~ $bgClassMod}
{set $sectionClass = $isRowReversed ? $rowClassMod ~ ' section_dir_reverse' : $rowClassMod}

{set $sectionTitleCenteredMod = $isTitleCentered ? ' section_title_centered' : ''}

{set $contentRow}
  {if $title}<div class="section-title">{$title}</div>{/if}
  {if $content}
  <div class="{if $img}content{else}content{$isContentColumned ? ' content_type_columned' : ''}{/if}{if $isBtnVisible} content_offset_mb{/if}">{$content}</div>
  {/if}
  {if $isBtnVisible}
  <button
    class="btn btn-primary btn-md js-modal-btn"
    type="button"
    data-target="form"
    data-title="Пользовательский контент"
  >
    Записаться на сайте
  </button>
  {/if}
{/set}

{set $sectionRow}
  {if $img}
  <div class="{$sectionClass}{$sectionTitleCenteredMod}">
    <div class="section__wrapper">{$contentRow}</div>
    <div class="section__aside">
      <picture>
        <source type="image/webp" srcset="{'pthumb' | snippet: ['input' => $img, 'options' => 'q=100&h=440&f=webp']}" />
        <source type="image/jpeg" srcset="{$pic}" />
        <img class="section__img" src="{$pic}" alt="{$title}" />
      </picture>
    </div>
  </div>
  {else}
  <div class="section{$bgClassMod}">{$contentRow}</div>
  {/if}
{/set}

{set $blockquoteRow}
  <div class="section section_type_blockquote{$bgClassMod}">
    {$_modx->getChunk('@FILE chunks/content/blockquote-row.tpl', ['content' => $content])}
  </div>
{/set}

{if $isFormVisible}
  {$_modx->getChunk('@FILE chunks/blocks/callback-divider.tpl', ['classMod' => $bgClassMod])}
{else}
  {$isBlockquoteVisible ? $blockquoteRow : $sectionRow}
{/if}
]]