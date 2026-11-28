
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Students</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            padding: 30px;
        }

        .container {
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        h2 {
            color: #2563eb;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #2563eb;
            color: white;
        }

        a {
            color: #2563eb;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Registered Students</h2>

    <p>
        <a href="admin-dashboard.jsp">← Back to Dashboard</a>
    </p>

    <table>
        <tr>
            <th>Student ID</th>
            <th>Student Name</th>
            <th>Email</th>
        </tr>

        <%
            List<Map<String, Object>> students =
                    (List<Map<String, Object>>) request.getAttribute("students");

            if (students != null && !students.isEmpty()) {
                for (Map<String, Object> student : students) {
        %>

        <tr>
            <td><%= student.get("id") %></td>
            <td><%= student.get("name") %></td>
            <td><%= student.get("email") %></td>
        </tr>

        <%
            }
        } else {
        %>

        <tr>
            <td colspan="3">No Students Registered</td>
        </tr>

        <% } %>

    </table>

</div>

</body>
</html>

