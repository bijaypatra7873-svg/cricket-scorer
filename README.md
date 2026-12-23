# Cricket Scorer - deploy guide (GitHub + Supabase + Render)

Result: ek website link. Us link ko kai phones me kholo, sab ek hi tournament ko live score kar sakte hain, aur laptop (OBS) par scoreboard apne aap update hota hai.

## Step 1 - Supabase (database, free)
1. supabase.com par account banao -> **New project** (naam: cricket, ek password rakho, region Mumbai/Singapore).
2. Project ban jaye to left menu **SQL Editor -> New query**. Is folder ki `supabase.sql` ka poora text paste karke **Run** dabao ("Success" aana chahiye).
3. **Project Settings -> API** me se do cheezein copy karo:
   - **Project URL** (https://xxxx.supabase.co)
   - **anon / publishable key** (lambi key. `service_role` key kabhi mat daalna)

## Step 2 - GitHub
1. github.com par **New repository** (naam: cricket-scorer, Public ya Private).
2. **Add file -> Upload files**: `index.html`, `config.js`, `supabase.sql`, `render.yaml`, `README.md` upload karo -> Commit.
3. GitHub par `config.js` kholo -> pencil (edit) -> ye likho (apna URL aur key daalo) -> Commit:
```
window.CRICKET_CONFIG = { url: 'https://xxxx.supabase.co', key: 'YAHAN-ANON-KEY' };
```

## Step 3 - Render (hosting, free)
1. render.com -> **New + -> Static Site** -> GitHub repo `cricket-scorer` chuno.
2. Build Command khali (ya `echo ok`), **Publish Directory = `.`** -> **Create Static Site**.
3. 1-2 minute me link milega: `https://cricket-scorer-xxxx.onrender.com`. Ye aapka app hai (HTTPS, isliye screen-on feature bhi chalega).

## Step 4 - Use
1. Phone 1: link kholo -> **Tournament** page -> tournament naam -> **Cloud sync -> Create new room**.
2. **Copy invite link (phones)** -> WhatsApp se doosre scorers/phones ko bhejo. Wo link kholte hi same tournament khul jayega.
3. Teams -> Fixtures -> Toss -> Score. Koi bhi phone score kare, baaki sab 2 second me dekh lete hain.
4. Laptop OBS: **Copy scoreboard link (OBS)** -> OBS -> Sources -> **Browser** -> link paste, Width 1920, Height 1080. Transparent hai, chroma key nahi chahiye.

## Dhyan rakhein
- **Room code secret hai.** Jiske paas link/code hai wo score badal sakta hai. Public jagah mat daalo.
- Ek time par ek hi phone se score karna best hai. Do phone ek saath dabayein to ek ko "refreshed" message milega, last ball check kar lo.
- Free Supabase project 1 hafta use na ho to pause ho sakta hai; Supabase dashboard se "Restore" kar do. Render free site pehli baar khulne me 30-50 sec le sakti hai.
- Backup: Tournament page -> Download backup.
