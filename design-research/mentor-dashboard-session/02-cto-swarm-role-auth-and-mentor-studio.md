# CTO + Multi-Agent Council Review: Role-Based Auth & Private Mentor Studio

## Council Deliberation Summary
1. **CTO & RBAC Architect**:
   - **Rule**: Never expose `Mentor Studio` on the public logged-out navbar. Public visitors see only `Sign In`.
   - **State Machine**: `authRole ∈ {'guest', 'student', 'mentor'}`.
   - Logging in as **Verified Mentor** exclusively unlocks **Mentor Studio** (`#mentor-dashboard-view`) + Private Session Room.
   - Logging in as **Student / Mentee** unlocks **My Sessions & AI Plans** (`#student-dashboard-view`) + Private Session Room—never exposing mentor payout or slot controls.
2. **Marketplace UX Director**:
   - Mentors need to see **who is trying to connect with them** before committing. Added an **Incoming Requests** queue inside Mentor Studio with **Accept & Lock Slot** / **Decline** actions that dynamically move approved students into the **Upcoming Schedule**.
3. **Design Systems Director**:
   - Enforced strict palette discipline: Obsidian (`#09090B`), Warm Charcoal (`#11100E`), Champagne (`#E8C5A5`), Warm Alabaster (`#FAF7F2`), Emerald (`#10B981`) exclusively for Online/Verified badges, Inter + Instrument Serif typography, and specular top-rim lighting.
