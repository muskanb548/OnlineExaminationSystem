
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Student Results</title>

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

    <h2>All Student Results</h2>

    <p>
        <a href="admin-dashboard.jsp">← Back to Dashboard</a>
    </p>

    <table>
        <tr>
            <th>Result ID</th>
            <th>Student Name</th>
            <th>Email</th>
            <th>Exam Name</th>
            <th>Marks Obtained</th>
            <th>Total Marks</th>
            <th>Exam Date</th>
        </tr>

        <%
            List<Map<String, Object>> results =
                    (List<Map<String, Object>>) request.getAttribute("results");

            if (results != null && !results.isEmpty()) {
                for (Map<String, Object> result : results) {
        %>

        <tr>
            <td><%= result.get("id") %></td>
            <td><%= result.get("name") %></td>
            <td><%= result.get("email") %></td>
            <td><%= result.get("examName") %></td>
            <td><%= result.get("marks") %></td>
            <td><%= result.get("totalMarks") %></td>
            <td><%= result.get("examDate") %></td>
        </tr>

        <%
            }
        } else {
        %>

        <tr>
            <td colspan="7">No Results Available</td>
        </tr>

        <% } %>

    </table>

</div>

</body>
</html>
