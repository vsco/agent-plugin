---
name: client-testimonial-finder
description: Find real client praise hidden in a photographer's VSCO Workspace inbox and turn it into a branded, private testimonial page with copy buttons and a dismiss tracker. Use when asked to find, collect, or pull client testimonials, reviews, or praise from VSCO email.
---

# Client Testimonial Finder

Clients often email thank-yous right after the wedding or session instead of posting a public review. This skill digs those emails out of VSCO Workspace, picks the strongest lines, and puts them on a private page the photographer can copy from. Each quote is word for word. Nothing is invented.

## Before you start

- This skill needs the VSCO MCP connector. If its tools are not available, say so and stop. Do not guess at data.
- Read the photographer's saved preferences and brand notes first, if you have them (colors, fonts, tone, punctuation rules, where testimonials will be used). Apply them without asking again.
- Ask one question at a time. Keep questions short.
- Never write, polish, merge, or paraphrase a testimonial. Never invent a client name, number, or result. If a quote is trimmed, say so on its card.

## Step 1: Ask where the quotes will be used

Ask once: "Where will these testimonials go? (website, social posts, sales emails, somewhere else)" Use the answer in the page intro and in the reminders. If they say website and social only, say that on the page.

## Step 2: Pick the scope

Default scope is incoming mail on completed and fulfillment jobs, newest first. Offer to narrow by job type (use the account's own Job Types list, never a hardcoded list) or by date range if they only want recent praise. The mail list cannot filter by either, so stop paging once a row's `when` is older than the start date, and check job type only for the candidates you keep. If they give a list of already-used or dismissed quotes from an earlier scan, load it now and skip anything that matches.

## Step 3: Scan the inbox

Use `execute` (read-only) with `workspace.listResourceMailMessage`. Keep each call small, because large scans get throttled and time out.

- Put the filters under `query`: `kind: "Incoming"`, `jobStage` (for example `["completed", "fulfillment"]`), `pageSize: 100`, `sortBy: "when desc"`.
- Run about 30 to 45 pages per `execute` call, concurrency of 5 or lower, with retry and backoff. State does not persist between calls, so return compact results from each chunk and keep your own running list.
- List rows only carry a short `snippet`. Score the snippets first with a praise pattern (love, loved, amazing, stunning, gorgeous, beautiful, incredible, obsessed, blown away, perfect, grateful, thank you for capturing, highly recommend, pleasure to work with, worth every penny).
- For the top candidates in each chunk (cap around 45 to 70), fetch the full message with `workspace.getResourceMailMessage({ id })` and read `bodyText`. Cut quoted replies and signatures before scoring again.
- Pull the praise sentences out of the body. Keep the exact wording.

Skip these senders and messages:
- The photographer's own team and studio addresses, and design team or lab notifications
- Payment, invoice, and booking platform emails
- Booth, vendor invoice, and automated system messages
- Public review notification emails (WeddingWire, The Knot, Google). Those are already public.
- Messages that are only "thanks" with no real praise, congratulations, or logistics

Keep vendor praise (a planner, florist, or hair stylist saying nice things) but mark it as Vendor so it is shown separately.

Tell the photographer plainly if parts of the history could not be scanned, for example pages that returned errors, and how far back the scan reached.

## Step 4: Curate

Pick the strongest 15 to 25 quotes, not everything that matched. Prefer quotes that:
- Name a specific feeling or moment (crying at sneak peeks, stress free day, quality of the album)
- Mention the experience or the photographer, not only the photos
- Work as a standalone line with no context

For each one keep:
- The exact quote (if you cut a middle section or fix capitalization, note it on the card)
- First name and last initial from the sender name, or the vendor business name. Say that the sender may not be the client.
- Month and year
- Job type if known (look up the job's type name from the message's job id when you need it, otherwise leave it as Session or unknown)
- A theme tag: Photos, Sneak peeks, Albums and prints, Experience, Portraits, Vendors and referrals
- Anything to remove before use (names of other people, venue names, dollar amounts)

Never include dollar amounts. Remove other people's names or flag them.

## Step 5: Get the brand

Ask once: "Do you want me to use your brand colors and fonts? Send your website link or tell me the colors and fonts." If they send a link, read it and pull the colors and fonts. If they send nothing, use a clean neutral look.

Rules for any palette:
- Brand colors are accents and pale tints. Keep text dark enough to pass 4.5:1 contrast on its background.
- Never put text on a mid-tone brand color. Use a pale tint or dark text that passes.
- Use their font throughout if it is on Google Fonts. Otherwise pick the closest match and say so.
- Use their business name as a small text header.

## Step 6: Build the page

Build one self-contained HTML page and publish it as a private artifact. Check which artifact types are available first. A hand-built HTML page is right here because it needs buttons and saved state. If the client cannot publish artifacts, give the page as a single HTML file the photographer can open in a browser.

Page contents:
1. Small business name header, a title like "Client testimonials from my inbox", and a one-line intro that says these are real, word for word, and where they can be used.
2. Category tabs with live counts (All plus each theme).
3. One card per quote: the quote in italics, name, job type, month and year, theme tag, an optional "Note:" line for edits or things to remove, a **Copy quote** button, and a **Dismiss** button.
4. A small footer saying how many messages were scanned, how the quotes were chosen, and what could be missed (oldest emails, mid-thread praise, pages that failed to load).

Dismiss behavior:
- Dismiss hides the card and removes it from the tab counts, so only new, unreviewed quotes remain.
- A **Show dismissed (n)** link switches to a dismissed-only view. Each card there has **Restore**.
- In that view, a **Copy dismissed list** button copies each dismissed quote's name, date, and first few words.
- Save dismissals in localStorage keyed by name, date, and the first 30 characters of the quote. Wrap reads and writes in try/catch. Say that dismissals stay on this device only.
- Show "All caught up. Nothing new to review here." when nothing is left.

Do not put a permission checkbox or a long "how this works" box on the page. Keep the page clean. Keep the permission reminder in your chat reply instead.

Make the page fluid, one column on phones, with visible focus outlines and reduced-motion support.

## Step 7: Hand off

Give the link, then say in a few lines:
- How many quotes you found, and the best two or three themes.
- To ask the client before posting, because these were private emails. Never alter the wording.
- That names are first name plus last initial and the sender may not be the client, so double check.
- What you could not scan or verify.
- That dismissals live in their browser, so for the next scan they can paste the copied dismissed list and you will skip those quotes.

Offer one next step: write a caption and a Reel overlay for the top three quotes once the clients say yes. Use their saved voice rules.

## Privacy and quality checks

- Every quote matches the source email word for word, apart from noted trims.
- No client emails, phone numbers, addresses, or dollar amounts on the page.
- Public review emails are excluded.
- The page stays private. Tell them how to share it when they are ready.
- Text passes contrast on every background and the page reads well on a phone.