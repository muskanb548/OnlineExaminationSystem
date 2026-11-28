
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html>
<head>
    <title>Start Exam</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            margin: 0;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #1e3a8a;
        }

        .timer {
            position: sticky;
            top: 10px;
            background: #1e3a8a;
            color: white;
            width: fit-content;
            margin: 20px auto;
            padding: 12px 25px;
            border-radius: 8px;
            font-size: 22px;
            font-weight: bold;
            z-index: 10;
        }

        .question {
            background: white;
            padding: 20px;
            margin: 20px auto;
            width: 80%;
            border-radius: 10px;
        }

        button {
            background: #2563eb;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background: #1e40af;
        }

        .warning {
            color: red;
        }
    </style>
</head>

<body>

<h1>Java Programming Test</h1>

<%
    List<Map<String, Object>> questions =
            (List<Map<String, Object>>) request.getAttribute("questions");

    Integer examId = (Integer) request.getAttribute("examId");

    Integer duration = (Integer) request.getAttribute("duration");

    int durationSeconds = (duration != null && duration > 0)
            ? duration * 60 : 30 * 60;
%>

<% if (questions == null || questions.isEmpty()) { %>

<h3>No questions available.</h3>

<% } else { %>

<div class="timer">
    Time Left: <span id="timer">00:00</span>
</div>

<form action="submit-exam" method="post" id="examForm">

    <input type="hidden" name="examId" value="<%= examId %>">

    <%
        int i = 1;

        for (Map<String, Object> q : questions) {
    %>

    <div class="question">

        <h3>
            Q<%= i++ %>. <%= q.get("question_text") %>
        </h3>

        <label>
            <input type="radio"
                   name="answer_<%= q.get("id") %>"
                   value="A" required>
            <%= q.get("option_a") %>
        </label>
        <br><br>

        <label>
            <input type="radio"
                   name="answer_<%= q.get("id") %>"
                   value="B">
            <%= q.get("option_b") %>
        </label>
        <br><br>

        <label>
            <input type="radio"
                   name="answer_<%= q.get("id") %>"
                   value="C">
            <%= q.get("option_c") %>
        </label>
        <br><br>

        <label>
            <input type="radio"
                   name="answer_<%= q.get("id") %>"
                   value="D">
            <%= q.get("option_d") %>
        </label>

    </div>

    <% } %>

    <center>
        <button type="submit" id="submitButton">
            Submit Exam
        </button>
    </center>

</form> if (currentTime - startTime > allowedTime + 60000L) {

<script>
    let timeLeft = <%= request.getAttribute("remainingSeconds") %>;

    const timerDisplay = document.getElementById("timer");
    const examForm = document.getElementById("examForm");

    let submitted = false;

    function updateTimer() {

        let minutes = Math.floor(timeLeft / 60);
        let seconds = timeLeft % 60;

        timerDisplay.textContent =
            String(minutes).padStart(2, '0') + ":" +
            String(seconds).padStart(2, '0');

        if (timeLeft <= 60) {
            timerDisplay.style.color = "#ffcccc";
        }

        if (timeLeft <= 0) {
            if (!submitted) {
                submitted = true;

                alert("Time is over! Your exam is being submitted.");

                examForm.submit();
            }
            return;
        }

        timeLeft--;
    }

    updateTimer();

    const timerInterval = setInterval(function() {
        updateTimer();

        if (timeLeft < 0) {
            clearInterval(timerInterval);
        }
    }, 1000);

    examForm.addEventListener("submit", function() {
        if (!submitted) {
            submitted = true;
            clearInterval(timerInterval);
        }
    });
</script>

<% } %>

</body>
</html>
