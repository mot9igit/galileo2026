<form action="{$_modx->resource.id | url}" method="post" id="form_repair" class="ajax_form" data-success='<p class="desc"><span class="green">Ваша заявка принята! Вы можете выслать приборы в ремонт по адресу Россия, 614065 г. Пермь, Космонавтов шоссе, д. 320Б, к. 3</span></p>'>
    <input type="hidden" name="page" value="{$_modx->resource.pagetitle | htmlent}">
    <input type="hidden" name="pageid" value="{$_modx->resource.id}">
    <input type="hidden" name="formname" value="Заявка на ремонт">
    <input type="hidden" name="event" value="{$event}">
    <div class="d-col-sm-6 hidden">
        <div class="form-group">
            <input type="text" name="username" class="username" placeholder="Вася">
        </div>
    </div>
    <div class="dart-row">
        <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
            <h2>Заявка на ремонт</h2>
            <div class="message"></div>
            <div class="fields">
                <div class="form_input_group input_pl">
                    <input type="text" class="base_input" id="form_repair_name" name="name" placeholder='{$_modx->lexicon("site_forms_name_placeholder")}'>
                    <label for="form_repair_name" class="s-complex-input__label">{$_modx->lexicon("site_forms_name_placeholder")}</label>
                </div>
                <div class="dart-row">
                    <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                        <div class="form_input_group input_pl">
                            <input type="text" class="base_input" id="form_repair_email" name="email" placeholder='{$_modx->lexicon("site_forms_email_placeholder")}'>
                            <label for="form_repair_email" class="s-complex-input__label">{$_modx->lexicon("site_forms_email_placeholder")}</label>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                        <div class="form_input_group input_pl phone">
                            <input type="text" class="base_input" id="form_repair_phone" name="phone" placeholder='{$_modx->lexicon("site_forms_phone_placeholder")}'>
                            <label for="form_repair_phone" class="s-complex-input__label">{$_modx->lexicon("site_forms_phone_placeholder")}</label>
                        </div>
                    </div>
                </div>
                <div class="form_input_group input_pl">
                    <input type="text" class="base_input" id="form_repair_company" name="company" placeholder='{$_modx->lexicon("site_forms_company_placeholder")}'>
                    <label for="form_repair_company" class="s-complex-input__label">{$_modx->lexicon("site_forms_company_placeholder")}</label>
                </div>
                <div class="form_input_group input_pl">
                    <input type="text" class="base_input" id="form_repair_inn" name="inn" placeholder='ИНН' required>
                    <label for="form_inn_company" class="s-complex-input__label">ИНН</label>
                </div>
                <div class="form_input_group input_pl">
                    <input type="text" class="base_input" id="form_repair_num_contract" name="num_contract" placeholder='Номер договора на ремонт'>
                    <label for="form_repair_num_contract" class="s-complex-input__label">Номер договора на ремонт</label>
                </div>
                <a href="#dogovor" class="nodogovor nodogovor_s nodogovor_b">Нет договора на ремонт?</a>
                <a href="/assets/files/docs/act_reclamation.docx" class="nodogovor_s nodogovor_b" download target="_blank">Скачать акт рекламации</a>
            </div>
        </div>
        <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
            <div class="fields">
                <div class="model_info">
                    <div class="form_input_group input_pl">
                        {* <input type="text" class="base_input" name="model_name[]" placeholder='Модель'> *}
                        <select name="model_name[]" id="model_name[]" class="base_input">
                            <option value="" disabled selected>Выберите модель</option>
                            <option value="Модельный ряд Galileosky 10 ACH">Модельный ряд Galileosky 10 ACH</option>
                            <option value="Модельный ряд Galileosky 10">Модельный ряд Galileosky 10</option>
                            <option value="Модельный ряд Galileosky 7x">Модельный ряд Galileosky 7x</option>
                            <option value="Модельный ряд Galileosky XS">Модельный ряд Galileosky XS</option>
                            <option value="Модельный ряд Galileosky Base Block">Модельный ряд Galileosky Base Block</option>
                            <option value="Модельный ряд Galileosky 7.0">Модельный ряд Galileosky 7.0</option>
                            <option value="Модельный ряд Galileosky 5.0, 5.1">Модельный ряд Galileosky 5.0, 5.1</option>
                            <option value="Модельный ряд Galileosky 4.0">Модельный ряд Galileosky 4.0</option>
                            <option value="Модельный ряд Galileosky v2">Модельный ряд Galileosky v2</option>
                            <option value="Модельный ряд Boxfinder">Модельный ряд Boxfinder</option>
                        </select>
                        <label for="model_name[]" class="s-complex-input__label">Модель</label>
                    </div>
                    <div class="dart-row">
                        <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                            <div class="form_input_group input_pl">
                                <input type="text" class="base_input" name="model_imei[]" placeholder='IMEI'>
                                <label for="model_imei[]" class="s-complex-input__label">IMEI</label>
                            </div>
                        </div>
                        <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                            <div class="form_input_group input_pl">
                                <input type="text" class="base_input" name="model_support_number[]" placeholder='Номер заявки в ТП'>
                                <label for="model_support_number[]" class="s-complex-input__label">Номер заявки в ТП</label>
                            </div>
                        </div>
                    </div>
                    <div class="form_input_group">
                        <label for="">Описание неисправности</label>
                        <textarea name="model_text[]" class="base_textarea"></textarea>
                    </div>
                </div>
                <a href="#newmodel" class="newmodel nodogovor_s mt--3 mb-5 weight-600">Добавить устройство</a>
                {if $_modx->resource.context_key == 'web'}
                    <div class="dart_mt-1">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" value="1" name="agree" id="agree" required="">
                            <label class="form-check-label" for="checkDefault">Нажимая кнопку «{$_modx->lexicon('solution_send')}}»,
                            я&nbsp;даю <a class="textNextPage" href="https://galileosky.ru/assets/files/docs/soglasie-na-obrabotku-personalnyix-dannyix-(1).pdf">согласие</a> на&nbsp;обработку
                            моих персональных данных
                            и&nbsp;принимаю условия.</label>
                        </div>
                    </div>
                {/if}
                <div class="form_input_group">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" value="1" name="agree_email" id="agree_email" required="">
                        <label class="form-check-label" for="agree_email">
                            {if $_modx->resource.context_key == 'web'}Хочу получать актуальные новости из мира телематики по email{/if}
                            {if $_modx->resource.context_key == 'en'}Send me news and updates by email{/if}
                            {if $_modx->resource.context_key == 'es'}Quiero recibir noticias, ofertas y novedades por correo electrónico{/if}
                        </label>
                    </div>
                </div>
                <div class="form_input_group">
                    <div class="dart-row">
                        <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                            <button class="dart-btn dart-btn-primary dart-btn-rounded dart-btn-block" type="submit">{$anchor?: $_modx->lexicon("site_forms_go_button")}</button>
                        </div>
                        <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                            {if $_modx->resource.context_key != 'web'}
                                <span class="policy">{$_modx->lexicon("site_forms_inorder_span")}</span>
                            {/if}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</form>
