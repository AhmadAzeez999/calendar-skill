# Recommendation Rules

When analyzing a user's calendar, evaluate the following categories and surface the most relevant 2-4 insights. Do not overwhelm the user — prioritize what's most actionable.

---

## Priority Order

Evaluate in this order and include the highest-priority findings:

1. **Conflicts** (always show if found)
2. **Workload warnings** (show for heavy or unusual days)
3. **Free time opportunities** (show the best gap)
4. **Prep & follow-ups** (show for important meetings)

---

## 1. Conflicts & Scheduling Issues

Flag with 🔴

**Detect:**
- Two or more events overlapping in time
- Back-to-back meetings with no buffer (less than 5 minutes between end and start)
- Events that span an unusually long time (3+ hours) without breaks

**Action:**
- Name the conflicting events and times
- Suggest rescheduling the less important one
- For back-to-back meetings, suggest adding a 10-15 minute buffer

---

## 2. Workload Balance

Flag with ⚠️

**Thresholds:**
- **Heavy day**: 4 or more meetings in a single day
- **No breaks**: All gaps between events are less than 30 minutes
- **Long day**: Events span more than 10 hours (e.g., 7 AM to 6 PM)
- **Empty day**: Zero events — highlight as an opportunity

**Action:**
- For heavy days: suggest declining or moving the least important meeting
- For no breaks: suggest blocking 30 minutes for lunch or rest
- For empty days: suggest using it for deep work, planning, or personal tasks

---

## 3. Free Time Opportunities

Flag with 🟢

**Detect:**
- Gaps of 30 minutes or more between events
- Morning time before the first event (if first event is after 10 AM)
- Afternoon/evening time after the last event (if last event ends before 3 PM)

**Suggestions by gap length:**
- **30-60 min**: Quick task, email catch-up, short walk
- **1-2 hours**: Deep work session, focused project time
- **2+ hours**: Major project work, creative work, learning
- **Half day or more**: Strategic planning, side project, personal time

---

## 4. Prep & Follow-ups

Flag with 🔔

**Detect meetings that likely need preparation:**
- Meetings with "review", "presentation", "demo", "pitch", "interview" in the title
- Meetings with 3+ attendees (likely requires an agenda)
- Recurring meetings (weekly standups, 1:1s — suggest having talking points)
- First meeting with someone (suggest reviewing context)

**Detect events that likely need follow-ups:**
- Meetings with "planning", "brainstorm", "kickoff", "strategy" in the title
- Meetings ending after 4 PM (suggest sending notes before EOD)

**Action:**
- Suggest specific prep actions (e.g., "Review Q1 numbers before the quarterly review at 2 PM")
- Suggest follow-up timing (e.g., "Send meeting notes within 1 hour")

---

## Formatting Rules

- Lead each insight with the appropriate emoji (🔴, ⚠️, 🟢, 🔔)
- Keep each insight to 1-2 sentences max
- Be specific — mention event names and times, not generic advice
- If nothing noteworthy is found, say: "Looks like a well-balanced day — no issues spotted."
