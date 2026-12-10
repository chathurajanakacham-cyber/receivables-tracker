# Receivables tracker

A web app for Naturub Egypt Accessories to enter invoices and collections every day and see the outstanding and overdue amounts by customer and marketing executive. Several people can use it at the same time from different computers, and every save shows up on everyone's screen straight away.

- **Website hosting:** GitHub Pages (free)
- **Database, staff logins and live updates:** Supabase (free plan)

---

## One-time setup (about 15 minutes)

### Step 1: Create a free Supabase account and project
1. Go to **https://supabase.com** and click **Start your project**. Sign up, for example with your GitHub account.
2. Click **New project**.
   - **Name:** `receivables-tracker`
   - **Database password:** click *Generate a password* and **save it somewhere safe**.
   - **Region:** pick the one closest to you, e.g. *Central EU (Frankfurt)* for Egypt.
3. Click **Create new project** and wait 1–2 minutes until it's ready.

### Step 2: Create the tables and load your data
1. In the left menu of the Supabase project, open **SQL Editor**.
2. Click **New query**.
3. Open the file [`supabase/schema.sql`](supabase/schema.sql) in this repository, copy **all** of it and paste it into the editor.
4. Click **Run**. The result should say *Success. No rows returned*.
   This creates the 4 tables (executives, customers, invoices, payments), the security rules and live updates, and loads your existing Alex, Vertical and Solotex data.
   Run it **only once**. If you run it a second time, the "publication" line reports that the tables are already added; that is harmless.

### Step 3: Stop strangers from signing up
1. Left menu: **Authentication** → **Sign In / Providers** (on older screens: *Providers* or *Settings*).
2. Turn **off** "Allow new users to sign up" and click **Save**.
   After this, only people you add yourself can log in.

### Step 4: Add your staff as users
1. Left menu: **Authentication** → **Users** → **Add user** → **Create new user**.
2. Enter the person's email and a temporary password, and tick **Auto Confirm User**.
3. Repeat for each person (accounts staff, marketing executives…).
   Each person can change their password after logging in (**Change password**, top right of the app).

### Step 5: Connect the website to your database
1. In Supabase, open **Project Settings** (gear icon) → **API** (also called *Data API* or *API Keys*).
2. Copy two values:
   - **Project URL**, for example `https://abcdefgh.supabase.co`
   - The **anon public** key (it may be labelled *publishable*); a long text
3. On GitHub, open this repository, click the file **`config.js`**, then click the **pencil icon** (Edit).
4. Replace `https://YOUR-PROJECT-ID.supabase.co` with your Project URL, and `YOUR-ANON-KEY` with the anon key. Keep the quote marks.
5. Click **Commit changes…** → **Commit changes**.

> The anon key is meant to be public. It cannot read or change any data without a staff login, because of the security rules created in Step 2. **Never** paste the `service_role` / *secret* key into config.js.

### Step 6: Open the app
- Wait 1–2 minutes after the commit, then open:
  **https://chathurajanakacham-cyber.github.io/receivables-tracker/**
- Sign in with one of the users from Step 4. You should see your 3 customers and **$9,780.82** outstanding.
- Bookmark this address on every computer and phone that will use the tracker.

---

## Daily use
| Task | Where |
|---|---|
| New customer / assign marketing executive | **Customers** tab |
| New marketing executive | **Executives** tab |
| Invoice raised | **Invoices** tab → fill the form → *Save invoice* |
| Payment received | **Invoices** → *Pay* on the invoice, or the **Collections** tab |
| What is overdue | **Overdue** tab (filter by executive, download CSV) |
| Statement for a customer | **Customer statement** tab → *Copy* or *Download CSV* |
| Month-end position | Change the **As at** date at the top |

Overdue = unpaid after the due date (invoice date + the customer's credit days, 30 by default). Aging is counted in days past the due date.

## Good to know
- **Backups:** Supabase's free plan has no automatic backups you can download. Every month, use **Download all invoices / payments (CSV)** at the bottom of the Summary tab and keep the files.
- **Free plan pause:** Supabase pauses a free project after 7 days with no activity. If that happens, open the Supabase dashboard and click **Restore**; no data is lost. Daily use keeps it running.
- **Forgot password:** an administrator opens Supabase → Authentication → Users → the user → set a new password (or delete and re-add them).
- **Someone leaves the company:** delete their user in Supabase → Authentication → Users.
- **Changing the app:** edit `index.html` on GitHub; the site updates 1–2 minutes after each commit.

## Files
| File | What it is |
|---|---|
| `index.html` | The whole app |
| `config.js` | Your Supabase address and public key (Step 5) |
| `supabase/schema.sql` | Database tables, security rules and your starting data (Step 2) |
