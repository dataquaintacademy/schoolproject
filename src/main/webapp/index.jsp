<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>School Portal</title>
    <style>
        :root {
            color-scheme: light;
            --bg: #f4f7fb;
            --panel: #ffffff;
            --text: #1f2937;
            --muted: #6b7280;
            --accent: #0f766e;
            --accent-soft: #ccfbf1;
            --border: #dbe4ee;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: Arial, Helvetica, sans-serif;
            color: var(--text);
            background: linear-gradient(135deg, #eef6ff 0%, #f9fbff 45%, #eefbf6 100%);
            display: grid;
            place-items: center;
            padding: 24px;
        }

        .card {
            width: min(760px, 100%);
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 20px;
            box-shadow: 0 18px 50px rgba(15, 23, 42, 0.08);
            padding: 32px;
        }

        .badge {
            display: inline-block;
            padding: 8px 14px;
            border-radius: 999px;
            background: var(--accent-soft);
            color: var(--accent);
            font-size: 0.9rem;
            font-weight: 700;
            letter-spacing: 0.02em;
        }

        h1 {
            margin: 18px 0 12px;
            font-size: clamp(2rem, 4vw, 3.25rem);
        }

        p {
            margin: 0 0 16px;
            line-height: 1.65;
            color: var(--muted);
            font-size: 1.05rem;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 14px;
            margin-top: 24px;
        }

        .tile {
            padding: 18px;
            border-radius: 16px;
            background: #f8fafc;
            border: 1px solid var(--border);
        }

        .tile strong {
            display: block;
            margin-bottom: 6px;
            color: var(--text);
        }
    </style>
</head>
<body>
    <main class="card">
        <span class="badge">School Portal</span>
        <h1>${schoolName != null ? schoolName : "Welcome"}</h1>
        <p>${message != null ? message : "This Java web application is packaged as a WAR using Maven."}</p>

        <div class="grid">
            <div class="tile">
                <strong>Students</strong>
                Enrollment and profile management
            </div>
            <div class="tile">
                <strong>Teachers</strong>
                Staff directory and assignments
            </div>
            <div class="tile">
                <strong>Classes</strong>
                Timetable and section tracking
            </div>
        </div>
    </main>
</body>
</html>