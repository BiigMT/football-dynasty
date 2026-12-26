# Eight offline career updates

Everything is simulated locally. No login, network calls, real social accounts or remote APIs.

1. Player development — training, sharpness, stamina and attribute growth.
2. Match ratings — performance-based rating and career average.
3. Contracts and agent — contract length, negotiations, wages and renewals.
4. National team — selection events and international caps.
5. Career statistics — appearances, goals, assists, average rating and caps.
6. In-game smartphone — contacts, messages and fictional Facebook/X/YouTube-style apps.
7. Text-based match — key-moment decisions only while playing a fixture.
8. Girlfriend relationship — trust, affection, messages and career-aware choices.

Calendar: advance one day at a time, or choose Continue to Next Match. The latter stops at the next fixture and never plays it automatically. Every new in-game week creates fresh fictional social posts locally; previous posts remain in the feed. Each character has a local bank of 2,000 distinct dialogue variations.

Integration note: the build extracts its base app from claude_version/football_dynasty_fixed.zip and overlays v2_overlay. The new engine is an offline domain foundation with tests; it still needs wiring into the extracted app's save model and screens before the eight systems can be called fully shipped. Persist calendar, feed, contacts, messages, relationships, contracts, national-team history and stats in each career save.
