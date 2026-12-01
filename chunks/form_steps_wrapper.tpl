<div class="section-default def-section_default-style border-all_green steps_form dart_mb-5 source-section">
    <div class="dart-container">
        <div class="dart-row">
            <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                <h2 class="step step_0">{$title}</h2>
                <h2 class="step step_1">{$_modx->lexicon("site_form_step_1_title")}</h2>
                <h2 class="step step_2">{$_modx->lexicon("site_form_step_2_title")}</h2>
                <h2 class="step step_3">{$_modx->lexicon("site_form_step_3_title")}</h2>
                <h2 class="step step_4">{$_modx->lexicon("site_form_step_4_title")}</h2>
                <h2 class="step step_5">{$_modx->lexicon("site_form_step_5_title")}</h2>
                <h2 class="step step_6">{$_modx->lexicon("site_form_step_6_title")}</h2>
                <h2 class="step step_7">{$_modx->lexicon("site_form_step_7_title")}</h2>
                <h2 class="step step_success step_success_1">{$_modx->lexicon("site_form_step_success_title")}</h2>
                <p class="step step_0 label_text">{$_modx->lexicon("site_form_step_0_desc")}</p>
                <p class="step step_7 label_text">{$_modx->lexicon("site_form_step_7_desc")}</p>
                <p class="step step_success label_text">{$_modx->lexicon("site_form_step_success_label")}</p>
                <p class="step step_success_1 label_text">{$_modx->lexicon("site_form_step_success_label_1")}</p>
                <div class="progress">
                    <div class="progress-bar" role="progressbar" style="width: 0%" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
                </div>
                
            </div>
            <div class="source-col source-col-xl-4" style="--col-xl: 50%;">
                {$_modx->runSnippet("!AjaxForm", [
            		'snippet' => 'FormIt',
            		'form' => '@FILE chunks/form_steps.tpl',
            		'hooks' => 'checkform,saveToTimeBooking,FormItSaveForm,FormHooksQueue',
            		'hooksQueue' => 'toCRMQueue,email,mailchimpQueue',
            		'emailTpl' => '@FILE chunks/email_email.tpl',
            		'emailSubject' => 'Заявка под проект ('~$_modx->resource.pagetitle~')',
            		'emailTo' => $_modx->getPlaceholder('+conf_to_email'),
            		'emailFrom' => $_modx->config.emailsender,
            		'formName' => 'Заявка на сотрудничество ('~$_modx->resource.pagetitle~')',
            		'title' => $title,
            		'anchor' => $anchor,
        			'MIGX_id' => $MIGX_id,
        	  		'event' => $event,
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
    </div>
</div>
