
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | Online Examination</title>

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
            text-align: center;
            padding: 40px 20px;
        }

        .header h1 {
            font-size: 32px;
            margin-bottom: 12px;
        }

        .header p {
            color: #dbeafe;
            font-size: 15px;
        }

        .welcome {
            text-align: center;
            margin-top: 45px;
            padding: 0 15px;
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
            flex-wrap: wrap;
            gap: 25px;
            padding: 40px 20px 60px;
        }

        .card {
            background: white;
            width: 260px;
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
            font-size: 20px;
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
            padding: 12px 20px;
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
                font-size: 26px;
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
    <h1>🎓 Admin Dashboard</h1>
    <p>Online Examination Management System</p>
</div>

<div class="welcome">
    <h2>Welcome, Administrator!</h2>
    <p>Manage exams, questions, students and examination results.</p>
</div>

<div class="container">

    <div class="card">
        <div class="icon">📝</div>
        <h2>Add Questions</h2>
        <p>Create and add new MCQ questions for examinations.</p>
        <a href="add-question.jsp">Add Questions</a>
    </div>

    <div class="card">
        <div class="icon">📚</div>
        <h2>Manage Exams</h2>
        <p>Create, update and manage examination details.</p>
        <a href="manage-exams">Manage Exams</a>
    </div>

    <div class="card">
        <div class="icon">👨‍🎓</div>
        <h2>Students</h2>
        <p>View and manage registered student information.</p>
        <a href="admin-students">View Students</a>
    </div>

    <div class="card">
        <div class="icon">🏆</div>
        <h2>Results</h2>
        <p>Check examination results and student performance.</p>
        <a href="admin-results">View Results</a>
    </div>

</div>

<div class="footer">
    Online Examination System © 2026
</div>

</body>
</html>