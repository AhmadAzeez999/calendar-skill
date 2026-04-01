# Calendar Output Formatting Templates

Use these templates when displaying calendar data to the user. Adapt as needed but keep the structure consistent.

---

## Daily Schedule

```
📅 TODAY — [Day], [Month] [Date], [Year]

⏰ [Start Time] – [End Time] — [Event Title] ([Duration])
   📍 [Location]
   👥 [Attendees]

⏰ [Start Time] – [End Time] — [Event Title] ([Duration])
   📍 [Location]

🕓 No more events today.
```

**Rules:**
- Sort events chronologically
- Use 12-hour format with AM/PM (e.g., 9:00 AM – 10:00 AM)
- Only show 📍 and 👥 lines if data exists — omit them entirely otherwise
- Show duration in human-readable form (e.g., "30 min", "1 hr", "1 hr 30 min")

---

## Empty Day

```
📅 TODAY — [Day], [Month] [Date], [Year]

✅ No events scheduled — you're completely free today.

💡 Want me to help you plan something?
```

---

## Multi-Day View (Week / Range)

```
📅 [Day], [Month] [Date]
   ⏰ [Time] — [Event Title] ([Duration])
   ⏰ [Time] — [Event Title] ([Duration])

📅 [Day], [Month] [Date]
   ⏰ [Time] — [Event Title] ([Duration])

📅 [Day], [Month] [Date]
   ✅ Free all day
```

**Rules:**
- Group events by day
- Skip location/attendees in multi-day view to keep it scannable
- Mark empty days as "Free all day"

---

## Event Created

```
✅ Event Created

📌 [Title]
⏰ [Date] · [Start Time] – [End Time] ([Duration])
📍 [Location]
👥 [Attendees]
📝 [Description]
```

Only show fields that have values.

---

## Event Updated

```
✏️ Event Updated — [Title]

Changed:
  - [Field]: [old value] → [new value]
  - [Field]: [old value] → [new value]
```

---

## Event Deleted

```
🗑️ Event Deleted

[Event Title] on [Date] at [Time] has been removed from your calendar.
```

---

## Free Time Slots

```
🟢 Available Time — [Date or Range]

  - [Start] – [End] ([Duration])
  - [Start] – [End] ([Duration])
  - [Start] – [End] ([Duration])
```

---

## Meeting Time Suggestions

```
🤝 Best Meeting Times with [Attendees]

  1. [Date], [Start] – [End] — ✅ All available
  2. [Date], [Start] – [End] — ✅ All available
  3. [Date], [Start] – [End] — ⚠️ [Note if partial conflict]
```

---

## Recommendations Block

```
💡 Insights

  🔴 [Conflict or warning — e.g., "Back-to-back meetings from 1–3 PM, no break"]
  🟢 [Opportunity — e.g., "You have a 2-hour gap from 10 AM–12 PM — good for deep work"]
  ⚠️ [Advisory — e.g., "Heavy day with 5 meetings — consider declining one"]
  🔔 [Prep note — e.g., "Quarterly review at 2 PM — prep slides?"]
```

Show 2-4 insights max. Prioritize the most actionable ones.
