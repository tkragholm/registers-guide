// Long code blocks start folded to their first lines, with a button under them
// that shows the rest. tools/components.lua writes the line count into
// data-lines. Without this script every block shows in full, and print
// styles in assets/components.scss unfold any folded block.
(function () {
  var LIMIT = 40;

  function unfold(box) {
    box.classList.remove("rg-folded");
    var button = box.querySelector(":scope > .rg-code-more");
    if (button) button.remove();
  }

  function init() {
    document.querySelectorAll(".rg-code[data-lines]").forEach(function (box) {
      var n = parseInt(box.getAttribute("data-lines"), 10);
      if (!(n > LIMIT)) return;
      box.classList.add("rg-folded");
      var button = document.createElement("button");
      button.type = "button";
      button.className = "rg-code-more";
      button.textContent = "Show all " + n + " lines";
      button.addEventListener("click", function () {
        unfold(box);
        var pre = box.querySelector("pre");
        if (pre) {
          if (!pre.hasAttribute("tabindex")) pre.setAttribute("tabindex", "-1");
          pre.focus({ preventScroll: true });
        }
      });
      box.appendChild(button);
    });
    revealTarget();
  }

  // A link to a line or anchor inside a folded block unfolds it.
  function revealTarget() {
    if (!location.hash) return;
    var el;
    try { el = document.getElementById(decodeURIComponent(location.hash.slice(1))); }
    catch (e) { return; }
    var box = el && el.closest ? el.closest(".rg-code.rg-folded") : null;
    if (box) unfold(box);
  }

  window.addEventListener("hashchange", revealTarget);
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
