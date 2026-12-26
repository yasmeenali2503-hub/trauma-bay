# TRAUMA BAY: CASE 001 — website prototype

This folder contains a working front-end prototype for your live trauma simulation.

## What it already does
- Presenter creates a room and receives a six-character code.
- Participants join using the code and a display name.
- Everyone sees the same 10 questions in the same order.
- Presenter controls start, reveal-answer and next-question.
- One answer per player per question.
- Three lives; incorrect answers remove one life.
- Correct answers earn points, with a speed bonus.
- Live scoreboard and final leaderboard.
- "Medical licence revoked" state at zero lives.

## What it does not yet do
- It does not contain actual video clips or embedded X-rays. The scene panels are placeholders; the presenter can share their screen and show real clinical images/video alongside the quiz.
- The answer key is in the browser code, so this is suitable for a friendly teaching game, not a secure examination.
- The prototype uses permissive anonymous database policies for ease of setup. Do not put patient-identifiable information in it. For public or repeated use, it needs proper server-side answer validation, host authentication, rate limiting and stricter row-level security.

## Free setup

### 1. Create a Supabase project
1. Go to https://supabase.com and create a free account/project.
2. In your project, open **SQL Editor**.
3. Open `setup.sql`, copy all of it, paste it into SQL Editor and click **Run**.
4. Go to **Project Settings → API** (or the Connect/API section).
5. Copy the **Project URL** and the **anon/public key**.

Supabase free projects can pause after a week of inactivity. For a one-off teaching session, open the project and check it is active before the lecture.

### 2. Connect the website
1. Open `index.html` in a text editor.
2. Find these two lines near the top of the script:
   `const SUPABASE_URL = "PASTE_YOUR_SUPABASE_PROJECT_URL";`
   `const SUPABASE_ANON_KEY = "PASTE_YOUR_SUPABASE_ANON_KEY";`
3. Replace the placeholders with your Project URL and anon/public key.
4. Save the file.

Never paste a Supabase service-role key into this website. Use only the anon/public key.

### 3. Publish it free
Recommended: **Vercel Hobby**.
1. Create a GitHub account and a new repository.
2. Upload `index.html` to the repository root.
3. Import that repository into Vercel and deploy.
4. Vercel gives you a shareable HTTPS website URL.

Alternative: Netlify Drop can host a static site by dragging the folder into its deploy area. For repeated updates, GitHub + Vercel is easier.

## How to run the session
1. Open the website and choose **I'm presenting → Create trauma room**.
2. Share the six-character room code and website URL with participants.
3. Participants choose **I'm joining**, enter the code and their names.
4. Click **Start simulation**.
5. After the group answers, click **Reveal answer**. Then click **Next question**.
6. At the end, the final leaderboard remains visible.

## Important
The case wording is a first-draft teaching scenario. Please clinically review all questions, answer keys and explanations before using it. Add your own verified radiographs and video clips during the presentation. This is an educational simulation, not clinical decision support.
