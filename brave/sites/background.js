const PALETTES = { "web.whatsapp.com": "whatsapp.js" };
const LIGHT = ["app.tuta.com", "mail.tutanota.com"];
const NEXT = { full: "light", light: "off", off: "full" };

function hostOf(url) {
  try { return new URL(url).hostname; } catch { return ""; }
}

async function modeOf(url) {
  const host = hostOf(url);
  if (!host) return "off";
  const { modes = {} } = await chrome.storage.local.get("modes");
  return modes[host] ?? (LIGHT.includes(host) ? "light" : "full");
}

async function style(target, url) {
  const mode = await modeOf(url);
  if (mode === "off") return;
  const palette = PALETTES[hostOf(url)];
  const files = mode === "full" && !palette ? ["base.css", "colours.css"] : ["base.css"];
  // A user stylesheet's !important beats the site's
  chrome.scripting.insertCSS({ target, files, origin: "USER" }).catch(() => {});
  if (mode === "full" && palette) {
    chrome.scripting.executeScript({ target, files: [palette] }).catch(() => {});
  }
}

async function showMode(tabId, url) {
  const mode = await modeOf(url);
  chrome.action.setBadgeText({ tabId, text: mode === "full" ? "" : mode === "light" ? "lite" : "off" });
  chrome.action.setTitle({ tabId, title: `Aurora: ${mode} on this site. Alt+Shift+D: ${NEXT[mode]}` });
}

chrome.webNavigation.onCommitted.addListener(async ({ tabId, frameId, url }) => {
  if (frameId === 0) showMode(tabId, url);
  const pageUrl = frameId === 0 ? url : (await chrome.tabs.get(tabId).catch(() => ({}))).url;
  style({ tabId, frameIds: [frameId] }, pageUrl);
});

// Tabs that loaded before this script started
async function styleOpenTabs() {
  for (const tab of await chrome.tabs.query({})) {
    showMode(tab.id, tab.url);
    style({ tabId: tab.id, allFrames: true }, tab.url);
  }
}
chrome.runtime.onStartup.addListener(styleOpenTabs);
chrome.runtime.onInstalled.addListener(styleOpenTabs);

async function nextMode(tab) {
  const { modes = {} } = await chrome.storage.local.get("modes");
  modes[hostOf(tab.url)] = NEXT[await modeOf(tab.url)];
  await chrome.storage.local.set({ modes });
  chrome.tabs.reload(tab.id);
}
chrome.action.onClicked.addListener(nextMode);
chrome.commands.onCommand.addListener((command, tab) => {
  if (command === "next-mode") nextMode(tab);
});
