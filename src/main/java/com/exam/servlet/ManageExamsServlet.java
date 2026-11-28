
package com.exam.servlet;

import com.exam.connection.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/manage-exams")
public class ManageExamsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> exams = new ArrayList<>();

        String sql = "SELECT * FROM exams ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> exam = new HashMap<>();

                exam.put("id", rs.getInt("id"));
                exam.put("examName", rs.getString("exam_name"));
                exam.put("duration", rs.getInt("duration"));
                exam.put("totalMarks", rs.getInt("total_marks"));
                exam.put("examDate", rs.getDate("exam_date"));

                exams.add(exam);
            }

            request.setAttribute("exams", exams);
            request.getRequestDispatcher("manage-exams.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unable to load exams.");
        }
    }
}
