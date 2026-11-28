
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Questions</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            margin: 0;
            padding: 30px;
        }

        .container {
            background: white;
            max-width: 550px;
            margin: 20px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 10px #ccc;
        }

        h1 {
            text-align: center;
            color: #1e3a8a;
        }

        label {
            font-weight: bold;
        }

        input, textarea, select {
            width: 100%;
            padding: 11px;
            margin: 8px 0 18px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            background: #2563eb;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Add New Question</h1>

    <% if ("1".equals(request.getParameter("success"))) { %>
    <p style="color:green;text-align:center;">
        Question added successfully!
    </p>
    <% } %>

    <% if ("1".equals(request.getParameter("error"))) { %>
    <p style="color:red;text-align:center;">
        Failed to add question. Check Exam ID and database.
    </p>
    <% } %>

    <form action="add-question" method="post">

        <label>Exam ID</label>
        <input type="number" name="examId"
               value="2" min="1" required>

        <label>Question</label>
        <textarea name="questionText"
                  placeholder="Enter question"
                  required></textarea>

        <label>Option A</label>
        <input type="text" name="optionA" required>

        <label>Option B</label>
        <input type="text" name="optionB" required>

        <label>Option C</label>
        <input type="text" name="optionC" required>

        <label>Option D</label>
        <input type="text" name="optionD" required>

        <label>Correct Answer</label>
        <select name="correctAnswer" required>
            <option value="">Select Correct Answer</option>
            <option value="A">Option A</option>
            <option value="B">Option B</option>
            <option value="C">Option C</option>
            <option value="D">Option D</option>
        </select>

        <button type="submit">Add Question</button>

    </form>

    <a class="back" href="admin-dashboard.jsp">
        Back to Admin Dashboard
    </a>

</div>

</body>
</html>
