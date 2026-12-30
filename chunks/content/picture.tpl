{set $pic = 'pthumb' | snippet: ['input' => $img, 'options' => $options]}
{set $webpOptions = $options ~ '&f=webp'}

<picture>
    <source type="image/webp" srcset="{'pthumb' | snippet: ['input' => $img, 'options' => $webpOptions]}" />
    <source type="image/jpeg" srcset="{$pic}" />
    <img class="{$class}" src="{$pic}" alt="{$alt}" />
</picture>