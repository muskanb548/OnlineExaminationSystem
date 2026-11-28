
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard | Online Examination</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f1f5f9;
            min-height: 100vh;
        }

        .header {
            background: linear-gradient(135deg, #0f172a, #1d4ed8);
            color: white;
            padding: 35px 20px;
            text-align: center;
        }

        .header h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .header p {
            color: #dbeafe;
            font-size: 15px;
        }

        .welcome {
            text-align: center;
            margin: 45px 15px 10px;
        }

        .welcome h2 {
            color: #1e293b;
            font-size: 25px;
        }

        .welcome p {
            color: #64748b;
            margin-top: 8px;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: stretch;
            gap: 25px;
            flex-wrap: wrap;
            padding: 35px 20px 60px;
        }

        .card {
            background: white;
            width: 270px;
            padding: 30px 25px;
            text-align: center;
            border-radius: 16px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 28px rgba(37,99,235,0.15);
        }

        .icon {
            width: 65px;
            height: 65px;
            background: #dbeafe;
            border-radius: 18px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 30px;
            margin: 0 auto 20px;
        }

        .card h2 {
            color: #1e293b;
            font-size: 21px;
            margin-bottom: 12px;
        }

        .card p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 22px;
        }

        .card a {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 12px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .card a:hover {
            background: #1d4ed8;
        }

        .footer {
            text-align: center;
            padding: 20px;
            color: #94a3b8;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .header h1 {
                font-size: 25px;
            }

            .card {
                width: 100%;
                max-width: 350px;
            }

            .welcome h2 {
                font-size: 21px;
            }
        }
    </style>
</head>

<body>

<div class="header">
    <h1>🎓 Student Dashboard</h1>
    <p>Welcome to Online Examination System</p>
</div>

<div class="welcome">
    <h2>Welcome, Student!</h2>
    <p>Manage your examinations and track your performance.</p>
</div>

<div class="container">

    <div class="card">
        <div class="icon">📚</div>
        <h2>Available Exams</h2>
        <p>Explore available examinations and check exam details.</p>
        <a href="exams">View Exams</a>
    </div>

    <div class="card">
        <div class="icon">✍️</div>
        <h2>Start Exam</h2>
        <p>Test your knowledge by attempting an online examination.</p>
        <a href="start-exam?id=2">Start Now</a>
    </div>

    <div class="card">
        <div class="icon">🏆</div>
        <h2>My Results</h2>
        <p>View your previous examination marks and performance.</p>
        <a href="my-results">View Results</a>
    </div>

</div>

<div class="footer">
    Online Examination System © 2026
</div>

</body>
</html>
