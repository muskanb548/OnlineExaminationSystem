
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add New Exam</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2ff;
            text-align: center;
        }

        .container {
            background: white;
            width: 380px;
            margin: 50px auto;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px #ccc;
        }

        input {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            background: #2563eb;
            color: white;
            padding: 12px;
            width: 100%;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        a {
            color: #2563eb;
            text-decoration: none;
        }

        .success {
            color: green;
        }

        .error {
            color: red;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Add New Exam</h2>

    <% if ("1".equals(request.getParameter("success"))) { %>
    <p class="success">Exam Added Successfully!</p>
    <% } %>

    <% if ("1".equals(request.getParameter("error"))) { %>
    <p class="error">Exam could not be added. Please try again.</p>
    <% } %>

    <form action="add-exam" method="post">

        <input type="text" name="examName"
               placeholder="Enter Exam Name" required>

        <input type="number" name="duration"
               placeholder="Duration in Minutes"
               min="1" required>

        <input type="number" name="totalMarks"
               placeholder="Total Marks"
               min="1" required>

        <label>Exam Date:</label>

        <input type="date" name="examDate" required>

        <button type="submit">Add Exam</button>

    </form>

    <p>
        <a href="admin-dashboard.jsp">Back to Dashboard</a>
    </p>

</div>

</body>
</html>
