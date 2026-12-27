# Brief: Nebro (farming help for Egypt: AI engineer chat, fertiliser formula check, products, market prices, weather)

Read AGENT_BRIEF.md first: its tools, rules and final report all apply, except its budget
(yours is about 45 actions) and your goal in personas.json. Your goal is your row below, played
as your persona. The app is in Arabic on an Arabic phone and in English on every other phone;
English on a phone in a third language is expected, not a bug.

## This is a live service

- Sign in only with the account in `test_account.md`. Other testers use the same account at the
  same time, so chats, crops or profile values that change by themselves are not bugs.
- Wrong phone numbers: only ones that cannot exist, such as `123` or letters. Never a complete number.
- Orders, quote requests, manufacturing requests and account deletion are switched off in this
  copy. Do not press their last button. If one is pressed, the error is expected, not a bug.
- If a robot check (Cloudflare) appears, do not try to pass it: take a screenshot, report it, continue as a guest.
- Chat and formula answers cost money and can take over two minutes: wait with `sleep 20` between
  looks. At most 3 chat messages and 2 formula checks, and only if your row says so.
- Ask only simple farming questions. Never type personal data. Do not judge whether farming advice
  is correct, but report an answer that is empty, broken, in the wrong language or cut off.
- Never sign out of all devices. Only the persona told to edit the profile edits it, then puts every
  old value back.

## Your part

First pass the welcome screens. "Sign in" below means with the test account.

| Persona | Cover |
|---|---|
| anna | Read every welcome screen. Continue as a guest: open all five tabs, weather (change the governorate), market prices, and what a guest sees in the engineer, formula and account tabs. Then the sign-in page: empty and impossible numbers, privacy links. Then sign in. |
| malik | Sign in. Products: search, no-result search, categories, filters, product page, gallery, favourite, add to and remove from the cart, the quote sheet and the cart up to, not including, the last button. |
| layla | In Arabic: welcome screens, sign in, every tab, one product, market prices, weather, settings. Check mirrored layout, arrows, Arabic digits, dates, prices, and any English left behind. |
| grace | Sign in. Open every tab, one product, the cart, market prices, weather, account, settings, orders and the privacy policy: every text readable, every button reachable at this text size. |
| mehmet | Sign-in code screen: one wrong code, then the right one. Formula check with zero, very large and valid values and an extra nutrient (2 checks). Profile edit: odd and very long text, save, then put the old values back. |
| kenji | Sign in. Engineer chat: consent screen, 3 messages (one very long), leave the app during an answer and come back, history, a new chat, the report sheet up to, not including, sending. |
| felipe | Sign in. Settings: theme, language to Arabic and back, privacy. Account, orders (current, past, custom), privacy policy, the delete-account page up to, not including, its button. Then sign out and see where you land. |
| clara | As a guest: every welcome screen, all tabs, one product, weather, market prices. Then sign in: is anything hidden by the keyboard on the phone number, code and search fields? |
| amira | In Arabic: welcome screens, sign in, every tab, one product, one chat message, one formula check, settings. Check mirrored layout, the tab bar, digits, dates and prices. |
| sven | Sign in. Open every tab, one product, the cart, weather, market prices, account and settings: every text readable, every button reachable at this text size. |
| noah | Sign in. Engineer chat: 2 messages, leave during an answer and come back, history. Then one formula check and its result page. |
| yuki | Sign in. Dark mode everywhere: products, filters, quote sheet and cart up to, not including, the last button, account, orders, settings (theme, language), privacy policy. |

In `report.md`, end with two lists: the screens you opened, and the parts of your row you did not reach and why.
