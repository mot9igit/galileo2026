<form action="#" class="step_form ajax_form" id="step_form" autocomplete="off">
	<input type="hidden" name="page" value="{$_modx->resource.pagetitle | htmlent}">
	<input type="hidden" name="pageid" value="{$_modx->resource.id}">
	<input type="hidden" name="context" value="{$_modx->resource.context_key}">
	<input type="hidden" name="formname" value="Форма заявка на сотрудничество">
	<input type="hidden" name="event" value="{$event}">
	<div class="hidden">
		<div class="form-group">
			<input type="text" name="username" class="username" placeholder="Вася"> 
		</div>
	</div>
	<div class="step step_0 text-right">
		<a href="#" class="dart-btn start-step dart-btn-primary dart-btn-rounded">
			{$_modx->lexicon("site_form_button_start")}
		</a> 
	</div>
	<div class="step step_1">
		<div class="form_input_group input_pl">
			<input type="text" class="base_input required" id="step_form_address" name="address" placeholder='{$_modx->lexicon("site_forms_region_placeholder")}'>
			<label for="step_form_address" class="s-complex-input__label">{$_modx->lexicon("site_forms_region_placeholder")}</label>
		</div>
		</div>
	<div class="step step_2">
		<div class="form_input_group input_pl">
			<input type="text" class="base_input required" id="step_form_name" name="name" placeholder='{$_modx->lexicon("site_forms_name_placeholder")}'>
			<label for="step_form_name" class="s-complex-input__label">{$_modx->lexicon("site_forms_name_placeholder")}</label>
		</div>
	</div>
	<div class="step step_3">
		<div class="form_input_group input_pl">
			<input type="text" class="base_input required" id="step_form_company" name="company" placeholder='{$_modx->lexicon("site_forms_company_placeholder")}'>
			<label for="step_form_company" class="s-complex-input__label">{$_modx->lexicon("site_forms_company_placeholder")}</label>
		</div>
	</div>
	<div class="step step_4">
		<div class="form_input_group input_pl">
			<input type="text" class="base_input required" id="step_form_email" name="email" placeholder='{$_modx->lexicon("site_forms_email_placeholder")}'>
			<label for="step_form_email" class="s-complex-input__label">{$_modx->lexicon("site_forms_email_placeholder")}</label>
		</div>
	</div>
	<div class="step step_5">
		<div class="form_input_group input_pl phone">
			<input type="text" class="base_input required" id="step_form_phone" name="phone" placeholder='{$_modx->lexicon("site_forms_phone_placeholder")}'>
			<label for="step_form_phone" class="s-complex-input__label">{$_modx->lexicon("site_forms_phone_placeholder")}</label>
		</div>
	</div>
	<div class="step step_6">
		<div class="form_input_group">
			<label for="step_form_text">{$_modx->lexicon("site_forms_details_label")}</label>
			<textarea name="text" id="step_form_text" class="base_textarea required" placeholder='{$_modx->lexicon("site_forms_detailis_placeholder")}'></textarea>
		</div>
	</div>
	<div class="step step_7">
		<div class="steps_dates">
			<input type="hidden" name="date" value="">
			<div class="dart-row">
				{$_modx->runSnippet('@FILE snippets/get_dates.php', [
					"tpl" => "@FILE chunks/free_dates.tpl"
				])}
			</div>
			<div class="form-check time_not_found">
				<input class="form-check-input" type="checkbox" name="time_not_found" value="1" id="step_form_time_not_found">
				<label class="form-check-label" for="step_form_time_not_found">{$_modx->lexicon("site_form_button_submit_notime")}</label>
			</div>
		</div>
		<div class="step_consent">
			{if $_modx->resource.context_key == 'web'}
				<div class="form-check">
					<input class="form-check-input" type="checkbox" value="1" name="agree" id="step_form_agree" required="">
					<label class="form-check-label" for="step_form_agree">Нажимая кнопку «{$_modx->lexicon('solution_send')}», 
				я&nbsp;даю <a class="textNextPage" href="https://galileosky.ru/assets/files/docs/soglasie-na-obrabotku-personalnyix-dannyix-(1).pdf">согласие</a> на&nbsp;обработку 
				моих персональных данных 
				и&nbsp;принимаю условия.</label>
				</div>
			{/if}
			<div class="form-check">
				<input class="form-check-input" type="checkbox" value="1" name="agree_email" id="step_form_agree_email" required="">
				<label class="form-check-label" for="step_form_agree_email">
					{if $_modx->resource.context_key == 'web'}Хочу получать актуальные новости из мира телематики по email{/if}
					{if $_modx->resource.context_key == 'en'}Send me news and updates by email{/if}
					{if $_modx->resource.context_key == 'es'}Quiero recibir noticias, ofertas y novedades por correo electrónico{/if}  
				</label>
			</div>
		</div>
	</div>
	<div class="step step_success_1">
		<a href="#" class="dart-btn reset-step dart-btn-primary dart-btn-rounded">
			{$_modx->lexicon("site_form_button_reset")}
		</a> 
	</div>
	<div class="buttons_container">
		<div class="dart-row dart-align-items-center">
			<div class="source-col source-col-xl-4" style="--col-xl: 50%;">
				<a href="#" class="prev-step"> {$_modx->lexicon("site_form_button_prev")} </a>
			</div>
			<div class="source-col source-col-xl-4" style="--col-xl: 50%;">
				<a href="#" class="next-step" data-step="2">
					{$_modx->lexicon("site_form_button_next")}
				</a>
				<button type="submit" class="next-step">{$_modx->lexicon("site_form_button_submit")}</button>
			</div>
		</div>
	</div>
</form>
