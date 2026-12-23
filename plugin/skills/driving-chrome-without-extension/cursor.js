// Injected into Claude's own Chrome tab by chrome.sh before every command. Idempotent.
// 1. Keeps "🤖 Claude · " in front of the tab title, so the person can tell Claude's tabs from theirs.
// 2. Draws a visible pointer that glides to each element before Claude clicks or types (demo-friendly).
//    It is drawn ON the page (pointer-events: none); the person's real mouse is never moved.
try { (function () {
  var PREFIX = "🤖 Claude · ";
  if (!document.title.startsWith(PREFIX)) document.title = PREFIX + document.title;
  if (window.__claude) return "ready";

  setInterval(function () {
    if (!document.title.startsWith(PREFIX)) document.title = PREFIX + document.title;
  }, 1000);

  var cur = document.createElement("div");
  cur.id = "__claude_cursor";
  // Built with createElementNS, not innerHTML: sites with Trusted Types (YouTube, Google) throw on innerHTML.
  var NS = "http://www.w3.org/2000/svg";
  var svg = document.createElementNS(NS, "svg");
  svg.setAttribute("width", "28"); svg.setAttribute("height", "28"); svg.setAttribute("viewBox", "0 0 24 24");
  var path = document.createElementNS(NS, "path");
  path.setAttribute("d", "M3 2l7 19 2.5-7.5L20 11z"); path.setAttribute("fill", "#ff4d00");
  path.setAttribute("stroke", "#fff"); path.setAttribute("stroke-width", "1.5");
  svg.appendChild(path); cur.appendChild(svg);
  cur.style.cssText =
    "position:fixed;left:40px;top:40px;z-index:2147483647;pointer-events:none;transition:left .7s ease,top .7s ease;filter:drop-shadow(0 2px 3px rgba(0,0,0,.4))";
  document.documentElement.appendChild(cur);

  function ripple(x, y) {
    var r = document.createElement("div");
    r.style.cssText =
      "position:fixed;left:" + (x - 18) + "px;top:" + (y - 18) + "px;width:36px;height:36px;border-radius:50%;border:3px solid #ff4d00;z-index:2147483646;pointer-events:none;transition:transform .45s ease,opacity .45s ease";
    document.documentElement.appendChild(r);
    requestAnimationFrame(function () { r.style.transform = "scale(1.8)"; r.style.opacity = "0"; });
    setTimeout(function () { r.remove(); }, 500);
  }

  // Find by CSS selector, or by visible text when `text` is given (first visible match).
  function find(sel, text) {
    var els = Array.prototype.slice.call(document.querySelectorAll(sel || "a,button,[role=button],input,textarea,select,[onclick]"));
    els = els.filter(function (e) { return e.offsetParent !== null || e.getClientRects().length; });
    if (text) {
      var t = text.toLowerCase();
      els = els.filter(function (e) { return (e.innerText || e.value || e.getAttribute("aria-label") || "").toLowerCase().indexOf(t) >= 0; });
    }
    return els[0] || null;
  }

  function point(el) {
    el.scrollIntoView({ block: "center", behavior: "smooth" });
    return new Promise(function (res) {
      setTimeout(function () {
        var b = el.getBoundingClientRect();
        var x = b.left + Math.min(b.width / 2, 40), y = b.top + Math.min(b.height / 2, 20);
        cur.style.left = x + "px"; cur.style.top = y + "px";
        setTimeout(function () { res({ x: x, y: y }); }, 750);
      }, 350);
    });
  }

  window.__claude = {
    // Returns immediately; the move + click finish ~1.2 s later (chrome.sh waits).
    click: function (sel, text) {
      var el = find(sel, text);
      if (!el) return "NOT FOUND: " + (sel || "") + (text ? " / " + text : "");
      point(el).then(function (p) { ripple(p.x, p.y); el.click(); });
      return "clicking: " + ((el.innerText || el.value || el.getAttribute("aria-label") || el.tagName) + "").trim().slice(0, 80);
    },
    type: function (sel, value) {
      var el = find(sel);
      if (!el) return "NOT FOUND: " + sel;
      if (el.tagName !== "INPUT" && el.tagName !== "TEXTAREA") return "CAN'T TYPE HERE: " + sel + " is not a text box";
      point(el).then(function (p) {
        ripple(p.x, p.y); el.focus();
        // React/controlled inputs ignore a plain .value set; use the native setter + input event.
        var proto = el.tagName === "TEXTAREA" ? HTMLTextAreaElement.prototype : HTMLInputElement.prototype;
        Object.getOwnPropertyDescriptor(proto, "value").set.call(el, value);
        el.dispatchEvent(new Event("input", { bubbles: true }));
        el.dispatchEvent(new Event("change", { bubbles: true }));
      });
      return "typing into: " + sel;
    },
    point: function (sel, text) { var el = find(sel, text); if (!el) return "NOT FOUND"; point(el); return "pointing"; },
  };
  return "installed";
})(); } catch (e) { window.__claude_setup_error = String(e); }
