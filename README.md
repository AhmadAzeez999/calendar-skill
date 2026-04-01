# Calendar Expert Skill for Claude Code

A custom Claude Code skill that turns Claude into a proactive Google Calendar assistant. It summarizes your schedule, gives smart recommendations, and manages events, all through natural conversation.

## Features

- **Daily schedule summary:** automatically fetches and displays today's events whenever activated
- **Smart recommendations:** detects conflicts, flags heavy days, identifies free time, and suggests prep for upcoming meetings
- **Event management:** create, update, and delete calendar events through conversation
- **Free time finder:** find open slots in your schedule
- **Group scheduling:** find meeting times that work for multiple people
- **Auto-triggering:** activates whenever you mention calendar, schedule, meetings, availability, or time-based planning

## Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI or IDE extension
- Google Calendar MCP server connected ([setup instructions](https://docs.anthropic.com/en/docs/claude-code/mcp))

## Installation

Copy the `calendar-skill` folder into your Claude Code skills directory:

**Global (all projects):**

```bash
cp -r calendar-skill ~/.claude/skills/calendar-skill
```

**Per-project:**

```bash
cp -r calendar-skill .claude/skills/calendar-skill
```

## Usage

The skill activates automatically when you mention anything calendar-related, or you can invoke it directly:

```
/calendar-skill
/calendar-skill what's my day look like
/calendar-skill am I free tomorrow afternoon
/calendar-skill schedule a team standup at 9am every Monday
```

### Example Prompts

| Prompt | What it does |
|--------|--------------|
| "What's on my calendar?" | Shows today's schedule with recommendations |
| "Am I free tomorrow at 2pm?" | Checks availability for a specific time |
| "Schedule a meeting with Alex on Friday" | Creates a new event after confirming details |
| "Move my 3pm to 4pm" | Updates an existing event |
| "Cancel my dentist appointment" | Deletes an event after confirmation |
| "Help me plan my week" | Shows the full week view with workload insights |
| "Find a time for a team lunch" | Finds free slots across attendees |

## Project Structure

```
calendar-skill/
  SKILL.md                              # Skill definition (frontmatter + instructions)
  resources/
    formatting-templates.md             # Output templates for schedule, events, etc.
    recommendation-rules.md             # Rules for smart insights and suggestions
  scripts/
    get-date-ranges.sh                  # Helper to compute ISO 8601 date ranges
```

| File | Purpose |
|------|---------|
| `SKILL.md` | Main skill file. Defines triggers, behavior steps, and MCP tool usage |
| `formatting-templates.md` | Templates for daily view, event confirmations, free time, and more |
| `recommendation-rules.md` | Logic for conflict detection, workload balance, free time suggestions, and prep reminders |
| `get-date-ranges.sh` | Bash utility that outputs `time_min`/`time_max` for common queries (today, this week, next week) |

## How It Works

When activated, the skill follows three steps:

1. **Fetch & display:** pulls today's calendar and formats it into a clean summary
2. **Recommend:** analyzes the schedule for conflicts, free gaps, heavy workloads, and meetings that need preparation
3. **Handle request:** executes whatever the user asked for (view, create, update, delete, find free time)

The skill uses the Google Calendar MCP server tools (`gcal_list_events`, `gcal_create_event`, etc.) and formats all output for readability, no raw API responses.

## Customization

You can tailor the skill by editing the resource files:

- **Change output formatting:** edit `resources/formatting-templates.md` to adjust how schedules and events are displayed
- **Tune recommendation logic:** edit `resources/recommendation-rules.md` to change thresholds (e.g., what counts as a "heavy day") or add new insight categories

## License

MIT
