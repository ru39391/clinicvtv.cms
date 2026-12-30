{set $isDescExist = !$isDescHidden}
{set $togglerId = $target ? $target ~ '_confirm' : 'confirm'}
{set $fields}
    <div class="form__item is-hidden js-input-holder">
        <input
            class="js-input-title js-input-field js-input-type-default"
            name="src"
            value=""
            type="hidden"
            data-name="src"
        />
    </div>
    <div class="form__item is-hidden js-input-holder">
        <input
            class="js-input-field"
            name="pageId"
            value="{$_modx->resource.id}"
            type="hidden"
            data-name="pageId"
        />
    </div>
    <div class="form__item is-hidden js-input-holder">
        <input
            class="js-input-field"
            name="pagetitle"
            value="{$_modx->resource.pagetitle}"
            type="hidden"
            data-name="pagetitle"
        />
    </div>
    <div class="form__item js-input-holder">
        <label class="form__label">
            Телефон
            <span class="form-error js-error-message"></span>
        </label>
        <input
            class="form__field js-input-field js-input-type-phone"
            data-name="phone"
            name="phone"
            value=""
            type="tel"
            placeholder="+7 (999) 999-99-99"
        />
    </div>
    <div class="form__item js-input-holder">
        <label class="form__label">
            Ваше имя
            <span class="form-error js-error-message"></span>
        </label>
        <input
            class="form__field js-input-field js-input-type-default"
            data-name="name"
            name="name"
            value=""
            type="text"
            placeholder="Ваше имя"
        />
    </div>
    <div class="form__item form__item_width_full js-input-holder">
        <label class="form__label">Направление</label>
        {'pdoMenu' | snippet: [
            'parents' => 7,
            'level' => 1,
            'limit' => 0,
            'tplOuter' => '@FILE chunks/form/select.tpl',
            'tpl' => '@FILE chunks/form/option.tpl',
        ]}
    </div>
{/set}

<div id="{$target ?: 'form'}" class="section section_border_top">
    <div class="section-card container js-form">
        <div class="section-intro js-form-header">
            <div class="section-title js-form-title">{$title ?: 'Записаться на приём'}</div>
            {if $isDescExist}<div class="section-desc">{$desc ?: 'Оставьте заявку, и администратор свяжется с вами, чтобы подобрать удобное время.'}</div>{/if}
        </div>

        <div class="section-intro js-form-content-success is-hidden">
            <div class="section-title">{$message ?: 'Спасибо! Мы свяжемся с Вами в ближайшее время.'}</div>
        </div>

        <div class="section-card__wrapper">
            <form class="form form_bg_white js-form-content" data-ym="" data-action="{$action ?: '/feedback'}">
                <fieldset class="form__fieldset">{$fieldset ?: $fields}</fieldset>
                <div class="form-toggler-row js-input-holder">
                    <input
                        id="{$togglerId}"
                        class="form-toggler js-input-checkbox js-checkbox-required"
                        type="checkbox"
                        checked
                    />
                    <label class="form-toggler-label form__label" for="{$togglerId}">
                        <span class="form-toggler-icon">{include 'file:chunks/icons/checked-icon.tpl'}</span>
                        <span>Даю согласие на <a class="td-underline" href="{57 | url}" target="_blank">обработку персональных данных</a></span>
                    </label>
                    <span class="form-error js-error-message">Примите соглашение на обработку персональных данных</span>
                </div>
                <button class="btn btn-md btn-primary js-form-submit" type="submit">Отправить</button>

                <div class="form-title form-title_type_error form-title_type_error js-form-content-failure is-hidden" role="status" aria-live="polite">
                    Не удалось отправить сообщение, повторите попытку позже.
                </div>
            </form>
        </div>
    </div>
</div>