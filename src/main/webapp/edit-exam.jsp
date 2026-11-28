
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.exam.connection.DBConnection" %>
<%@ page import="java.sql.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    String examName = "";
    int duration = 0;
    int totalMarks = 0;
    String examDate = "";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(
                 "SELECT * FROM exams WHERE id=?")) {

        ps.setInt(1, id);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                examName = rs.getString("exam_name");
                duration = rs.getInt("duration");
                totalMarks = rs.getInt("total_marks");
                examDate = rs.getDate("exam_date").toString();
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Exam</title>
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
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Edit Exam</h2>

    <form action="edit-exam" method="post">

        <input type="hidden" name="id" value="<%= id %>">

        <input type="text" name="examName"
               value="<%= examName %>" required>

        <input type="number" name="duration"
               value="<%= duration %>" min="1" required>

        <input type="number" name="totalMarks"
               value="<%= totalMarks %>" min="1" required>

        <input type="date" name="examDate"
               value="<%= examDate %>" required>

        <button type="submit">Update Exam</button>

    </form>

</div>

</body>
</html>
