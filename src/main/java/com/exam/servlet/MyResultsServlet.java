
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

@WebServlet("/my-results")
public class MyResultsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        List<Map<String, Object>> results = new ArrayList<>();

        String sql = "SELECT e.exam_name, r.marks_obtained, " +
                "r.total_marks, r.exam_date " +
                "FROM results r " +
                "JOIN exams e ON r.exam_id = e.id " +
                "WHERE r.user_id = ? " +
                "ORDER BY r.id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> result = new HashMap<>();

                    result.put("exam_name", rs.getString("exam_name"));
                    result.put("marks_obtained",
                            rs.getInt("marks_obtained"));
                    result.put("total_marks",
                            rs.getInt("total_marks"));
                    result.put("exam_date", rs.getDate("exam_date"));

                    results.add(result);
                }
            }

            request.setAttribute("results", results);

            request.getRequestDispatcher("my-results.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Unable to load exam results.", e);
        }
    }
}
