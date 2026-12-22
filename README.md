# Vela

Vela is a full social media platform with feeds, profiles, polls, threaded comments, notifications, live messages, moderation and account settings.

Production runs on Render as a Docker web service with a persistent disk. This repository contains the Render container definition; the build downloads the release archive and compiles the server and web client inside the image.

- Stack: Express 5, Socket.IO, better-sqlite3, React 19, Vite, TypeScript
- Data: SQLite database and uploads on the persistent disk at `/var/data`
- Health check: `/api/health`
