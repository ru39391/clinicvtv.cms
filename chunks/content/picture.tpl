{set $pic = $options ? ('pthumb' | snippet: ['input' => $img, 'options' => $options]) : $img}
{set $webpOptions = ($options ?: 'q=100') ~ '&f=webp'}

<picture>
    <source type="image/webp" srcset="{'pthumb' | snippet: ['input' => $img, 'options' => $webpOptions]}" />
    <source type="image/jpeg" srcset="{$pic}" />
    <img{if $class} class="{$class}"{/if} src="{$pic}" alt="{$alt}" />
</picture>