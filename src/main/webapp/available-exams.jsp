
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html>
<head>
    <title>Available Exams</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            text-align: center;
            margin: 0;
        }

        h1 {
            background: #1e3a8a;
            color: white;
            padding: 25px;
            margin: 0;
        }

        table {
            width: 80%;
            margin: 50px auto;
            background: white;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            border: 1px solid #ccc;
        }

        th {
            background: #2563eb;
            color: white;
        }

        a {
            color: #2563eb;
        }
    </style>
</head>

<body>

<h1>Available Exams</h1>

<%
    List<Map<String, Object>> exams =
            (List<Map<String, Object>>) request.getAttribute("exams");
%>

<% if (exams == null || exams.isEmpty()) { %>

<h3>No exams available right now.</h3>

<% } else { %>

<table>
    <tr>
        <th>Exam Name</th>
        <th>Duration (Minutes)</th>
        <th>Total Marks</th>
        <th>Exam Date</th>
    </tr>

    <% for (Map<String, Object> exam : exams) { %>
    <tr>
        <td><%= exam.get("exam_name") %></td>
        <td><%= exam.get("duration") %></td>
        <td><%= exam.get("total_marks") %></td>
        <td><%= exam.get("exam_date") %></td>
    </tr>
    <% } %>

</table>

<% } %>

<p><a href="student-dashboard.jsp">Back to Dashboard</a></p>

</body>
</html>
