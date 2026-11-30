(() => {
  "use strict";

  const WIDGET_SELECTOR = ".cf-turnstile";
  const IFRAME_SELECTOR = [
    'iframe[src*="challenges.cloudflare.com/turnstile"]',
    'iframe[src*="challenges.cloudflare.com/cdn-cgi/challenge-platform"]',
  ].join(",");
  const TOKEN_SELECTOR =
    'input[name="cf-turnstile-response"], textarea[name="cf-turnstile-response"]';
  const HOST_ID = "captcha-helper-turnstile-status";

  let host = null;
  let shadow = null;
  let dismissed = false;
  let lastState = "hidden";

  function getWidget() {
    return document.querySelector(WIDGET_SELECTOR) || document.querySelector(IFRAME_SELECTOR);
  }

  function getToken() {
    const field = document.querySelector(TOKEN_SELECTOR);
    return field?.value?.trim() || "";
  }

  function ensurePanel() {
    if (host?.isConnected) return;

    host = document.createElement("div");
    host.id = HOST_ID;
    host.style.cssText =
      "position:fixed;inset:0;z-index:2147483647;pointer-events:none;" +
      "font-family:-apple-system,BlinkMacSystemFont,Segoe UI,sans-serif;";
    shadow = host.attachShadow({ mode: "closed" });
    document.documentElement.appendChild(host);

    const style = document.createElement("style");
    style.textContent = `
      .panel {
        position: fixed;
        top: 16px;
        right: 16px;
        width: min(360px, calc(100vw - 32px));
        box-sizing: border-box;
        padding: 14px 16px;
        color: #172033;
        background: #ffffff;
        border: 1px solid #d8deea;
        border-radius: 12px;
        box-shadow: 0 8px 28px rgba(18, 32, 56, .18);
        pointer-events: auto;
        font-size: 14px;
        line-height: 1.45;
      }
      .title { font-weight: 700; margin-bottom: 6px; }
      .message { color: #465267; }
      .verified { color: #137333; }
      .actions { display: flex; gap: 8px; margin-top: 12px; }
      button {
        border: 0;
        border-radius: 7px;
        padding: 7px 10px;
        color: #fff;
        background: #2864dc;
        cursor: pointer;
        font: inherit;
      }
      button.secondary { color: #465267; background: #edf1f7; }
    `;
    shadow.appendChild(style);
  }

  function render(state, widget) {
    if (state === "hidden") {
      host?.remove();
      host = null;
      shadow = null;
      return;
    }

    ensurePanel();
    if (state === lastState && shadow.querySelector(".panel")) return;
    lastState = state;

    const panel = document.createElement("div");
    panel.className = "panel";

    const title = document.createElement("div");
    title.className = "title";
    title.textContent = state === "verified" ? "Turnstile đã xác minh" : "Turnstile được phát hiện";

    const message = document.createElement("div");
    message.className = `message${state === "verified" ? " verified" : ""}`;
    message.textContent =
      state === "verified"
        ? "Token đã xuất hiện trong trang. Extension chỉ theo dõi cục bộ và không gửi token đi đâu."
        : "Hãy hoàn tất xác minh Cloudflare Turnstile thủ công trên trang này.";

    const actions = document.createElement("div");
    actions.className = "actions";

    if (state === "detected" && widget) {
      const focusButton = document.createElement("button");
      focusButton.textContent = "Đến widget";
      focusButton.addEventListener("click", () =>
        widget.scrollIntoView({ behavior: "smooth", block: "center" }),
      );
      actions.appendChild(focusButton);
    }

    const dismissButton = document.createElement("button");
    dismissButton.className = "secondary";
    dismissButton.textContent = "Ẩn";
    dismissButton.addEventListener("click", () => {
      dismissed = true;
      host?.remove();
      host = null;
      shadow = null;
    });
    actions.appendChild(dismissButton);

    panel.append(title, message, actions);
    shadow.appendChild(panel);
  }

  function update() {
    const widget = getWidget();
    const token = getToken();
    if (!widget && !token) {
      lastState = "hidden";
      host?.remove();
      host = null;
      shadow = null;
      return;
    }
    if (dismissed && !token) return;
    dismissed = false;
    render(token ? "verified" : "detected", widget);
  }

  const observer = new MutationObserver(update);
  observer.observe(document.documentElement, { childList: true, subtree: true, attributes: true });
  window.setInterval(update, 500);
  update();
})();
