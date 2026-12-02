---
name: client-journey-mapper
description: Map a photographer's client journey from a completed VSCO Workspace job into a branded, shareable visual report, with automated vs manual steps and ideas for a more high-touch experience. Use when asked to map, visualize, or audit a client journey, workflow, or client experience from a VSCO job.
---

# Client Journey Mapper

Turn one real, completed job in VSCO Workspace into a visual map of the whole client journey: every step from first inquiry to completed, what runs on its own, what the photographer does by hand, and where the experience could feel more high-touch. Styled with the photographer's own brand colors and fonts so they can share it in a webinar, a team training, or with other photographers.

## Before you start

- This skill needs the VSCO MCP connector. If its tools are not available, say so and stop. Do not guess at data.
- Read the user's saved preferences and brand notes first, if you have them (colors, fonts, tone, time format, punctuation rules). Apply them without asking again.
- Ask one question at a time. Keep every question short.

## Step 1: Pick the job type and the job

1. Ask what type of job to map (wedding, portrait session, mini session, headshots, and so on). If they are unsure, offer the job types that appear most often in their completed jobs.
2. List completed jobs of that type, newest first (`list_jobs` with `stage: "completed"`). Skip jobs that were handled by an associate or partner studio, and jobs that never went through the full workflow (very short lead-to-event gaps, no emails).
3. Offer the best two or three candidates with the booking date and event date, recommend the one with the longest complete history, and let the user choose. Use their pick.

## Step 2: Gather the whole journey

Use `get_job` for the job, then `execute` (read-only) to pull everything for that job in one or two calls. Project to compact fields and never return raw items.

Pull and page through (pageSize 100, `includeHidden: true`):
- Mail messages for the job (`listResourceMailMessage`): created date, kind (incoming or outgoing), send status, subject with placeholders trimmed, `itemReference`, and whether it bounced.
- Tasks and task lists (`listResourceTask`, `listResourceTaskList`): task name, task list name and stage, due date, completed date.
- Events (`listResourceEvent`): name, date, start time.
- Job expand for invoices, quotes, orders, and galleries (`getResourceJob` with `expand`). Use only names, statuses, and dates. Never use dollar amounts in the report.
- The job record: inquiry date, booking date, event date, completed date, lead source, workflow name, and custom fields (read them to understand the process, never to quote the client).

Build a dated timeline from all of it, and count emails, tasks, task lists, and events for the headline stats. Calculate the span from inquiry to completed in months.

## Step 3: Classify each step

The VSCO API does not expose the workflow template itself, so label steps from evidence, and say so in the report notes.

- **Automated:** outgoing emails with an `itemReference` such as a booking page, proposal, form, document, or invoice; tasks that say "Automated" in the name; reminder emails that arrive on a predictable schedule.
- **Drafted:** tasks that say "Drafts Email" or "Drafts Confirmation." The system prepares it, the photographer reviews and sends.
- **Manual:** other tasks, and outgoing emails with no `itemReference` that reply to a client.
- **Internal notifications:** incoming system messages (sale scheduled, edit due, and similar). Treat them as signals about a partner or design team workflow. Ask the user what sends them before calling them automations.

Be honest about uncertainty. If you cannot tell who a message went to, say so and ask the user to confirm.

## Step 4: Group into stages

Group the timeline into 8 to 12 stages that fit this job type. Common shape: inquiry, consult, proposal and booking, booking setup, welcome nurture, pre-event sessions, planning stretch, final stretch, event day, post-event delivery, products and fulfillment, completed. Combine or drop stages that do not apply.

For each stage: a short name, when it happens (relative timing like "Days 3 to 14" or "Last 5 weeks"), 2 to 5 things that run on their own, and 2 to 6 things done by hand. Group the stages into 3 or 4 named parts.

Also build an at-a-glance list of every automation: trigger, then what goes out.

## Step 5: Find the improvement ideas

Look for real gaps in the data, never generic advice. Check:
- Long stretches with no email to the client.
- Several emails on the same topic in a short window (timelines, reschedules).
- Reminders or tasks that only go to the photographer, with nothing to the client on key moments (the day before, event day).
- How long after the event the client first sees images or a sneak peek.
- Review requests that stayed as drafts.
- Whether anything is scheduled after completed (anniversary, print or wall art follow-up).
- Tasks left open that look conditional, and lead statuses that never moved.

Write 6 to 8 ideas. Each has: what happened (with real dates), and one concrete thing to try. Keep them kind and specific. If you could only see subject lines, say what you could not verify.

## Step 6: Get the brand

Ask once: "Do you want me to use your brand colors and fonts? Send your website link or tell me the colors and fonts." If they send a link, read it and pull the colors and fonts. If they send nothing, use a clean neutral look.

Rules for any palette:
- Use their brand colors as accents and tints. Keep text dark enough to pass 4.5:1 contrast on its background.
- Never put text on a mid-tone brand color. Use a pale tint of it for backgrounds, or put dark text on it only when the contrast passes.
- If they dislike dark tones, use a medium gray for headings and keep body text readable.
- Use their font throughout if it is on Google Fonts. Otherwise pick the closest match and say so.
- Use their business name as a small text header. Use their logo only if they upload it.

## Step 7: Build the report

Check which artifact types are available. If a Design type is available, build the report as a design page from it and follow its instructions. If not, build one self-contained HTML page.

Layout:
1. Header: business name, title (for example "The wedding client journey"), one-line intro, 4 stat tiles (months, emails, tasks, stages), and a legend (runs on its own, done by hand).
2. The journey: 3 to 4 named parts, each with a vertical timeline of numbered stage cards. Each card has the stage name, a timing tag, and two side-by-side boxes: "Runs on its own" (brand accent tint) and "Done by hand" (soft gray).
3. "Everything that runs on its own": the at-a-glance automation list.
4. "Four things to steal": the strongest takeaways from the journey.
5. "Make it even more high-touch": the improvement ideas from Step 5.
6. Footer with the business name and social handle.

Write in first person for the photographer ("what I do by hand") so they can share it as their own. Use short sentences and specific details. Use the time format the user prefers. Apply any punctuation preferences they have saved.

Make the page fluid, wrap to one column on phones, and make it taller than needed rather than clipped.

## Step 8: Privacy check before sharing

- Remove the clients' names, emails, addresses, venues, vendors, and any dollar amounts or order totals. Use "the couple" or "the client."
- Do not quote client emails or questionnaire answers.
- Keep the page private. Do not publish it publicly. Tell the user how to share it when they are ready.

## Step 9: Hand off

Give the link, then in a few lines say:
- Which job you used and how long the journey ran.
- That automated and manual labels come from evidence, not from the workflow settings, and should be checked against Settings > Workflow before presenting.
- Anything you could not verify.
- One next step: offer to run it for a different job type.

If the user edits the report afterward, read the current version first and keep their changes.

## Quality checks

- Every date and count comes from the data, never from memory.
- No invented steps. If something is not in the data, leave it out or mark it as not captured.
- No client names or amounts anywhere on the page.
- Text passes contrast on every background.
- The page reads well on a phone.