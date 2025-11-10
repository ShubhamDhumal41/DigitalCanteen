package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

import util.DBConnection;

@WebServlet("/UpdateMenuItemServlet")
public class UpdateMenuItemServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        int prepTime = Integer.parseInt(request.getParameter("prep_time"));
        String category = request.getParameter("category");
        boolean available = request.getParameter("available") != null;

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "UPDATE menu_items SET name = ?, price = ?, prep_time = ?,available = ?,category = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.setInt(3, prepTime);
            ps.setBoolean(4, available);
            ps.setString(5, category);
            ps.setInt(6, id);
            ps.executeUpdate();

            response.sendRedirect("add_menu.jsp?msg=updated");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("add_menu.jsp?msg=error");
        }
    }
}
