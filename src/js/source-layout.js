// Keep the original component selectors for the source-layout pages.
const root = document.querySelector('.source-layout');
if (root) {
  root.querySelectorAll('[data-toggle="modal"]').forEach(link => {
    link.addEventListener('click', event => {
      const dialog = root.querySelector(link.dataset.target);
      if (!(dialog instanceof HTMLDialogElement)) return;
      event.preventDefault();
      dialog.showModal();
    });
  });
  root.querySelectorAll('.source-dialog [data-dismiss="modal"]').forEach(button => {
    button.addEventListener('click', () => button.closest('dialog').close());
  });
  const feedback = (form, text) => {
    let message = form.querySelector('.message');
    if (!message) {
      message = document.createElement('div');
      message.className = 'message form-feedback';
      message.setAttribute('role', 'status');
      form.append(message);
    }
    message.textContent = text;
  };
  const post = async form => {
    const response = await fetch(form.action, { method: 'POST', body: new URLSearchParams(new FormData(form)) });
    if (!response.ok) throw new Error('Request failed');
    return response.text();
  };
  root.querySelector('.form-get-status')?.addEventListener('submit', async event => {
    event.preventDefault();
    const form = event.currentTarget;
    const button = form.querySelector('button');
    button.disabled = true;
    try {
      const result = await post(form);
      const dialog = root.querySelector('#status');
      dialog.querySelector('.statuses').innerHTML = result;
      dialog.showModal();
    } catch {
      feedback(form, 'Не удалось получить статус ремонта. Повторите запрос позже.');
    } finally { button.disabled = false; }
  });
  root.querySelector('[data-close-status]')?.addEventListener('click', () => root.querySelector('#status').close());
  const contract = root.querySelector('#form_dogovor');
  contract?.addEventListener('submit', async event => {
    event.preventDefault();
    const type = root.querySelector('.tabs_form .tabs_form-navigation a.active')?.dataset.type
      || contract.querySelector('input[name="status"]')?.value;
    const scope = type === '0' ? '.fiz' : '.ur';
    const invalid = [...contract.querySelectorAll(`${scope} input.required`)].find(input => !input.value.trim());
    if (invalid) { feedback(contract, 'Заполните все поля!'); invalid.focus(); return; }
    const button = contract.querySelector('button[type="submit"]');
    button.disabled = true;
    try {
      const result = (await post(contract)).trim();
      if (!result) throw new Error('Empty response');
      const url = new URL(result, contract.action);
      if (!['http:', 'https:'].includes(url.protocol)) throw new Error('Invalid URL');
      root.querySelector('.moreButton').href = url.href;
      const email = root.querySelector('.toemail');
      email.dataset.file = result;
      email.dataset.email = contract.elements.contactemail.value;
      contract.querySelector('.fields').hidden = true;
      contract.closest('.tabs_form').classList.add('success');
    } catch { feedback(contract, 'Не удалось сформировать договор. Повторите запрос позже.'); }
    finally { button.disabled = false; }
  });
  root.querySelector('.toemail')?.addEventListener('click', async event => {
    event.preventDefault();
    const link = event.currentTarget;
    const currentEmail = contract?.elements.contactemail?.value;
    if (currentEmail) link.dataset.email = currentEmail;
    try {
      const response = await fetch('texnicheskoe/ajax/toemail.html', {
        method: 'POST', body: new URLSearchParams({ email: link.dataset.email, file: link.dataset.file })
      });
      if (!response.ok) throw new Error('Request failed');
      feedback(contract, 'Запрос отправлен. Проверьте ваш почтовый ящик.');
    } catch { feedback(contract, 'Не удалось отправить договор. Повторите запрос позже.'); }
  });
  root.querySelectorAll('.tabs_form .tabs_form-navigation a').forEach(link => {
    link.addEventListener('click', event => {
      event.preventDefault();
      const nav = link.closest('.tabs_form-navigation');
      nav.querySelectorAll('a').forEach(item => item.classList.remove('active'));
      link.classList.add('active');
      const type = link.dataset.type;
      const form = root.querySelector('#form_dogovor');
      if (!form) return;
      const status = form.querySelector('input[name="status"]');
      if (status) status.value = type;
      const isPhysical = type === '0';
      form.querySelectorAll('.ur').forEach(el => { el.hidden = isPhysical; });
      form.querySelectorAll('.fiz').forEach(el => { el.hidden = !isPhysical; });
    });
  });
  root.querySelectorAll('.accordeon .panel-title').forEach(title => {
    title.addEventListener('click', () => title.closest('.item').classList.toggle('active'));
  });
  const ajaxPost = async (url, params) => {
    const response = await fetch(url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8' },
      credentials: 'same-origin',
      body: new URLSearchParams(params).toString(),
    });
    const text = await response.text();
    if (!response.ok) throw new Error('Request failed');
    try { return JSON.parse(text); } catch { return text; }
  };
  const openDialog = dialog => {
    if (!dialog) return;
    if (typeof dialog.showModal === 'function' && !dialog.open) dialog.showModal();
    else dialog.setAttribute('open', '');
  };
  const closeDialog = dialog => {
    if (!dialog) return;
    if (typeof dialog.close === 'function' && dialog.open) dialog.close();
    else dialog.removeAttribute('open');
  };
  const fieldList = value => {
    if (!value) return [];
    return typeof value.length === 'number' && !value.tagName ? [...value] : [value];
  };
  const toggleError = (input, invalid) => input.closest('.form_input_group')?.classList.toggle('error', invalid);

  window.afValidated = true;
  const repairForm = root.querySelector('#form_repair');
  if (repairForm) {
    // Legacy validation runs before the AjaxForm submit handler and sets `afValidated`.
    repairForm.addEventListener('submit', () => {
      const imei = fieldList(repairForm.elements['model_imei[]']);
      const text = fieldList(repairForm.elements['model_text[]']);
      let valid = true;

      const checkImei = input => {
        const invalid = !input.value || input.value.length > 17;
        toggleError(input, invalid);
        if (invalid) valid = false;
      };
      const checkText = input => {
        const invalid = input.value.trim().length < 5;
        toggleError(input, invalid);
        if (invalid) valid = false;
      };

      imei.forEach(checkImei);
      text.forEach(checkText);
      window.afValidated = valid;
    });

    // Native equivalent of AjaxForm.initialize for form.ajax_form.
    repairForm.addEventListener('submit', async event => {
      event.preventDefault();
      if (window.afValidated === false) return;

      const form = event.currentTarget;
      const submitter = event.submitter;
      const params = new URLSearchParams(new FormData(form));
      params.append('pageId', '38');
      if (submitter?.name) params.append(submitter.name, submitter.value);
      const controls = [...form.querySelectorAll('input, textarea, select, button')];
      controls.forEach(control => { control.disabled = true; });

      try {
        const result = await ajaxPost('/assets/components/ajaxform/action.php', params);
        const goal = form.elements.event?.value;
        if (goal && typeof window.ym === 'function') window.ym(51616595, 'reachGoal', goal);
        if (typeof window.ym === 'function') window.ym(51616595, 'reachGoal', 'form_remont');
        if (typeof window.gtag === 'function') window.gtag('event', 'zayavka_remont', { event_category: 'form' });

        if (result && result.success) {
          const message = form.querySelector('.message');
          if (message) message.innerHTML = form.dataset.success || '';
          form.querySelectorAll('.error').forEach(el => el.classList.remove('error'));
          const fields = form.querySelector('.fields');
          if (fields) fields.style.display = 'none';
          openDialog(root.querySelector('#thanks'));
          form.reset();
        } else {
          feedback(form, (result && result.message) || 'Не удалось отправить заявку. Повторите попытку позже.');
          const errors = (result && result.data) || {};
          Object.keys(errors).forEach(key => {
            const name = key.replace(/"/g, '\\"');
            form.querySelectorAll(`[name="${name}"]`).forEach(el => el.classList.add('error'));
          });
        }
      } catch {
        feedback(form, 'Не удалось отправить заявку. Повторите попытку позже.');
      } finally {
        controls.forEach(control => { control.disabled = false; });
      }
    });
  }
  root.querySelector('#thanks [data-close-thanks]')?.addEventListener('click', () => closeDialog(root.querySelector('#thanks')));

  const device = root.querySelector('#remont .model_info');
  const deviceTemplate = device?.innerHTML || '';
  root.querySelector('#remont .newmodel')?.addEventListener('click', event => {
    event.preventDefault();
    if (!device || !deviceTemplate) return;
    const existing = [...device.querySelectorAll('input, textarea, select')];
    device.insertAdjacentHTML('beforeend', deviceTemplate);
    [...device.querySelectorAll('input, textarea, select')]
      .filter(field => !existing.includes(field))
      .forEach(field => {
        if (field.tagName === 'SELECT') field.selectedIndex = 0;
        else field.value = '';
      });
  });
  const scrollToSection = section => {
    const start = window.scrollY || window.pageYOffset;
    const end = section.getBoundingClientRect().top + start;
    const started = performance.now();
    const tick = now => {
      const progress = Math.min((now - started) / 370, 1);
      window.scrollTo(0, start + (end - start) * progress);
      if (progress < 1) requestAnimationFrame(tick);
    };
    requestAnimationFrame(tick);
  };
  root.querySelectorAll('#remont .nodogovor').forEach(link => link.addEventListener('click', event => {
    event.preventDefault();
    const section = root.querySelector(link.getAttribute('href'));
    if (!section) return;
    section.hidden = false;
    section.style.display = 'block';
    scrollToSection(section);
  }));
  root.querySelectorAll('.steps_dates a.time').forEach(link => link.addEventListener('click', event => {
    event.preventDefault();
    root.querySelectorAll('.steps_dates a.time').forEach(item => item.classList.remove('active'));
    link.classList.add('active');
    const date = root.querySelector('#step_form [name="date"]');
    if (date) date.value = link.dataset.date;
    const otherTime = root.querySelector('#step_form [name="time_not_found"]');
    if (otherTime) otherTime.checked = false;
  }));
  const steps = root.querySelector('.steps_form');
  if (steps) {
    let current = 0;
    const show = index => {
      current = index;
      const controls = steps.querySelector('#step_form > .buttons_container');
      if (controls) controls.style.display = index > 0 ? 'block' : 'none';
      steps.querySelectorAll('.step').forEach(el => {
        el.style.display = el.classList.contains(`step_${index}`) ? 'block' : 'none';
      });
      steps.querySelectorAll('.prev-step').forEach(el => el.hidden = index === 0);
      steps.querySelectorAll('.next-step').forEach(el => {
        const visible = el.tagName === 'BUTTON' ? index === 7 : index > 0 && index < 7;
        el.hidden = !visible;
        el.style.display = visible ? 'inline-block' : 'none';
      });
      const progress = steps.querySelector('.progress-bar');
      if (progress) progress.style.width = `${index / 7 * 100}%`;
    };
    steps.querySelector('.start-step')?.addEventListener('click', event => { event.preventDefault(); show(1); });
    steps.querySelector('.prev-step')?.addEventListener('click', event => { event.preventDefault(); show(Math.max(0, current - 1)); });
    const otherTime = steps.querySelector('[name="time_not_found"]');
    otherTime?.addEventListener('change', () => {
      if (!otherTime.checked) return;
      steps.querySelectorAll('.steps_dates a.time').forEach(link => link.classList.remove('active'));
      const date = steps.querySelector('[name="date"]');
      if (date) date.value = '';
    });
    steps.querySelector('.reset-step')?.addEventListener('click', event => {
      event.preventDefault();
      show(0);
    });
    steps.querySelectorAll('.next-step').forEach(button => button.addEventListener('click', event => {
      if (current >= 7) return;
      event.preventDefault();
      const input = steps.querySelector(`.step_${current} .required`);
      if (input && !input.value.trim()) { input.focus(); return; }
      show(current + 1);
    }));
    show(0);
  }
}
