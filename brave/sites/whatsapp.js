// Recolours WhatsApp's colour variables, by value: most names are hashes.
(() => {
  if (window.auroraWhatsApp) return;
  window.auroraWhatsApp = true;

  const AURORA = {
    "#0A0A0A": "#0a1524", "#080809": "#0a1524", "#0B141A": "#0d1b2e",
    "#111B21": "#0d1b2e", "#161717": "#0d1b2e",
    "#1D1F1F": "#142640", "#182229": "#142640", "#1C2B33": "#142640",
    "#242626": "#1b3454", "#222E35": "#1b3454",
    "#3B4A54": "#28496c", "#465A69": "#28496c",
    "#144D37": "#1d4e5c", "#103529": "#163f4a",
    "#21C063": "#3daeb1", "#25D366": "#3daeb1", "#00A884": "#3daeb1",
    "#008069": "#2b8a8d", "#53BDEB": "#8fb8e0",
    "#FFFFFF": "#eef3fb", "#FAFAFA": "#cbd6ea", "#E9EDEF": "#eef3fb",
    "#AEBAC1": "#b4c2da", "#8696A0": "#9aabc9", "#757778": "#6f84a8",
    "#54656F": "#4b6385",
  };
  // For variables holding "r, g, b"
  const triplet = (hex) => [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16)).join(", ");
  const AURORA_RGB = Object.fromEntries(
    Object.entries(AURORA).map(([from, to]) => [triplet(from), triplet(to)]));

  const style = document.createElement("style");
  document.documentElement.append(style);

  function recolour() {
    style.textContent = "";
    const rules = new Map();
    for (const el of [document.documentElement, document.body]) {
      const computed = getComputedStyle(el);
      for (const name of computed) {
        if (!name.startsWith("--")) continue;
        const value = computed.getPropertyValue(name).trim();
        const to = AURORA[value.toUpperCase()] ?? AURORA_RGB[value];
        if (to) rules.set(name, to);
      }
    }
    style.textContent = `:root, body { ${[...rules].map(([n, v]) => `${n}: ${v} !important;`).join(" ")} }`;
  }

  let pending;
  const later = () => { clearTimeout(pending); pending = setTimeout(recolour, 300); };
  new MutationObserver(later).observe(document.head, { childList: true });
  new MutationObserver(later).observe(document.body, { attributes: true, attributeFilter: ["class"] });
  recolour();
})();
