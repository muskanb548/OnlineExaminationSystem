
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

@WebServlet("/add-question")
public class AddQuestionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Only admin can add questions.");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        try {
            int examId = Integer.parseInt(request.getParameter("examId"));

            String questionText = request.getParameter("questionText");
            String optionA = request.getParameter("optionA");
            String optionB = request.getParameter("optionB");
            String optionC = request.getParameter("optionC");
            String optionD = request.getParameter("optionD");
            String correctAnswer = request.getParameter("correctAnswer");

            String sql = "INSERT INTO questions " +
                    "(exam_id, question_text, option_a, option_b, " +
                    "option_c, option_d, correct_answer) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, examId);
                ps.setString(2, questionText);
                ps.setString(3, optionA);
                ps.setString(4, optionB);
                ps.setString(5, optionC);
                ps.setString(6, optionD);
                ps.setString(7, correctAnswer);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    response.sendRedirect("add-question.jsp?success=1");
                } else {
                    response.sendRedirect("add-question.jsp?error=1");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("add-question.jsp?error=1");
        }
    }
}
