# The Neighbourhood Tool Library - <your name>

## What I added

<2–3 plain sentences: the table(s) you added in Part 2, what they let the
library do that it couldn't before, and which Control B you chose.>

## How to run it

1. Start the course Docker setup: `docker compose up -d`
2. Build the database:
   ```powershell
   Get-Content build.sql | docker exec -i dbsec-lamp-db mysql -t -uroot -prootpassword
   ```
3. Create the accounts:
   ```powershell
   Get-Content security.sql | docker exec -i dbsec-lamp-db mysql -t -uroot -prootpassword
   ```
4. <Anything else your Control B needs?>

## Top three risks

Written for the library's volunteer board, not for programmers.

| Risk (plain language) | How bad | What reduces it | Built? |
|---|---|---|---|
| | Low / Med / High | | Yes / Not yet |
| | | | |
| | | | |
