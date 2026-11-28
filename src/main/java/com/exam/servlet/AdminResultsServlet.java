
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

@WebServlet("/admin-results")
public class AdminResultsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        List<Map<String, Object>> results = new ArrayList<>();

        String sql = "SELECT r.id, u.name, u.email, e.exam_name, " +
                "r.marks_obtained, r.total_marks, r.exam_date " +
                "FROM results r " +
                "JOIN users u ON r.user_id = u.id " +
                "JOIN exams e ON r.exam_id = e.id " +
                "ORDER BY r.id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> result = new HashMap<>();

                result.put("id", rs.getInt("id"));
                result.put("name", rs.getString("name"));
                result.put("email", rs.getString("email"));
                result.put("examName", rs.getString("exam_name"));
                result.put("marks", rs.getInt("marks_obtained"));
                result.put("totalMarks", rs.getInt("total_marks"));
                result.put("examDate", rs.getString("exam_date"));

                results.add(result);
            }

            request.setAttribute("results", results);

            request.getRequestDispatcher("admin-results.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to load results."
            );
        }
    }
}
