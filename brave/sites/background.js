// Adds the aurora stylesheets to pages as user stylesheets. Unlike a content
// script's CSS, a user stylesheet's !important beats the site's own
// !important rules, inline styles included.
//
// Each site is in one of three modes. full: base.css and colours.css. light:
// only base.css, for web apps that colour their own controls. off: nothing.
// Alt+Shift+D or the toolbar button moves the current site to the next mode.
const LIGHT = ["web.whatsapp.com", "app.tuta.com", "mail.tutanota.com"];
const FILES = { full: ["base.css", "colours.css"], light: ["base.css"], off: [] };
const NEXT = { full: "light", light: "off", off: "full" };

async function modeOf(url) {
  let host;
  try { host = new URL(url).hostname; } catch { return "off"; }
  const { modes = {} } = await chrome.storage.local.get("modes");
  return modes[host] ?? (LIGHT.includes(host) ? "light" : "full");
}

async function style(target, url) {
  const files = FILES[await modeOf(url)];
  if (files.length === 0) return;
  await chrome.scripting
    .insertCSS({ target, files, origin: "USER" })
    .catch(() => {}); // pages extensions can't touch, like brave://settings
}

chrome.webNavigation.onCommitted.addListener(async ({ tabId, frameId, url }) => {
  // A frame gets the mode of the page it's on
  const pageUrl = frameId === 0 ? url : (await chrome.tabs.get(tabId).catch(() => ({}))).url;
  style({ tabId, frameIds: [frameId] }, pageUrl);
});

// The first tabs can load before this script runs when Brave starts
async function styleOpenTabs() {
  for (const tab of await chrome.tabs.query({})) {
    style({ tabId: tab.id, allFrames: true }, tab.url);
  }
}
chrome.runtime.onStartup.addListener(styleOpenTabs);
chrome.runtime.onInstalled.addListener(styleOpenTabs);

async function nextMode(tab) {
  const { modes = {} } = await chrome.storage.local.get("modes");
  modes[new URL(tab.url).hostname] = NEXT[await modeOf(tab.url)];
  await chrome.storage.local.set({ modes });
  chrome.tabs.reload(tab.id);
}
chrome.action.onClicked.addListener(nextMode);
chrome.commands.onCommand.addListener((command, tab) => {
  if (command === "next-mode") nextMode(tab);
});
