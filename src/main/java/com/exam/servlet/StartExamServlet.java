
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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/start-exam")
public class StartExamServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check student login
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int examId = Integer.parseInt(request.getParameter("id"));

            String startKey = "examStartTime_" + examId;
            String submittedKey = "examSubmitted_" + examId;

            // Prevent starting an already submitted exam
            if (Boolean.TRUE.equals(session.getAttribute(submittedKey))) {
                response.getWriter().println(
                        "You have already submitted this exam!"
                );
                return;
            }

            List<Map<String, Object>> questions = new ArrayList<>();

            try (Connection con = DBConnection.getConnection()) {

                // Fetch exam duration
                String examSql =
                        "SELECT duration FROM exams WHERE id = ?";

                int duration = 0;

                try (PreparedStatement ps =
                             con.prepareStatement(examSql)) {

                    ps.setInt(1, examId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {
                            duration = rs.getInt("duration");
                        } else {
                            response.getWriter().println("Exam not found!");
                            return;
                        }
                    }
                }

                if (duration <= 0) {
                    response.getWriter().println("Invalid exam duration!");
                    return;
                }

                // Fetch exam questions
                String sql =
                        "SELECT * FROM questions WHERE exam_id = ?";

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setInt(1, examId);

                    try (ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {

                            Map<String, Object> question = new HashMap<>();

                            question.put("id", rs.getInt("id"));
                            question.put("question_text",
                                    rs.getString("question_text"));
                            question.put("option_a",
                                    rs.getString("option_a"));
                            question.put("option_b",
                                    rs.getString("option_b"));
                            question.put("option_c",
                                    rs.getString("option_c"));
                            question.put("option_d",
                                    rs.getString("option_d"));

                            questions.add(question);
                        }
                    }
                }

                if (questions.isEmpty()) {
                    response.getWriter().println(
                            "No questions available for this exam!"
                    );
                    return;
                }

                // Save start time only on the first attempt
                Object startObject = session.getAttribute(startKey);

                long startTime;

                if (startObject instanceof Long) {
                    startTime = (Long) startObject;
                } else {
                    startTime = System.currentTimeMillis();
                    session.setAttribute(startKey, startTime);
                }

                // Calculate remaining time using server time
                long allowedTime = duration * 60L * 1000L;
                long elapsedTime = System.currentTimeMillis() - startTime;
                long remainingMillis = Math.max(0L, allowedTime - elapsedTime);

                int remainingSeconds =
                        (int) Math.ceil(remainingMillis / 1000.0);

                // Send data to JSP
                request.setAttribute("questions", questions);
                request.setAttribute("examId", examId);
                request.setAttribute("duration", duration);
                request.setAttribute("remainingSeconds", remainingSeconds);

                request.getRequestDispatcher("start-exam.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.setContentType("text/plain;charset=UTF-8");
            response.getWriter().println(
                    "Error loading exam: " + e.getMessage()
            );
        }
    }
}
