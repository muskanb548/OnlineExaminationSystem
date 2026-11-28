
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Online Examination System</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            margin: 0;
            text-align: center;
        }

        .navbar {
            background: #1e3a8a;
            color: white;
            padding: 20px;
        }

        .container {
            background: white;
            width: 450px;
            margin: 100px auto;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 12px #ccc;
        }

        h1 {
            color: #2563eb;
        }

        p {
            color: #555;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #1e40af;
        }
    </style>
</head>

<body>

<div class="navbar">
    <h2>Online Examination System</h2>
</div>

<div class="container">

    <h1>Welcome!</h1>

    <p>Online Examination Portal</p>

    <p>Test your knowledge anytime, anywhere.</p>

    <a href="login.jsp" style="text-decoration:none;">
        <button type="button">
            Get Started
        </button>
    </a>

</div>

</body>
</html>
