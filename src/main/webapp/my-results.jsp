
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Results</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            margin: 0;
            padding: 30px;
        }

        .container {
            background: white;
            max-width: 900px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 10px #ccc;
        }

        h1 {
            text-align: center;
            color: #1e3a8a;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th, td {
            padding: 14px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #1e3a8a;
            color: white;
        }

        .back {
            display: inline-block;
            margin-top: 25px;
            background: #2563eb;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 5px;
        }

        .empty {
            text-align: center;
            margin: 35px;
            font-size: 18px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>My Exam Results</h1>

    <%
        List<Map<String, Object>> results =
                (List<Map<String, Object>>) request.getAttribute("results");
    %>

    <% if (results == null || results.isEmpty()) { %>

    <p class="empty">You have not attempted any exam yet.</p>

    <% } else { %>

    <table>
        <tr>
            <th>Exam Name</th>
            <th>Obtained Marks</th>
            <th>Total Marks</th>
            <th>Exam Date</th>
        </tr>

        <% for (Map<String, Object> r : results) { %>

        <tr>
            <td><%= r.get("exam_name") %></td>
            <td><%= r.get("marks_obtained") %></td>
            <td><%= r.get("total_marks") %></td>
            <td><%= r.get("exam_date") %></td>
        </tr>

        <% } %>

    </table>

    <% } %>

    <center>
        <a href="student-dashboard.jsp" class="back">
            Back to Dashboard
        </a>
    </center>

</div>

</body>
</html>
