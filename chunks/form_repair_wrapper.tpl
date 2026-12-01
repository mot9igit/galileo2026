<div class="source-layout source-layout--service">
    <div class="section-default def-section_default-style border-all_green dart_mb-5 source-section" id="remont">
        <div class="dart-container">
            {$_modx->runSnippet("!AjaxForm", [
                'snippet' => 'FormIt',
                'form' => '@FILE chunks/form_repair.tpl',
                'hooks' => 'checkform,savesimpleform,getdog,FormItSaveForm,FormHooksQueue',
                'hooksQueue' => 'sendemail,mailchimpQueue',
                'emailTpl' => '@FILE chunks/email_email.tpl',
                'emailSubject' => 'Заявка на ремонт ('~$_modx->resource.pagetitle~')',
                'emailTo' => 'logist@7gis.ru',
                'emailFrom' => $_modx->config.emailsender,
                'formName' => 'Заявка на ремонт ('~$_modx->resource.pagetitle~')',
                'title' => 'Заявка на ремонт',
                'validate' => '
                    page:required,
                    name:required,
                    email:email,
                    username:blank,
                    phone:required:minLength=^11^:regexp=^/^\+?\d+[-.\s]?\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{2}[-.\s]?\d{2}$/^',
                'validationErrorMessage' => '<p class="std-error--lg">Форма заполнена неправильно!</p>',
            ])}
        </div>
    </div>
    <div class="section-default def-section_default-style border-all_green tabs_form dart_mb-5 source-section" id="dogovor">
        <div class="dart-container">
            <div class="dart-row">
                <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                    <h2 class="text">{$title}</h2>
                    <h2 class="text_success">Договор оформлен</h2>
                    <p class="text_success label_text">Договор на ремонт сформирован. Вы можете распечатать его, либо отправить на email, который указали при формировании заявки.</p>
                    <p class="text label_text">{$descriptions}</p>
                    <!--<div class="buttons_container tabs_form-navigation">
                        <a href="#" class="dart_btn dart_btn-tabs active" data-type="0">Физ. лицо</a>
                        <a href="#" class="dart_btn dart_btn-tabs" data-type="1">Юр. лицо</a>
                    </div>-->
                </div>
                <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                    <div class="repairAddButtons text-center">
                        <a href="#" class="moreButton" target="_blank">Распечатать</a>
                        <a href="#" class="toemail">Отправить на email</a>
                    </div>
                    <form action="{1800 | url}" method="post" id="form_dogovor" class="dart_form">
                        <div class="fields">
                            <input type="hidden" name="page" value="{$_modx->resource.pagetitle}">
                            <input type="hidden" name="pageid" value="{$_modx->resource.id}">
                            <input type="hidden" name="formname" value="Договор">
                            <input type="hidden" name="status" value="1">
                            <div class="d-col-sm-6 hidden">
                                <div class="form-group">
                                    <input type="text" name="username" class="username" placeholder="Вася">
                                </div>
                            </div>
                            <div class="form_input_group input_pl ur">
                                <input type="text" class="base_input required" name="organization" id="organization_dog" placeholder="Компания">
                                <label for="organization_dog" class="s-complex-input__label">Компания</label>
                            </div>
                            <div class="form_input_group input_pl fiz">
                                <input type="text" class="base_input required" name="name" placeholder="Ваше имя">
                                <label for="name" class="s-complex-input__label">Ваше имя</label>
                            </div>
                            <div class="dart-row">
                                <div class="ur fiz source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="contactemail" placeholder="Email">
                                        <label for="contactemail" class="s-complex-input__label">Email</label>
                                    </div>
                                </div>
                                <div class="ur fiz source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="contactphone" placeholder="Телефон">
                                        <label for="contactphone" class="s-complex-input__label">Телефон</label>
                                    </div>
                                </div>
                            </div>
                            <div class="form_input_group input_pl ur">
                                <input type="text" class="base_input required" name="organization_name" placeholder="ФИО подписанта">
                                <label for="organization_name" class="s-complex-input__label">ФИО подписанта</label>
                            </div>
                            <div class="form_input_group input_pl ur">
                                <input type="text" class="base_input required" name="dolzh" placeholder="Должность">
                                <label for="dolzh" class="s-complex-input__label">Должность</label>
                            </div>
                            <div class="form_input_group input_pl ur">
                                <input type="text" class="base_input required" name="osnov" placeholder="На основании чего вы действуете">
                                <label for="osnov" class="s-complex-input__label">На основании чего вы действуете</label>
                            </div>
                            <div class="form_input_group input_pl ur">
                                <input type="text" class="base_input required" name="ur_address" placeholder="Юридический адрес">
                                <label for="ur_address" class="s-complex-input__label">Юридический адрес</label>
                            </div>
                            <div class="form_input_group input_pl ur ">
                                <input type="text" class="base_input required" name="fact_address" placeholder="Фактический адрес">
                                <label for="fact_address" class="s-complex-input__label">Фактический адрес</label>
                            </div>
                            <div class="dart-row">
                                <div class="ur source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="inn" placeholder="ИНН">
                                        <label for="inn" class="s-complex-input__label">ИНН</label>
                                    </div>
                                </div>
                                <div class="ur source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="kpp" placeholder="КПП">
                                        <label for="kpp" class="s-complex-input__label">КПП</label>
                                    </div>
                                </div>
                            </div>
                            <div class="form_input_group input_pl ur">
                                <input type="text" class="base_input required" name="ogrn" placeholder="ОГРН">
                                <label for="ogrn" class="s-complex-input__label">ОГРН</label>
                            </div>
                            <div class="form_input_group input_pl ur">
                                <input type="text" class="base_input required" name="bank" placeholder="Наименование банка">
                                <label for="bank" class="s-complex-input__label">Наименование банка</label>
                            </div>
                            <div class="dart-row">
                                <div class="ur source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="rasch" placeholder="Расчетный счет">
                                        <label for="rasch" class="s-complex-input__label">Расчетный счет</label>
                                    </div>
                                </div>
                                <div class="ur source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="bik" placeholder="БИК">
                                        <label for="bik" class="s-complex-input__label">БИК</label>
                                    </div>
                                </div>
                            </div>

                            <div class="form_input_group input_pl fiz">
                                <input type="text" class="base_input required" name="seriap" placeholder="Серия и номер паспорта">
                                <label for="seriap" class="s-complex-input__label">Серия и номер паспорта</label>
                            </div>
                            <div class="dart-row">
                                <div class="fiz source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="passport_kem" placeholder="Кем выдан">
                                        <label for="passport_kem" class="s-complex-input__label">Кем выдан</label>
                                    </div>
                                </div>
                                <div class="fiz source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="passport_data" placeholder="Дата выдачи">
                                        <label for="passport_data" class="s-complex-input__label">Дата выдачи</label>
                                    </div>
                                </div>
                            </div>
                            <div class="dart-row">
                                <div class="fiz source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="country" placeholder="Страна">
                                        <label for="country" class="s-complex-input__label">Страна</label>
                                    </div>
                                </div>
                                <div class="fiz source-col source-col-xl-4" style="--col-xl: 50%;">
                                    <div class="form_input_group input_pl">
                                        <input type="text" class="base_input required" name="index" placeholder="Индекс">
                                        <label for="index" class="s-complex-input__label">Индекс</label>
                                    </div>
                                </div>
                            </div>
                            <div class="form_input_group input_pl fiz">
                                <input type="text" class="base_input required" name="address" placeholder="Адрес">
                                <label for="address" class="s-complex-input__label">Адрес</label>
                            </div>
                            <div class="form_input_group">
                                <div class="dart-row">
                                    <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                                        <button class="dart-btn dart-btn-primary dart-btn-rounded dart-btn-block" type="submit">Отправить</button>
                                    </div>
                                    <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                                        <span class="policy">{$_modx->lexicon("site_forms_inorder_span")}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
