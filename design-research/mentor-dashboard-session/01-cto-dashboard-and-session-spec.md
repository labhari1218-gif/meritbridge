# 100x CTO Architecture Spec: Mentor Dashboard & Private In-App Session Room

## 1. Self-Q&A Engineering Decisions
- **Q1: How do we prevent mentor burnout and calendar clutter?**
  - *Decision*: Inspired by Topmate & Cal.com focus-block principles, mentors NEVER fill out complex 7-day grids. They set a single **2–3 hour daily focus window** (e.g., `5:00 PM – 8:00 PM`), and the engine automatically generates 20-minute slots (`5:00`, `5:20`, `5:40`, `6:00`...) and syncs their emerald **"Online Now"** badge directly to the live public `PROFILES` directory.
- **Q2: How do we make every 20-minute call high-signal from minute 0?**
  - *Decision*: Every booked session displays an inline **Pre-Call Brief** (student's target role/exam, spoken language, plan type: `Call Only` / `Chat Only` / `Call + Follow-Up Chat`, and exact doubt). Mentors can launch straight into the Private Session Room in 1 click.
- **Q3: How do we make earnings & Razorpay Route payouts effortless to audit?**
  - *Decision*: Top KPI bento bar (`This Week Net (65%)`, `Completed Sessions`, `Online Window`, `Next UPI Payout`) + filterable ledger (`All`, `Upcoming`, `Completed`) showing gross booking, platform fee (35%), and mentor net take-home (65%).
- **Q4: How do we design the Private In-App Call & Chat Room (Zero Phone Numbers)?**
  - *Decision*: Inspired by Dribbble's `#09090B` dark studio conferencing UI + Framer `Regolith`/`Tidewell_Saas` editorial hierarchy:
    - **Left Stage (`lg:col-span-8`)**: Privacy-locked room header (`No Phone Numbers Shared · Encrypted In-App`), live interactive countdown timer (`20:00` / `40:00` / `60:00` with Pause/Resume + `+5m Grace`), animated champagne audio waveform when mic is active, camera/mic/screen-share controls, and **End Call & Generate AI Action Plan** button.
    - **Right Utility Rail (`lg:col-span-4`)**: 3 switchable tabs — **Live Chat** (send real messages + quick resource chips), **Shared Notes** (editable scratchpad), and **AI Action Plan** (simulates Sarvam AI multilingual speech-to-text → structured 3-step roadmap, key takeaways & copyable plan).
- **Q5: How do Drive video-editing assets enhance this workspace without clutter?**
  - *Decision*: Tastefully blend `26_Working.png` (Dashboard focus-window card) and `48_Phone.png` (Private Session Room audio stage backdrop) at ultra-low opacity (`opacity-[0.06]`) for subtle brand continuity.

## 2. Saved Visual References
- `framer-regolith-dashboard.png` (Dark SaaS bento contrast & architectural borders)
- `framer-dread-dashboard.jpg` (Modular dark KPI & activity cards)
- `framer-tidewell-serif-saas.png` (Inter + Instrument Serif SaaS dashboard craft)
- `dribbble-video-studio.webp` (Distraction-free `#09090B` video call room + side panel)
- `cal-dashboard-ref.png` (Focused availability scheduling UX)
