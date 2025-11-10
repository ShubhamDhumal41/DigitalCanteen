package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

import util.DBConnection;

@WebServlet("/AddMenuItemServlet")
public class AddMenuItemServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        int prepTime = Integer.parseInt(request.getParameter("prep_time"));
        String category = request.getParameter("category");

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "INSERT INTO menu_items (name, price, prep_time, category) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setInt(3, prepTime);
            ps.setString(4, category);
            ps.executeUpdate();

            response.sendRedirect("add_menu.jsp?msg=added");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("add_menu.jsp?msg=error");
        }
    }
}

