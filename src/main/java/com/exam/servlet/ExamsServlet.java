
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
import java.util.List;
import java.util.Map;
import java.util.HashMap;

@WebServlet("/exams")
public class ExamsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> exams = new ArrayList<>();

        String sql = "SELECT * FROM exams";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Map<String, Object> exam = new HashMap<>();

                exam.put("id", rs.getInt("id"));
                exam.put("exam_name", rs.getString("exam_name"));
                exam.put("duration", rs.getInt("duration"));
                exam.put("total_marks", rs.getInt("total_marks"));
                exam.put("exam_date", rs.getDate("exam_date"));

                exams.add(exam);
            }

            request.setAttribute("exams", exams);
            System.out.println("Total exams fetched: " + exams.size());

            request.getRequestDispatcher("available-exams.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/plain");
            response.getWriter().println(
                    "Error loading exams: " + e.getMessage()
            );
        }
    }
}


