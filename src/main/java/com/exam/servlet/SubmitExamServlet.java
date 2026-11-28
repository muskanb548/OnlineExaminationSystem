
package com.exam.servlet;

import com.exam.connection.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;

@WebServlet("/submit-exam")
public class SubmitExamServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        response.setContentType("text/plain;charset=UTF-8");

        try {
            int userId = (Integer) session.getAttribute("userId");
            int examId = Integer.parseInt(request.getParameter("examId"));

            String startKey = "examStartTime_" + examId;
            String submittedKey = "examSubmitted_" + examId;

            // Check duplicate submission
            if (Boolean.TRUE.equals(session.getAttribute(submittedKey))) {
                response.getWriter().println(
                        "This exam has already been submitted!"
                );
                return;
            }

            // Check exam start time
            Object startObject = session.getAttribute(startKey);

            if (!(startObject instanceof Long)) {
                response.getWriter().println(
                        "Exam session not found. Please start the exam again."
                );
                return;
            }

            long startTime = (Long) startObject;
            long currentTime = System.currentTimeMillis();

            int correctAnswers = 0;
            int totalQuestions = 0;
            int totalMarks = 0;
            int duration = 0;

            try (Connection con = DBConnection.getConnection()) {

                // Fetch duration
                String examSql =
                        "SELECT total_marks, duration FROM exams WHERE id = ?";

                try (PreparedStatement ps = con.prepareStatement(examSql)) {

                    ps.setInt(1, examId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            response.getWriter().println("Exam not found!");
                            return;
                        }

                        totalMarks = rs.getInt("total_marks");
                        duration = rs.getInt("duration");
                    }
                }

                if (duration <= 0) {
                    response.getWriter().println("Invalid exam duration!");
                    return;
                }

                long allowedTime = duration * 60L * 1000L;

                // 5-second network delay allowance
                if (currentTime - startTime > allowedTime + 60000L) {

                    session.removeAttribute(startKey);

                    response.getWriter().println(
                            "Time is over! Late submission is not allowed."
                    );
                    return;
                }

                // Fetch questions and calculate marks
                String questionSql =
                        "SELECT id, correct_answer FROM questions WHERE exam_id = ?";

                try (PreparedStatement ps = con.prepareStatement(questionSql)) {

                    ps.setInt(1, examId);

                    try (ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {

                            totalQuestions++;

                            int questionId = rs.getInt("id");
                            String correctAnswer =
                                    rs.getString("correct_answer");

                            String studentAnswer =
                                    request.getParameter("answer_" + questionId);

                            if (studentAnswer != null &&
                                    studentAnswer.equalsIgnoreCase(correctAnswer)) {
                                correctAnswers++;
                            }
                        }
                    }
                }

                if (totalQuestions == 0) {
                    response.getWriter().println("No questions found!");
                    return;
                }

                int marksObtained =
                        (correctAnswers * totalMarks) / totalQuestions;

                // Save result
                String insertSql =
                        "INSERT INTO results " +
                                "(user_id, exam_id, marks_obtained, total_marks, exam_date) " +
                                "VALUES (?, ?, ?, ?, ?)";

                try (PreparedStatement ps = con.prepareStatement(insertSql)) {

                    ps.setInt(1, userId);
                    ps.setInt(2, examId);
                    ps.setInt(3, marksObtained);
                    ps.setInt(4, totalMarks);
                    ps.setDate(5, new Date(System.currentTimeMillis()));

                    ps.executeUpdate();
                }

                // Mark exam as submitted
                session.setAttribute(submittedKey, true);
                session.removeAttribute(startKey);

                request.setAttribute("marksObtained", marksObtained);
                request.setAttribute("totalMarks", totalMarks);
                request.setAttribute("correctAnswers", correctAnswers);
                request.setAttribute("totalQuestions", totalQuestions);

                request.getRequestDispatcher("result.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.getWriter().println(
                    "Error submitting exam: " + e.getMessage()
            );
        }
    }
}
