// Open with data-modal-target="#id" or data-toggle="modal" data-target="#id".
let activeModal = null;
let opener = null;
let previousOverflow = '';

const focusableSelector = 'a[href], button:not([disabled]), input:not([disabled]):not([type="hidden"]), textarea:not([disabled]), select:not([disabled]), [tabindex]:not([tabindex="-1"])';

function closeModal({ restoreFocus = true } = {}) {
  if (!activeModal) return;
  activeModal.hidden = true;
  activeModal.classList.remove('is-open');
  activeModal = null;
  document.body.style.overflow = previousOverflow;
  if (restoreFocus) opener?.focus();
  opener = null;
}

// Only one site modal can be open at a time.
export function closeAllModals() {
  closeModal();
}

window.SiteModal = { closeAll: closeAllModals };

function openModal(modal, trigger) {
  if (activeModal === modal) return;
  if (activeModal) closeModal({ restoreFocus: false });
  opener = trigger;
  previousOverflow = document.body.style.overflow;
  activeModal = modal;
  const page = modal.querySelector('.site-modal__form input[name="page"]');
  if (page) page.value = trigger.dataset.modalProduct || window.location.pathname;
  const status = modal.querySelector('.site-modal__status');
  if (status) status.textContent = '';
  modal.hidden = false;
  modal.classList.add('is-open');
  document.body.style.overflow = 'hidden';
  (modal.querySelector('[autofocus]') || modal.querySelector(focusableSelector) || modal).focus();
}

document.addEventListener('click', (event) => {
  const trigger = event.target.closest('[data-modal-target], [data-toggle="modal"][data-target]');
  if (trigger) {
    const id = trigger.getAttribute('data-modal-target') || trigger.getAttribute('data-target');
    const modal = id?.startsWith('#') ? document.getElementById(id.slice(1)) : null;
    if (modal?.matches('div.site-modal')) {
      event.preventDefault();
      openModal(modal, trigger);
      return;
    }
  }

  if (!activeModal) return;
  const closeButton = event.target.closest('[data-modal-dismiss], [data-dismiss="modal"]');
  if ((closeButton && activeModal.contains(closeButton)) || event.target === activeModal) closeModal();
});

document.addEventListener('keydown', (event) => {
  if (!activeModal) return;
  if (event.key === 'Escape') {
    event.preventDefault();
    closeModal();
  } else if (event.key === 'Tab') {
    const items = [...activeModal.querySelectorAll(focusableSelector)].filter(item => item.getClientRects().length);
    if (!items.length) {
      event.preventDefault();
      activeModal.focus();
      return;
    }
    const first = items[0];
    const last = items[items.length - 1];
    if (event.shiftKey && (document.activeElement === first || !activeModal.contains(document.activeElement))) {
      event.preventDefault();
      last.focus();
    } else if (!event.shiftKey && (document.activeElement === last || !activeModal.contains(document.activeElement))) {
      event.preventDefault();
      first.focus();
    }
  }
});

document.addEventListener('focusin', (event) => {
  if (activeModal && !activeModal.contains(event.target)) {
    (activeModal.querySelector(focusableSelector) || activeModal).focus();
  }
});

document.addEventListener('input', (event) => {
  const status = event.target.closest('.site-modal')?.querySelector('.site-modal__status');
  if (status) status.textContent = '';
});

// The static Vite preview has no request handler. Integrators can handle
// site-modal:submit and call preventDefault() to take over form submission.
document.addEventListener('submit', (event) => {
  const form = event.target;
  if (!form.matches('div.site-modal .site-modal__form')) return;
  event.preventDefault();
  const submission = new CustomEvent('site-modal:submit', {
    bubbles: true,
    cancelable: true,
    detail: { form, data: new FormData(form) },
  });
  if (!form.dispatchEvent(submission)) return;
  const status = form.querySelector('.site-modal__status');
  if (status) status.textContent = 'Отправка пока недоступна. Пожалуйста, свяжитесь с нами по телефону.';
});
