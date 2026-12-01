{extends 'file:templates/base.tpl'}
{block 'content'}
    <!-- CONTENT -->
    {set $img = '/assets/templates/galileo/img/company.png'}
    
    <!-- style="background-image: url({$img | pthumb: 'w=2700&h=1688&far=C&f=webp'});" -->
    <div class="main_banner_easylogic company_bg absolute-img__container">
        <picture>
<!--             <source media="(max-width: 600px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-600.webp" type="image/webp">
<source media="(max-width: 600px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-600.jpg" type="image/jpeg"> -->
        
            <source media="(max-width: 1024px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1024.webp" type="image/webp">
            <source media="(max-width: 1024px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1024.jpg" type="image/jpeg">
        
            <source media="(max-width: 1200px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1200.webp" type="image/webp">
            <source media="(max-width: 1200px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1200.jpg" type="image/jpeg">
        
            <source media="(max-width: 1440px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1440.webp" type="image/webp">
            <source media="(max-width: 1440px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1440.jpg" type="image/jpeg">
        
            <source media="(max-width: 1920px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1920.webp" type="image/webp">
            <source media="(max-width: 1920px)" srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy-1920.jpg" type="image/jpeg">
        
            <source srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy.webp" type="image/webp">
            <source srcset="assets/templates/new_galileo/img/company-galaxy/company-galaxy.jpg" type="image/jpeg">
        
            <img class="absolute-img" src="assets/templates/new_galileo/img/company-galaxy/company-galaxy.png" alt="" loading="lazy">
        </picture>
        
        <div class="dart-container absolute-img__text">
            <!--span class="name">{if $_modx->resource.context_key == 'web'}Компания{else}Company{/if}</span-->
            <h1 class="name">{if $_modx->resource.context_key == 'web'}Компания{else}Company{/if}</h1>
            <span class="h1 white">{if $_modx->resource.context_key == 'web'}Превосходство в гибкости{else}Sky is not the Limit{/if}</span>
            <div class="dart_mv-5">
                <div class="dart-container">
                   {if $_modx->resource.context_key == 'web'}
                        {set $subtitle = 'Первыми узнавайте про разработки'} 
                        {set $title = 'Рассылка Galileosky для инженеров'}
                    {/if}
                    {$_modx->runSnippet("!AjaxForm", [
                		'snippet' => 'FormIt',
                		'form' => 'blog_form_subscribe_company',
                		'hooks' => 'toCRM,FormItSaveForm,mailchimp',
                		'emailTpl' => '@FILE chunks/email_email.tpl',
                		'emailSubject' => 'Подписка на ('~$_modx->resource.pagetitle~')',
                		'emailTo' => $_modx->getPlaceholder('+conf_to_email'),
                		'emailFrom' => $_modx->config.emailsender,
                		'formName' => 'Подписка на ('~$_modx->resource.pagetitle~')',
                		'validate' => 'page:required,email:required,username:blank',
                		'title' => $title,
                		'subtitle' => $subtitle
                	])}
                </div>
            </div>
        </div>
    </div>
    <div class="section-default partners dark source-section">
        <div class="dart-container">
            <div class="text-center dart_mt-2">
                <h2>
                                   {if $_modx->resource.context_key == 'web'}<span>1 миллион</span> терминалов Galileosky используются в <span>70</span> странах по всему миру.{/if}
                                   {if $_modx->resource.context_key == 'en'}<span>1 million</span> Galileosky devices are used by <span>500</span> companies in <span>70</span> countries worldwide.{/if}
                                   {if $_modx->resource.context_key == 'es'}<span>1 millón</span> dispositivos Galileosky se utilizan por <span>500</span> empresas en <span>70</span> países de todo el mundo.{/if}</h2>
            </div>
             {if $_modx->resource.context_key == 'web'}
            <div class="items dart_mt-3">                    
                <div class="dart-row">
                <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/1m.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                    <!-- item -->
                    <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/2g.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                    <!-- item -->
                    <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/3fff.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                    <!-- item -->
                    <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/4nnn.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                    <!-- item -->
                    <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/5m.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                    <!-- item -->
                    <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/6ttt.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                    <!-- item -->
                    <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/7r.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                    <!-- item -->
                    <!-- item -->
                    <div class="source-col source-col-xl-2 source-col-md-2 source-col-sm-4" style="--col-xl: 25%; --col-md: 25%; --col-sm: 50%;">
                        <div class="item">
                            <img loading="lazy" src="assets/files/img/logo/8xr.png" alt="{$_modx->resource.pagetitle | htmlent}">
                        </div>                            
                    </div>
                </div>
            </div>
            {/if}
        </div>
    </div>
    <div class="section-default cubes_part dark source-section">
        <div class="dart-container">
            <div class="dart-row">
                <div class="source-col source-col-xl-8" style="--col-xl: 100%;">
                    <h2>
                                   {if $_modx->resource.context_key == 'web'}Профессионально, значит надолго.</span><br/>Это подход, которого мы придерживаемся во всем: от наших продуктов до взаимоотношений<br/> с сотрудниками и партнёрами.{/if}
                                   {if $_modx->resource.context_key == 'en'}Professional means Long-term.</span><br/>That is our approach to everything from our products to our relationships with employees and partners.y{/if}
                                   {if $_modx->resource.context_key == 'es'}Profesional significa a largo plazo.</span><br/>Este es el enfoque que adoptamos en todo, desde nuestros productos hasta las relaciones<br/> con empleados y socios.{/if}</h2>
                </div>
            </div>
            <div class="items dart_mt-3">
                <div class="dart-row">
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube absolute-img__container">
                            <picture>
<!--                                 <source media="(max-width: 600px)" srcset="assets/files/img/partners/cube_1/cube_1-600.webp" type="image/webp">
<source media="(max-width: 600px)" srcset="assets/files/img/partners/cube_1/cube_1-600.jpg" type="image/jpeg">
                            
<source media="(max-width: 1024px)" srcset="assets/files/img/partners/cube_1/cube_1-1024.webp" type="image/webp">
<source media="(max-width: 1024px)" srcset="assets/files/img/partners/cube_1/cube_1-1024.jpg" type="image/jpeg">
                            
<source media="(max-width: 1200px)" srcset="assets/files/img/partners/cube_1/cube_1-1200.webp" type="image/webp">
<source media="(max-width: 1200px)" srcset="assets/files/img/partners/cube_1/cube_1-1200.jpg" type="image/jpeg">
                            
<source media="(max-width: 1440px)" srcset="assets/files/img/partners/cube_1/cube_1-1440.webp" type="image/webp">
<source media="(max-width: 1440px)" srcset="assets/files/img/partners/cube_1/cube_1-1440.jpg" type="image/jpeg"> -->
                            
<!--                                 <source media="(max-width: 1920px)" srcset="assets/files/img/partners/cube_1/cube_1-1920.webp" type="image/webp">
<source media="(max-width: 1920px)" srcset="assets/files/img/partners/cube_1/cube_1-1920.jpg" type="image/jpeg"> -->
                            
                                <source srcset="assets/files/img/partners/cube_1/cube_1.webp" type="image/webp">
                                <source srcset="assets/files/img/partners/cube_1/cube_1.jpg" type="image/jpeg">
                            
                                <img class="absolute-img" src="assets/files/img/partners/cube_1/cube_1.jpg" alt="" loading="lazy">
                            </picture>
                            
                            <span class="h1 dark_title absolute-img__text">
                                   {if $_modx->resource.context_key == 'web'}Встроенное качество{/if}
                                   {if $_modx->resource.context_key == 'en'}Quality Embedded{/if}
                                   {if $_modx->resource.context_key == 'es'}Сalidad Integrada{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Собственное производство с контролем качества на каждом этапе.{/if}
                                   {if $_modx->resource.context_key == 'en'}Own production line with integrated quality control.{/if}
                                   {if $_modx->resource.context_key == 'es'}Línea de producción propia con control de calidad integrado.{/if}</p>
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Только проверенные компоненты от топовых поставщиков.{/if}
                                   {if $_modx->resource.context_key == 'en'}Trusted components only.{/if}
                                   {if $_modx->resource.context_key == 'es'}Solo componentes confiables.{/if}</p>
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Система 5S в основе работы компании.{/if}
                                   {if $_modx->resource.context_key == 'en'}Six Sigma methodology is rooted in the company culure.{/if}
                                   {if $_modx->resource.context_key == 'es'}El concepto de Seis Sigma en el corazón de la empresa.{/if}</p>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Концентрация на разработке «железа».{/if}
                                   {if $_modx->resource.context_key == 'en'}Focus on R&D.{/if}
                                   {if $_modx->resource.context_key == 'es'}Enfoque en I&D.{/if}</p>
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Гибкие возможности расширения функционала терминалов.{/if}
                                   {if $_modx->resource.context_key == 'en'}Expandability of products.{/if}
                                   {if $_modx->resource.context_key == 'es'}Flexibilidad de productos.{/if}</p>
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Обучающие программы.{/if}
                                   {if $_modx->resource.context_key == 'en'}Education Programs.{/if}
                                   {if $_modx->resource.context_key == 'es'}Programas educativos.{/if}</p>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube absolute-img__container">
                            <picture>
<!--                                 <source media="(max-width: 600px)" srcset="assets/files/img/partners/cube_2/cube_2-600.webp" type="image/webp">
<source media="(max-width: 600px)" srcset="assets/files/img/partners/cube_2/cube_2-600.jpg" type="image/jpeg">
                            
<source media="(max-width: 1024px)" srcset="assets/files/img/partners/cube_2/cube_2-1024.webp" type="image/webp">
<source media="(max-width: 1024px)" srcset="assets/files/img/partners/cube_2/cube_2-1024.jpg" type="image/jpeg">
                            
<source media="(max-width: 1200px)" srcset="assets/files/img/partners/cube_2/cube_2-1200.webp" type="image/webp">
<source media="(max-width: 1200px)" srcset="assets/files/img/partners/cube_2/cube_2-1200.jpg" type="image/jpeg">
                            
<source media="(max-width: 1440px)" srcset="assets/files/img/partners/cube_2/cube_2-1440.webp" type="image/webp">
<source media="(max-width: 1440px)" srcset="assets/files/img/partners/cube_2/cube_2-1440.jpg" type="image/jpeg"> -->
                            
                                <source media="(max-width: 1920px)" srcset="assets/files/img/partners/cube_2/cube_2-1920.webp" type="image/webp">
                                <source media="(max-width: 1920px)" srcset="assets/files/img/partners/cube_2/cube_2-1920.jpg" type="image/jpeg">
                            
                                <source srcset="assets/files/img/partners/cube_2/cube_2-1920.webp" type="image/webp">
                                <source srcset="assets/files/img/partners/cube_2/cube_2-1920.jpg" type="image/jpeg">
                            
                                <img class="absolute-img" src="assets/files/img/partners/cube_2/cube_2.jpg" alt="" loading="lazy">
                            </picture>
                            
                            <span class="h1 dark_title absolute-img__text">
                                   {if $_modx->resource.context_key == 'web'}Фокус на инновациях{/if}
                                   {if $_modx->resource.context_key == 'en'}Future-Proof{/if}
                                   {if $_modx->resource.context_key == 'es'}A prueba de Futuro{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube absolute-img__container">
                            <picture>
<!--                                 <source media="(max-width: 600px)" srcset="assets/files/img/partners/cube_3/cube_3-600.webp" type="image/webp">
<source media="(max-width: 600px)" srcset="assets/files/img/partners/cube_3/cube_3-600.jpg" type="image/jpeg">
                            
<source media="(max-width: 1024px)" srcset="assets/files/img/partners/cube_3/cube_3-1024.webp" type="image/webp">
<source media="(max-width: 1024px)" srcset="assets/files/img/partners/cube_3/cube_3-1024.jpg" type="image/jpeg">
                            
<source media="(max-width: 1200px)" srcset="assets/files/img/partners/cube_3/cube_3-1200.webp" type="image/webp">
<source media="(max-width: 1200px)" srcset="assets/files/img/partners/cube_3/cube_3-1200.jpg" type="image/jpeg">
                            
<source media="(max-width: 1440px)" srcset="assets/files/img/partners/cube_3/cube_3-1440.webp" type="image/webp">
<source media="(max-width: 1440px)" srcset="assets/files/img/partners/cube_3/cube_3-1440.jpg" type="image/jpeg"> -->
                            
                                <source media="(max-width: 1920px)" srcset="assets/files/img/partners/cube_3/cube_3-1920.webp" type="image/webp">
                                <source media="(max-width: 1920px)" srcset="assets/files/img/partners/cube_3/cube_3-1920.jpg" type="image/jpeg">
                            
                                <source srcset="assets/files/img/partners/cube_3/cube_3-1920.webp" type="image/webp">
                                <source srcset="assets/files/img/partners/cube_3/cube_3-1920.jpg" type="image/jpeg">
                            
                                <img class="absolute-img" src="assets/files/img/partners/cube_3/cube_3.jpg" alt="" loading="lazy">
                            </picture>
                            
                            <span class="h1 dark_title absolute-img__text">
                                   {if $_modx->resource.context_key == 'web'}Сделано на совесть{/if}
                                   {if $_modx->resource.context_key == 'en'}Built to Last{/if}
                                   {if $_modx->resource.context_key == 'es'}Construido para Durar{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Срок службы терминалов более 10 лет. {/if}
                                   {if $_modx->resource.context_key == 'en'}10+ years of operation guarantee.{/if}
                                   {if $_modx->resource.context_key == 'es'}Vida útil de más de 10 años.{/if}</p>
                            <p>                                    
                                   {if $_modx->resource.context_key == 'web'}Оборудование зарекомендовало себя в экстремальных условиях. {/if}
                                   {if $_modx->resource.context_key == 'en'}Our products are designed to work in the extreme enveironments.{/if}
                                   {if $_modx->resource.context_key == 'es'}Funcionamiento del equipo incluso en condiciones extremas.{/if}</p>
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Мы строим прочные связи с партнерами и сотрудниками. {/if}
                                   {if $_modx->resource.context_key == 'en'}We build durable relationships with our partners and our employees.{/if}
                                   {if $_modx->resource.context_key == 'es'}Nos esforzamos por mantener relaciones duraderas con nuestros socios y empleados.{/if}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="section-default news dark source-section">
        <div class="dart-container">
            <div class="dart-row">
                <div class="source-col source-col-xl-4 source-col-md-4 source-col-sm-8" style="--col-xl: 50%; --col-md: 50%; --col-sm: 100%;">
                    <h3>
                                   {if $_modx->resource.context_key == 'web'}Новости и Статьи{/if}
                                   {if $_modx->resource.context_key == 'en'}News and Articles{/if}
                                   {if $_modx->resource.context_key == 'es'}Noticias y Articulos{/if}</h3>
                </div>
                <div class="source-col source-col-xl-4 source-col-md-4 source-col-sm-8" style="--col-xl: 50%; --col-md: 50%; --col-sm: 100%;">
                    <a href="{$_modx->config.news_category_page | url}" class="more">
                                   {if $_modx->resource.context_key == 'web'}Смотреть всё{/if}
                                   {if $_modx->resource.context_key == 'en'}See all{/if}
                                   {if $_modx->resource.context_key == 'es'}Ver todo{/if}</a>
                </div>
            </div>
            <div class="news_items dart_mt-3">
                <div class="dart-row">
                    {$_modx->runSnippet("pdoResources", [
                        "parents" => $_modx->config.news_category_page,
                        "tpl" => "@FILE chunks/tpl_news.tpl",
                        "includeTVs" => 'image,typenews',
                        "processTVs" => 1,
                        "limit" => 4,
                        "sortby" => "publishedon",
                        "sortdir" => "DESC"
                    ])}
                </div>
            </div>
        </div>
    </div>
    {$_modx->runSnippet("@FILE snippets/get_sections.php", [
        "tvname" => "blocks"
    ])}
    <!-- / CONTENT -->
{/block}
{block "wrapper_class"}dark source-layout source-layout--company{/block} 
