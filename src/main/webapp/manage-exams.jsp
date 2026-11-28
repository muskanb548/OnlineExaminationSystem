
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Exams</title>

    <style>
        body {
            font-family: Arial;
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
            margin-right: 10px;
        }

        .delete-btn {
            background: red;
            color: white;
            border: none;
            padding: 8px 12px;
            cursor: pointer;
            border-radius: 4px;
        }

        .delete-btn:hover {
            background: darkred;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Manage Exams</h2>

    <p>
        <a href="admin-dashboard.jsp">← Back to Dashboard</a>
    </p>

    <h3>All Available Exams</h3>

    <table>
        <tr>
            <th>ID</th>
            <th>Exam Name</th>
            <th>Duration</th>
            <th>Total Marks</th>
            <th>Exam Date</th>
            <th>Action</th>
        </tr>

        <%
            List<Map<String, Object>> exams =
                    (List<Map<String, Object>>) request.getAttribute("exams");

            if (exams != null && !exams.isEmpty()) {
                for (Map<String, Object> exam : exams) {
        %>

        <tr>
            <td><%= exam.get("id") %></td>

            <td><%= exam.get("examName") %></td>

            <td><%= exam.get("duration") %> minutes</td>

            <td><%= exam.get("totalMarks") %></td>

            <td><%= exam.get("examDate") %></td>

            <td>
                <a href="edit-exam.jsp?id=<%= exam.get("id") %>">
                    Edit
                </a>

                <form action="delete-exam" method="post"
                      style="display:inline;"
                      onsubmit="return confirm('Are you sure you want to delete this exam?');">

                    <input type="hidden" name="id"
                           value="<%= exam.get("id") %>">

                    <button type="submit" class="delete-btn">
                        Delete
                    </button>

                </form>
            </td>
        </tr>

        <%
            }
        } else {
        %>

        <tr>
            <td colspan="6">No Exams Available</td>
        </tr>

        <% } %>

    </table>

</div>

</body>
</html>
