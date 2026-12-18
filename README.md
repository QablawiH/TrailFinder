# TrailFinder

A full-stack web platform built with **PHP** and **MySQL** that helps hikers and families discover trails, parks, beaches, and historical sites tailored to their preferences, with dynamic multi-tag filtering, personalized and seasonal recommendations, interactive maps, live weather updates, and Google OAuth 2.0 authentication.

Built as a Practical Software Engineering capstone project at **Ort Braude College** (Final Grade: **96/100**) by **Hassan Kablawi** and **Mohammed Mosleh**.

## Key Features

- **Personalized Recommendation Engine:** Ranks trails using a weighted SQL query combining a `base_score` (views, favorites, and average ratings) with a `personalization_bonus` based on matching tags across the user's favorites, viewing history, and high-rated reviews (4+ stars), while excluding trails already in favorites.
- **Seasonal Recommendations:** Highlights trails matching the current season (summer, winter, spring, or autumn) using month-to-tag mapping.
- **Dynamic Multi-Tag Search & Sorting:** Builds parameterized SQL queries (`WHERE 1=1` with `GROUP BY` and `HAVING COUNT(DISTINCT tag_id)`) so users can filter by keyword, region, difficulty, entry fee, site type, and multiple tags, and sort by popularity, rating, newest, or name.
- **Trail Details & Live Weather:** Displays real-time weather via the OpenWeatherMap API with bad-weather warnings, opening hours parsing (`24/7` or `HH:MM` open/closed status), interactive Google Maps markers, booking notices, sharing links (WhatsApp, Facebook, copy link), viewing history, and favorites.
- **Reviews, Images & Likes:** Users can submit rated reviews with validated photo uploads (pending admin approval), browse approved reviews by relevance or date, and like reviews.
- **Authentication & Account Recovery:** Email/password auth (`password_hash` / `password_verify` + `session_regenerate_id`), Google OAuth 2.0 sign-in via `cURL`, profile management, and password reset using temporary email codes sent via PHPMailer (Gmail SMTP).
- **Admin Dashboard:** Analytics overview, trail and tag CRUD management, super-category management, contact messages inbox, user problem reports, review moderation, and one-click SQL database backup.
- **Security Practices:** Prepared Statements across database queries, `htmlspecialchars` output escaping against XSS, upload validation (`getimagesize`, MIME/extension whitelist, 5MB limit), Open Redirect checks on `return_url`, and sensitive keys isolated in `includes/config.php` (excluded via `.gitignore`).

## Tech Stack

- **Backend:** PHP (MySQLi, cURL, Sessions)
- **Database:** MySQL
- **Frontend:** HTML, CSS, JavaScript, Bootstrap 5 (RTL)
- **Integrations:** Google OAuth 2.0, Google Maps JavaScript API, OpenWeatherMap API, PHPMailer (Gmail SMTP)
- **Local Environment:** WAMP (`C:\wamp64\www\TrailFinder`) or XAMPP (`htdocs/TrailFinder`)

## Local Setup

1. Clone this repository into your web server root (`www/TrailFinder` for WAMP or `htdocs/TrailFinder` for XAMPP):
   ```bash
   git clone [https://github.com/QablawiH/TrailFinder.git](https://github.com/QablawiH/TrailFinder.git)
   ```
2. Import the database schema from `database/trailfinder.sql` using phpMyAdmin.
3. Copy `includes/config.example.php` to `includes/config.php` and fill in your credentials:
   - `DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME` (`trailfinder_db`), `DB_PORT` (default `3306`; change to `3307` if your local MySQL uses port `3307`).
   - `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, `GOOGLE_REDIRECT_URI`.
   - `SMTP_USER`, `SMTP_PASS` (Gmail address and App Password for password reset emails).
   - `GOOGLE_MAPS_API_KEY`.
   - `OPENWEATHER_API_KEY`.
4. In Google Cloud Console, set your OAuth redirect URI to:
   ```text
   http://localhost/TrailFinder/google_callback.php
   ```
5. Start Apache and MySQL, then open `http://localhost/TrailFinder/` in your browser.

## Screenshots

*(Add screenshots to a `screenshots/` folder and link them here.)*

## Authors

- **Hassan Kablawi** ([@QablawiH](https://github.com/QablawiH))
- **Mohammed Mosleh**