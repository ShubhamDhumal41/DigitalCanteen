package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import util.DBConnection;
import model.User;

import java.io.IOException;
import java.sql.*;

import dao.OrderDao;

@WebServlet("/printInvoice")
public class PrintInvoiceServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int orderId = Integer.parseInt(request.getParameter("id"));

        try (Connection conn = DBConnection.getConnection()) {
            // Check if order belongs to current user
            String sql = "SELECT * FROM orders WHERE id = ? AND user_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, orderId);
            ps.setInt(2, user.getId());
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                request.setAttribute("order_id", rs.getInt("id"));
                request.setAttribute("total_amount", rs.getDouble("total_amount"));
                request.setAttribute("status", rs.getString("order_status"));
                request.setAttribute("timestamp", rs.getTimestamp("timestamp"));
                
                int eta = new OrderDao(conn).getOrderETA(orderId);
                request.setAttribute("eta", eta);

                // Forward to JSP to display invoice
                request.getRequestDispatcher("invoice.jsp").forward(request, response);
            } else {
                response.sendRedirect("user_orders.jsp?msg=unauthorized");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
