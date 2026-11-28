
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Exam Result</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            text-align: center;
            padding: 50px;
        }

        .result-card {
            background: white;
            width: 400px;
            margin: auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h1 {
            color: #1e3a8a;
        }

        h2 {
            color: #2563eb;
        }

        p {
            font-size: 18px;
        }

        button {
            background: #2563eb;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</head>

<body>

<div class="result-card">

    <h1>Exam Result</h1>

    <h2>
        <%= request.getAttribute("marksObtained") %>
        /
        <%= request.getAttribute("totalMarks") %>
    </h2>

    <p>
        Correct Answers:
        <%= request.getAttribute("correctAnswers") %>
    </p>

    <p>
        Total Questions:
        <%= request.getAttribute("totalQuestions") %>
    </p>

    <a href="student-dashboard.jsp">
        <button type="button">Back to Dashboard</button>
    </a>

</div>

</body>
</html>
