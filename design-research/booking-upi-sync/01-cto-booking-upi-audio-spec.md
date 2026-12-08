# 100x CTO Spec: End-to-End 60s Intro Booking, Audio/Text Brief & Razorpay UPI Sync

## 1. Self-Q&A Engineering Decisions
- **Q1: Why support BOTH Voice Note and Written Pre-Call Briefs?**
  - *Decision*: Indian students speaking Telugu, Hindi, Tamil, Kannada, Marathi, or Bengali often explain nuanced internship/rank doubts 3x faster by voice than typing. Supporting a 1-tap **Record Voice Note (up to 45s)** alongside **Write Brief** cuts booking drop-off while giving mentors rich pre-call context.
- **Q2: How do we guarantee the Voice Note Recorder works in both real browsers and sandboxed previews?**
  - *Decision*: Attempt native `MediaRecorder` if microphone access is granted; automatically fall back to a live-timer + animated champagne waveform capture state with Web Audio playback feedback if microphone hardware is blocked—zero crashes, zero dead buttons.
- **Q3: How should Indian UPI Checkout feel inside our Obsidian + Champagne design system?**
  - *Decision*: Inspired by Dribbble's dark Razorpay checkout concepts (`dribbble-razorpay-dark-checkout.png`, `dribbble-razorpay-upi-form.webp`), offer 3 zero-friction UPI rails (**GPay / PhonePe / Paytm**, **UPI ID**, and **Scan QR**), zero convenience fee messaging, and instant escrow guarantee (*"100% Refund if Mentor Declines"*).
- **Q4: How do we prove real end-to-end state synchronization?**
  - *Decision*: Completing UPI payment pushes a real booking object (with `brief`, `audioBrief`, `gross`, `net = 65%`, `status: 'requests'`) into the shared `MENTOR_BOOKINGS` store, immediately syncing to both **Student Portal** and **Mentor Studio → Incoming Requests** (complete with playable Voice Brief and Accept/Decline actions).

## 2. Saved Visual References
- `dribbble-razorpay-dark-checkout.png`
- `dribbble-razorpay-upi-form.webp`
- `dribbble-voice-note-recorder.webp`
- `dribbble-audio-player-dark.webp`
