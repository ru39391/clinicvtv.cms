{set $intro = $desc | truncate : 130}
{set $isIntroVisible = $desc | length > $intro | length}
{set $isSlide = $isPlainRow != 1}

{set $row}
  <div class="testimonials-item" itemscope itemtype="https://schema.org/Review">
    <span class="testimonials-item__meta" itemprop="reviewRating" itemscope itemtype="https://schema.org/Rating">
      <meta itemprop="ratingValue" content="{$rating}" />
      <meta itemprop="bestRating" content="5" />
    </span>
    <span class="testimonials-item__meta" itemprop="itemReviewed" itemscope itemtype="https://schema.org/Dentist">
      <meta itemprop="name" content="{'site_name' | config}" />
    </span>

    <div class="testimonials-item__header" itemprop="author" itemscope itemtype="https://schema.org/Person">
      <span class="testimonials-item__quote-icon" aria-hidden="true">“</span>
      <span class="testimonials-item__leaf-icon" aria-hidden="true">{include 'file:chunks/icons/leaf-icon.tpl'}</span>
      <meta itemprop="name" content="{$name}" />
    </div>
    <div class="testimonials-item__text" itemprop="reviewBody">{$desc}</div>
    <div class="testimonials-item__caption">{$name}</div>
  </div>
{/set}

{if $isSlide}<div class="testimonials-slide swiper-slide h-auto js-item">{$row}</div>{else}{$row}{/if}
