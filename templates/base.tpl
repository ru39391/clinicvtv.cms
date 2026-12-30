{set $static = 'setAssets' | snippet}
{set $is_main_page = $_modx->resource.id === 1}

<!DOCTYPE html>
<html lang="ru" itemscope itemtype="http://schema.org/WebPage">
<head>
    <meta charset="utf-8" />
    <meta itemprop="inLanguage" content="ru" />
    <meta itemprop="url" content="{$_modx->resource.id | url : ['scheme' => 'full']}" />
    <meta itemprop="datePublished" content="{$_modx->resource.createdon | date : 'Y-m-d\TH:i:sP'}" />
    <meta itemprop="dateModified" content="{$_modx->resource.updatedon | date : 'Y-m-d\TH:i:sP'}" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <base href="{'site_url' | option}" />

    {block 'meta'}
    <title>{$_modx->resource.tv_seotitle ?: $_modx->resource.pagetitle ~' - '~ $_modx->config.site_name}</title>
    <meta name="keywords" content="{$_modx->resource.tv_kws}" itemprop="keywords" />
    <meta name="description" content="{$_modx->resource.tv_desc}" itemprop="description" />
    {/block}

    {if $_modx->resource.id != 1}<link itemprop="isPartOf" href="{'site_url' | option}#website">{/if}
    <link href="{'default_tpl_assets' | config}icons/favicon.ico" rel="shortcut icon" type="image/x-icon" />
    {$static.css}
</head>
<body{if $_modx->resource.id == 1} id="website"{/if}>
    <div class="wrapper">
        <header class="header" itemprop="hasPart" itemscope itemtype="https://schema.org/WPHeader">
            <div class="header__row container">
                {$_modx->getChunk('@FILE chunks/blocks/logo.tpl', [
                    'wrapperClass' => 'header__logo',
                    'isMainPage' => $is_main_page,
                    'classMod' => ''
                ])}
                <nav class="nav-wrapper js-nav">
                    {'pdoMenu' | snippet: [
                        'parents' => 0,
                        'resources' => '-54',
                        'level' => 1,
                        'limit' => 0,
                        'outerClass' => 'nav',
                        'rowClass' => 'nav__item',
                        'hereClass' => 'is-active',
                        'tplOuter' => '@FILE chunks/nav/wrapper.tpl',
                        'tpl' => '@FILE chunks/nav/nav-item.tpl',
                        'tplInner' => '@FILE chunks/nav/dropdown-wrapper.tpl',
                        'tplInnerRow' => '@FILE chunks/nav/dropdown-item.tpl',
                        'isMainNav' => 1
                    ]}
                    <form class="search-form search-form_type_wrapper js-search">
                        {$_modx->getChunk('@FILE chunks/form/search-row.tpl', ['isBtnToggler' => 1])}
                    </form>
                </nav>
                <div class="header__contacts">
                    <div class="contacts contacts_mb_none">
                        {$_modx->getChunk('@FILE chunks/content/contacts-row.tpl', [
                            'value' => $_modx->config.default_contacts_phone,
                            'hasClassMod' => 1
                        ])}
                    </div>
                </div>
                <div class="header__social">
                    <div class="social social_dir_reverse social_hidden">
                        {set $social}
                        <button
                            class="btn btn-primary btn-sm js-nav-link"
                            type="button"
                            data-href="#form"
                            data-title="Записаться, блок соц. сетей"
                        >
                            Записаться
                        </button>
                        <a
                            class="social__item"
                            href="{'default_social_max' | config}"
                            target="_blank"
                            rel="nofollow"
                        >
                            {include 'file:chunks/icons/max-icon.tpl'}
                        </a>
                        {/set}
                        {$social}
                    </div>
                    <button class="nav-toggler js-nav-toggler" data-target="js-nav" type="button" aria-expanded="true" aria-controls="nav-wrapper" aria-label="Открыть меню">
                        <span class="nav-toggler__show-icon">{include 'file:chunks/icons/nav-icon.tpl'}</span>
                        <span class="nav-toggler__hide-icon">{include 'file:chunks/icons/close-icon.tpl'}</span>
                    </button>
                </div>
            </div>
        </header>

        {'pdoCrumbs' | snippet: [
            'showHome' => 1,
            'showAtHome' => 0,
            'tplWrapper' => '@FILE chunks/bc/wrapper.tpl'
            'tplCurrent' => '@FILE chunks/bc/current.tpl'
            'tplHome' => '@FILE chunks/bc/home.tpl'
            'tpl' => '@FILE chunks/bc/item.tpl'
        ]}

        {block 'main'}
            {$_modx->getChunk('@FILE chunks/blocks/content.tpl', [
                'classMod' => 'section_offset_md',
            ])}
        {/block}

        {include 'file:chunks/blocks/form.tpl'}
    </div>

    <footer class="footer js-section">
        <div class="footer__bg tree tree_type_animated js-section-bg">{include 'file:chunks/blocks/tree-bg.tpl'}</div>
        <div class="footer_wrapper container zi-2" itemprop="hasPart" itemscope itemtype="http://schema.org/WPFooter">
            <meta itemprop="isFamilyFriendly" content="true">
            <meta itemprop="inLanguage" content="ru">

            {$_modx->getChunk('@FILE chunks/blocks/logo.tpl', [
                'wrapperClass' => 'footer__logo',
                'isMainPage' => $is_main_page,
                'classMod' => 'logo_bg_white'
            ])}

            {'pdoMenu' | snippet: [
                'parents' => 0,
                'level' => 1,
                'limit' => 0,
                'outerClass' => 'footer__nav',
                'rowClass' => 'footer__nav-item',
                'tplOuter' => '@FILE chunks/nav/wrapper.tpl',
                'tpl' => '@FILE chunks/nav/item.tpl'
            ]}

            <div class="footer__nav footer__nav_type_search">               
                {'pdoMenu' | snippet: [
                    'parents' => 0,
                    'resources' => '55,56,54,57',
                    'level' => 1,
                    'showHidden' => 1,
                    'rowClass' => 'footer__nav-item',
                    'tplOuter' => '@INLINE {$wrapper}',
                    'tpl' => '@FILE chunks/nav/item.tpl'
                ]}
                <form class="search-form">{$_modx->getChunk('@FILE chunks/form/search-row.tpl')}</form> 
            </div>

            <div class="footer__contacts">
                <div id="clinic" class="contacts contacts_offset_none" itemscope itemtype="http://schema.org/Dentist">
                    <meta itemprop="medicalSpecialty" content="Dentistry" />
                    <meta itemprop="name" content="{'site_name' | config}" />
                    <meta itemprop="image" content="{'default_contacts_logo' | config}" />
	                <meta itemprop="priceRange" content="Информация о ценах по телефону {'default_contacts_phone' | config}" />
                    <meta itemprop="paymentAccepted" content="Наличные, Банковские карты" />
                    <meta itemprop="openingHours" content="{$_modx->config.default_contacts_hours | replace : ' |' : ', '}" />

                    {set $phoneRow = '<span itemprop="telephone">' ~ $_modx->config.default_contacts_phone ~ '</span>'}
                    {set $addressRow}
                    <span itemprop="address" itemscope itemtype="http://schema.org/PostalAddress">
                        <meta itemprop="postalCode" content="{'default_contacts_zip' | config}" />
                        <meta itemprop="addressCountry" content="RU" />
                        <meta itemprop="addressRegion" content="{'default_contacts_loc' | config}" />
                        <meta itemprop="addressLocality" content="{'default_contacts_loc' | config}" />
                        <span itemprop="streetAddress">{'default_contacts_address' | config}</span>
                    </span>
                    {/set}
                    {set $mobilePhoneRow}
                    <span itemprop="contactPoint" itemscope itemtype="https://schema.org/ContactPoint">
                        <meta itemprop="contactType" content="Запись на приём" />
                        <meta itemprop="availableLanguage" content="Russian" />
                        <span itemprop="telephone">{'default_contacts_mobile' | config}</span>
                    </span>
                    {/set}

                    {foreach [$phoneRow, $mobilePhoneRow, ($_modx->config.default_contacts_subway ~ ', ' ~ $addressRow)] as $phone}
                        {$_modx->getChunk('@FILE chunks/content/contacts-row.tpl', [
                            'value' => $phone,
                            'isRow' => $phone@last,
                        ])}
                    {/foreach}

                    <span class="contacts__item is-hidden" itemprop="geo" itemscope itemtype="http://schema.org/GeoCoordinates">
                        <meta itemprop="latitude" content="{'default_coords_lat' | config}" />
                        <meta itemprop="longitude" content="{'default_coords_lon' | config}" />
                    </span>
                    <div class="social social_icons_bordered">{$social}</div>
                </div>
            </div>
        </div>
    </footer>

    {block 'forms'}{/block}
    {include 'file:chunks/blocks/tree-body.tpl'}
    {$static.js}
</body>
</html>