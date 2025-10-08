# Project Analysis: Discord Bot Backend Service

## Important Clarification

This project is a **Discord bot backend service**, not a web application with a visual user interface. The project consists of:

- Node.js Discord bot using Discord.js
- JSON-based data persistence
- Command-based interactions within Discord
- A simple HTTP status page (already implemented)

## No Visual Design Guidelines Needed

This project **does not require visual design guidelines** because:

1. **Primary Interface**: All user interactions occur within Discord's existing UI through text commands (`!puntos`, `!claim`, `!rankinghoras`, etc.)

2. **No Custom Frontend**: There is no custom web interface to design. The HTTP server only serves a basic status page.

3. **Discord-Native Experience**: All visual elements (embeds, messages, reactions) use Discord's native rendering system

## What This Project Needs Instead

Rather than visual design guidelines, this project requires:

### Technical Architecture Guidelines
- **Data Persistence Strategy**: Ensure configuration (especially `rolVIP`) is properly saved and loaded on bot restart
- **Event Handler Logic**: Improve player detection from DayZ join/leave messages
- **Command Structure**: Ensure `!rankinghoras` works across all channels

### Discord Embed Design Patterns
The bot already uses `EmbedBuilder` for rich messages. Existing patterns should be maintained:
- Color scheme: `#3498DB` (blue) for info, `#00FF00` (green) for success
- Structured fields for data display
- Timestamp inclusion for context

### Configuration Persistence
The critical issue is ensuring `config.json` properly persists the VIP role configuration, which is a **backend data management issue**, not a visual design concern.

---

**Recommendation**: Focus implementation efforts on fixing the backend logic for VIP role persistence, improving player name extraction from Discord message links, and ensuring the hours ranking command functions correctly across channels. No visual design work is required for this Discord bot project.