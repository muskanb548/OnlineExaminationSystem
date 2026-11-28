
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

@WebServlet("/add-exam")
public class AddExamServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String examName = request.getParameter("examName");
        int duration = Integer.parseInt(request.getParameter("duration"));
        int totalMarks = Integer.parseInt(request.getParameter("totalMarks"));
        String examDate = request.getParameter("examDate");

        String sql = "INSERT INTO exams (exam_name, duration, total_marks, exam_date) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, examName);
            ps.setInt(2, duration);
            ps.setInt(3, totalMarks);
            ps.setDate(4, java.sql.Date.valueOf(examDate));

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect("add-exam.jsp?success=1");
            } else {
                response.sendRedirect("add-exam.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("add-exam.jsp?error=1");
        }
    }
}

