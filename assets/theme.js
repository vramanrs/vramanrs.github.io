// Apply the saved theme before the first paint, including in the local preview.
(() => {
  const root = document.documentElement;
  const system = window.matchMedia("(prefers-color-scheme: dark)");
  const key = "raman-theme";
  let choice;
  try {
    const saved = localStorage.getItem(key);
    if (saved === "light" || saved === "dark") choice = saved;
  } catch {
    // Some browsers disable storage for local files.
  }

  function applyTheme() {
    root.dataset.theme = choice || (system.matches ? "dark" : "light");
    const toggle = document.getElementById("theme-toggle");
    if (!toggle) return;
    const next = root.dataset.theme === "dark" ? "light" : "dark";
    toggle.title = "Switch to " + next + " mode";
    toggle.setAttribute("aria-label", toggle.title);
  }

  applyTheme();
  document.addEventListener("DOMContentLoaded", () => {
    const toggle = document.getElementById("theme-toggle");
    applyTheme();
    toggle.hidden = false;
    toggle.addEventListener("click", () => {
      choice = root.dataset.theme === "dark" ? "light" : "dark";
      applyTheme();
      try {
        localStorage.setItem(key, choice);
      } catch {
        // The switch still works for the current visit.
      }
    });
    system.addEventListener("change", applyTheme);
  });
})();
