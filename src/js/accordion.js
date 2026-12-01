/**
 * Universal accordion.
 *
 * Expected markup:
 *   <div data-accordion>
 *     <div data-accordion-item>
 *       <button type="button" data-accordion-trigger>Question</button>
 *       <div data-accordion-panel hidden>Answer</div>
 *     </div>
 *   </div>
 *
 * Root options:
 *   data-accordion-single      only one panel open at a time
 *   data-accordion-open-first  open the first item on init
 *
 * Item option:
 *   data-accordion-open        open this item on init
 *
 * Any value other than "false" enables an option. Works with any class names,
 * supports multiple independent instances and dynamically added markup
 * (call window.initAccordions(scope) after inserting nodes).
 */
(() => {
  "use strict";

  const ROOT = "[data-accordion]";
  const ITEM = "[data-accordion-item]";
  const TRIGGER = "[data-accordion-trigger]";
  const PANEL = "[data-accordion-panel]";
  let uid = 0;

  const enabled = (element, attribute) =>
    element.hasAttribute(attribute) && element.getAttribute(attribute) !== "false";

  const setOpen = (item, open) => {
    const trigger = item.querySelector(TRIGGER);
    const panel = item.querySelector(PANEL);
    if (!trigger || !panel || trigger.closest(ITEM) !== item || panel.closest(ITEM) !== item) return;

    panel.hidden = !open;
    trigger.setAttribute("aria-expanded", String(open));
    item.classList.toggle("is-open", open);
  };

  const init = (root) => {
    if (root.dataset.accordionReady === "true") return;
    root.dataset.accordionReady = "true";

    // Ignore nested accordions: they are initialised by their own root.
    const items = [...root.querySelectorAll(ITEM)].filter((item) => item.closest(ROOT) === root);
    if (!items.length) return;

    const single = enabled(root, "data-accordion-single");

    items.forEach((item, index) => {
      const trigger = item.querySelector(TRIGGER);
      const panel = item.querySelector(PANEL);
      if (!trigger || !panel || trigger.closest(ITEM) !== item || panel.closest(ITEM) !== item) return;

      if (!panel.id) panel.id = `accordion-panel-${++uid}`;
      if (!trigger.id) trigger.id = `accordion-trigger-${++uid}`;
      panel.setAttribute("role", "region");
      panel.setAttribute("aria-labelledby", trigger.id);
      trigger.setAttribute("aria-controls", panel.id);

      if (trigger.tagName !== "BUTTON") {
        if (trigger.tagName !== "A") trigger.setAttribute("role", "button");
        if (!trigger.hasAttribute("tabindex")) trigger.tabIndex = 0;
      }

      const toggle = () => {
        const open = trigger.getAttribute("aria-expanded") !== "true";
        if (single && open) items.forEach((other) => other !== item && setOpen(other, false));
        setOpen(item, open);
      };

      trigger.addEventListener("click", toggle);
      if (trigger.tagName !== "BUTTON") {
        trigger.addEventListener("keydown", (event) => {
          if (event.key === "Enter" || event.key === " " || event.key === "Spacebar") {
            event.preventDefault();
            toggle();
          }
        });
      }

      const initiallyOpen =
        enabled(item, "data-accordion-open") ||
        (index === 0 && enabled(root, "data-accordion-open-first"));
      setOpen(item, initiallyOpen);
    });
  };

  const initAccordions = (scope = document) => {
    const roots = [];
    if (scope instanceof Element && scope.matches(ROOT)) roots.push(scope);
    roots.push(...scope.querySelectorAll(ROOT));
    roots.forEach(init);
  };

  window.initAccordions = initAccordions;

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", () => initAccordions());
  } else {
    initAccordions();
  }
})();
