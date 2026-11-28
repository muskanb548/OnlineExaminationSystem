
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

@WebServlet("/edit-exam")
public class EditExamServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        System.out.println("Session exists: " + (session != null));

        if (session != null) {
            System.out.println("User Role: " + session.getAttribute("role"));
        }
        System.out.println("Edit Session ID: " +
                (session != null ? session.getId() : "NO SESSION"));

        if (session == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String examName = request.getParameter("examName");
            int duration = Integer.parseInt(request.getParameter("duration"));
            int totalMarks = Integer.parseInt(request.getParameter("totalMarks"));
            String examDate = request.getParameter("examDate");

            String sql = "UPDATE exams SET exam_name=?, duration=?, total_marks=?, exam_date=? WHERE id=?";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, examName);
                ps.setInt(2, duration);
                ps.setInt(3, totalMarks);
                ps.setDate(4, java.sql.Date.valueOf(examDate));
                ps.setInt(5, id);

                int result = ps.executeUpdate();

                if (result > 0) {
                    response.sendRedirect("manage-exams?updated=1");
                } else {
                    response.sendRedirect("manage-exams?error=1");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-exams?error=1");
        }
    }
}

