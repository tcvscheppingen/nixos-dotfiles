// Adds aurora.css to every page and frame as a user stylesheet. Unlike a
// content script's CSS, a user stylesheet's !important beats the site's own
// !important rules, inline styles included.
chrome.webNavigation.onCommitted.addListener(({ tabId, frameId }) => {
  chrome.scripting
    .insertCSS({ target: { tabId, frameIds: [frameId] }, files: ["aurora.css"], origin: "USER" })
    .catch(() => {}); // pages extensions can't touch, like brave://settings
});
