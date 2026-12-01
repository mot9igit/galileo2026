{extends 'file:templates/base.tpl'}
{block 'content'}
    <!-- CONTENT -->
    <div class="main_banner_easylogic partner_bg absolute-img__container">
        <div class="absolute-img__wrapper absolute-img__wrapper--white-gradient">
            <picture>
<!--                 <source media="(max-width: 600px)" srcset="assets/templates/new_galileo/img/partner/partner-600.webp" type="image/webp">
<source media="(max-width: 600px)" srcset="assets/templates/new_galileo/img/partner/partner-600.jpg" type="image/jpeg"> -->
            
                <source media="(max-width: 1024px)" srcset="assets/templates/new_galileo/img/partner/partner-1024.webp" type="image/webp">
                <source media="(max-width: 1024px)" srcset="assets/templates/new_galileo/img/partner/partner-1024.jpg" type="image/jpeg">
            
                <source media="(max-width: 1200px)" srcset="assets/templates/new_galileo/img/partner/partner-1200.webp" type="image/webp">
                <source media="(max-width: 1200px)" srcset="assets/templates/new_galileo/img/partner/partner-1200.jpg" type="image/jpeg">
            
                <source media="(max-width: 1440px)" srcset="assets/templates/new_galileo/img/partner/partner-1440.webp" type="image/webp">
                <source media="(max-width: 1440px)" srcset="assets/templates/new_galileo/img/partner/partner-1440.jpg" type="image/jpeg">
            
                <source media="(max-width: 1920px)" srcset="assets/templates/new_galileo/img/partner/partner-1920.webp" type="image/webp">
                <source media="(max-width: 1920px)" srcset="assets/templates/new_galileo/img/partner/partner-1920.jpg" type="image/jpeg">
            
                <source srcset="assets/templates/new_galileo/img/partner/partner.webp" type="image/webp">
                <source srcset="assets/templates/new_galileo/img/partner/partner.jpg" type="image/jpeg">
            
                <img class="absolute-img" src="assets/templates/new_galileo/img/partner/partner.png" alt="" loading="lazy">
            </picture>
        </div>
        
        <div class="dart-container absolute-img__text">
            <h1 class="name">
                                   {if $_modx->resource.context_key == 'web'}Партнерам{/if}
                                   {if $_modx->resource.context_key == 'en'}Be a <partner>{/if}</partner>
                                   {if $_modx->resource.context_key == 'es'}Para socios{/if}</h1>
            <span class="h1 white">
                                   {if $_modx->resource.context_key == 'web'}Выведите бизнес<br> на новый уровень{/if}
                                   {if $_modx->resource.context_key == 'en'}Bring your business to the new level{/if}
                                   {if $_modx->resource.context_key == 'es'}Lleve su negocio<br> al siguiente nivel{/if}</span>
            <p class="desc">
                                   {if $_modx->resource.context_key == 'web'}Станьте партнером Galileosky:<br/> зарабатывайте больше и укрепите свой авторитет<br> в профессиональном сообществе.{/if}
                                   {if $_modx->resource.context_key == 'en'}Become Galileosky partner:<br/> earn more and differentiate your position in a professional community.{/if}
                                   {if $_modx->resource.context_key == 'es'}Conviértase en socio de Galileosky:<br/> gane más y fortalezca su credibilidad en la comunidad profesional.{/if}</p>
            <div class="button_container">
                <a href="#partner_request" class="dart-btn dart-btn-primary dart-btn-rounded" data-toggle="modal" data-target="#partner_request">{$_modx->lexicon("site_form_button_start")}</a>
            </div>
        </div>
    </div>
    <div class="section-default simple_two_column header_blue source-section">
        <div class="dart-container">
            <div class="text-center">
                <h2>
                                   {if $_modx->resource.context_key == 'web'}Как зарабатывать с Galileosky?{/if}
                                   {if $_modx->resource.context_key == 'en'}How to benefit with Galileosky?{/if}
                                   {if $_modx->resource.context_key == 'es'}¿Cómo ganar más con Galileosky?{/if}</h2>
            </div>
            <div class="dart-row dart_mt-2">
                <div class="source-col source-col-xl-4 source-col-md-4 source-col-sm-8" style="--col-xl: 50%; --col-md: 50%; --col-sm: 100%;">
                    <div class="item">
                        <h3 class="black">
                                   {if $_modx->resource.context_key == 'web'}Вы создаете уникальные решения{/if}
                                   {if $_modx->resource.context_key == 'en'}Create unique solutions{/if}
                                   {if $_modx->resource.context_key == 'es'}Crea soluciones únicas{/if}</h3>
                        <p>
                                   {if $_modx->resource.context_key == 'web'}С технологиями Galileosky вы не просто осуществляете мониторинг автопарка клиентов, а создаете нечто новое, современное, что не делает никто из конкурентов. Беритесь за самые нестандартные задачи и предлагайте клиентам больше.{/if}
                                   {if $_modx->resource.context_key == 'en'}Use Galileosky technologies for more than just tracking customer fleets. Create something new, innovative, which none of your competitors does. Take the most challenges and bring more profit to your customers.{/if}
                                   {if $_modx->resource.context_key == 'es'}Con las tecnologías de Galileosky, no solo monitorea la flota de vehículos de los clientes, sino que crea algo nuevo y moderno, que ninguno de los competidores hace. Tome las tareas más originales y ofrezca a los clientes más.{/if}</p>
                    </div>                        
                </div>
                <div class="source-col source-col-xl-4 source-col-md-4 source-col-sm-8" style="--col-xl: 50%; --col-md: 50%; --col-sm: 100%;">
                    <div class="item">
                        <h3 class="black">
                                   {if $_modx->resource.context_key == 'web'}Мы защищаем ваши проекты{/if}
                                   {if $_modx->resource.context_key == 'en'}We protect your goals{/if}
                                   {if $_modx->resource.context_key == 'es'}Protegemos sus proyectos{/if}</h3>
                        <p>
                                   {if $_modx->resource.context_key == 'web'}Участвуйте в тендерах под защитой Galileosky. Отслеживаем цены, контролируем честность и прозрачность конкурса. Наши менеджеры сопроводят проект от идеи до реализации, помогут с выбором оборудования, и вовремя подготовят необходимые документы.{/if}
                                   {if $_modx->resource.context_key == 'en'}Every one of us strives toward a common goal — creating the best customer experiences. That is why we accompany a project from idea to implementation, help with the devices choice to find the best solution for you.{/if}
                                   {if $_modx->resource.context_key == 'es'}Participe en las licitaciones bajo la protección de Galileosky. Controlamos los precios y la integridad del concurso. Nuestros gerentes acompañarán el proyecto desde la idea hasta la implementación, ayudarán con la elección de dispositivos y prepararán los documentos necesarios a tiempo.{/if}</p>
                    </div>                        
                </div>
            </div>                
        </div>
    </div>
    <div class="section-default cubes_part header_blue source-section">
        <div class="dart-container">
            <div class="dart-row">
                <div class="source-col source-col-xl-5" style="--col-xl: 62.5%;">
                    <h2>
                                   {if $_modx->resource.context_key == 'web'}Преимущества сотрудничества с Galileosky:{/if}
                                   {if $_modx->resource.context_key == 'en'}Galileosky partnership profits:{/if}
                                   {if $_modx->resource.context_key == 'es'}Beneficios de trabajar con Galileosky:{/if}</h2>
                </div>
            </div>
            <div class="items dart_mt-2">
                <div class="dart-row">
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube" style="background: url(assets/files/img/partner/1.jpg) no-repeat;">
                            <span class="number">1.</span>
                            <span class="title">
                                   {if $_modx->resource.context_key == 'web'}Репутация Galileosky работает на вас{/if}
                                   {if $_modx->resource.context_key == 'en'}Galileosky reputation works for you{/if}
                                   {if $_modx->resource.context_key == 'es'}La reputación de Galileosky es su ventaja{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <ul>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}Мы задаем тенденции на рынке, делая сложные системы простыми в использовании.{/if}
                                   {if $_modx->resource.context_key == 'en'}We set the market trends direction by making complex systems easy to use.{/if}
                                   {if $_modx->resource.context_key == 'es'}Establecemos tendencias en el mercado haciendo que los sistemas complejos sean fáciles de usar.{/if}</li>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}Более 1 000 000 объектов в различных отраслях, более 500 партнеров в 70 странах.{/if}
                                   {if $_modx->resource.context_key == 'en'}More than 1 000 000 Galileosky devices are used by 500 dealers in 70 countries worldwide.{/if}
                                   {if $_modx->resource.context_key == 'es'}Más de 1 000 000 instalaciones en diversas industrias, más de 500 socios en 70 países.{/if}</li>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}Уникальные технологии самостоятельного программирования терминалов Easy Logic и чтения CAN-данных.{/if}
                                   {if $_modx->resource.context_key == 'en'}Exclusive Easy Logic technologies for custom programming and CAN Scanner to CAN-bus reading.{/if}
                                   {if $_modx->resource.context_key == 'es'}Tecnologías únicas de programación independiente de dispositivos Easy Logic y lectura de datos CAN.{/if}</li>
                            </ul>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <ul>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}За 15 лет мы создали революционные технологии и зарекомендовали себя на рынке как надежного производителя.{/if}
                                   {if $_modx->resource.context_key == 'en'}Over the 15 years, the company has created revolutionary technologies and earned a reputation as a reliable manufacturer.{/if}
                                   {if $_modx->resource.context_key == 'es'}Durante 15 años, hemos creado tecnologías revolucionarias y nos hemos establecido en el mercado como un fabricante confiable.{/if}</li>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}За всю историю существования компании процент брака составил менее 1%.{/if}
                                   {if $_modx->resource.context_key == 'en'}Throughout the company’s history, the defects rate is less than 1%.{/if}
                                   {if $_modx->resource.context_key == 'es'}A lo largo de la historia de la compañía, el porcentaje de defectos fue inferior al 1%.{/if}</li>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}Топовые комплектующие обеспечивают качество приема сигнала и точную отрисовку трека.{/if}
                                   {if $_modx->resource.context_key == 'en'}Top-of-the-line components provide quality signal reception and perfect track drawing.{/if}
                                   {if $_modx->resource.context_key == 'es'}Los componentes de alta calidad garantizan la recepción perfecta de la señal y la representación precisa de la pista.{/if}</li>
                            </ul>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube" style="background: url(assets/files/img/partner/2.jpg) no-repeat;">
                            <span class="number">2.</span>
                            <span class="title">
                                   {if $_modx->resource.context_key == 'web'}Уверенность в качестве и надежности{/if}
                                   {if $_modx->resource.context_key == 'en'}Confidence in quality and reliability{/if}
                                   {if $_modx->resource.context_key == 'es'}Confianza en la calidad y fiabilidad{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube" style="background: url(assets/files/img/partner/3.jpg) no-repeat;">
                            <span class="number">3.</span>
                            <span class="title">
                                   {if $_modx->resource.context_key == 'web'}Поддержка Galileosky{/if}
                                   {if $_modx->resource.context_key == 'en'}Galileosky support{/if}
                                   {if $_modx->resource.context_key == 'es'}Soporte de Galileosky{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Galileosky ценят за качественную техподдержку. Партнеры получают помощь наших инженеров и разработчиков в настройке оборудования, создании алгоритмов Easy Logic, в работе с CAN-данными.{/if}
                                   {if $_modx->resource.context_key == 'en'}Galileosky is appreciated for high quality support. Engineers and developers help partners set up devices, create Easy Logic algorithms, and find CAN-bus data.{/if}
                                   {if $_modx->resource.context_key == 'es'}Galileosky es apreciado por su soporte técnico de alta calidad. Los socios reciben ayuda de nuestros ingenieros y desarrolladores para configurar los dispositivos, crear algoritmos Easy Logic y trabajar con datos CAN.{/if}</p>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <ul>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}Мы развиваем экспертное сообщество, проводя обучение в удобных форматах.{/if}
                                   {if $_modx->resource.context_key == 'en'}We develop the expert community by creating online classes, seminars, and beyond-the-classroom tools.{/if}
                                   {if $_modx->resource.context_key == 'es'}Desarrollamos una comunidad de expertos al brindar capacitación de manera conveniente.{/if}</li>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}Экспертам – специальные цены и больше.{/if}
                                   {if $_modx->resource.context_key == 'en'}Provide experts with special pricing and other benefits.{/if}
                                   {if $_modx->resource.context_key == 'es'}Los expertos reciben precios especiales de dispositivos y más.{/if}</li>
                                <li>
                                   {if $_modx->resource.context_key == 'web'}Рекомендуем экспертов конечным клиентам.{/if}
                                   {if $_modx->resource.context_key == 'en'}Recommend experts to end customers.{/if}
                                   {if $_modx->resource.context_key == 'es'}Recomendamos expertos a los clientes finales.{/if}</li>
                            </ul>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube" style="background: url(assets/files/img/partner/4.jpg) no-repeat;">
                            <span class="number">4.</span>
                            <span class="title">
                                   {if $_modx->resource.context_key == 'web'}Готовим экспертов телематики{/if}
                                   {if $_modx->resource.context_key == 'en'}We train telematics experts{/if}
                                   {if $_modx->resource.context_key == 'es'}Formamos expertos en telemática{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube image_cube" style="background: url(assets/files/img/partner/5.jpg) no-repeat;">
                            <span class="number">5.</span>
                            <span class="title">
                                   {if $_modx->resource.context_key == 'web'}Новые клиенты и новые рынки{/if}
                                   {if $_modx->resource.context_key == 'en'}New markets and new customers{/if}
                                   {if $_modx->resource.context_key == 'es'}Nuevos clientes y nuevos mercados{/if}</span>
                        </div>
                    </div>
                    <div class="source-col source-col-xl-4 source-col-md-8 source-col-sm-8" style="--col-xl: 50%; --col-md: 100%; --col-sm: 100%;">
                        <div class="cube text_cube">
                            <p>
                                   {if $_modx->resource.context_key == 'web'}Мы рекомендуем конечным клиентам с запросами на конкретные решения в своих регионах наших проверенных партнеров.{/if}
                                   {if $_modx->resource.context_key == 'en'}We advise you to customers who have asked to solve specific business challenges in their region.{/if}
                                   {if $_modx->resource.context_key == 'es'}Recomendamos a nuestros socios de confianza a clientes finales con solicitudes específicas en sus regiones.{/if}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    {$_modx->runSnippet("@FILE snippets/get_sections.php", [
        "tvname" => "blocks"
    ])}
    <!-- / CONTENT -->
{/block}
{block "wrapper_class"}source-layout source-layout--partners{/block}
