package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.OrderDao;
import util.DBConnection;

import java.io.IOException;

@WebServlet("/updateOrderStatus")
public class OrderStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");

        OrderDao dao = new OrderDao(DBConnection.getConnection());
        boolean updated = dao.updateOrderStatus(orderId, status);

        if (updated) {
            response.sendRedirect("staff_dashboard.jsp?msg=updated");
        } else {
            response.sendRedirect("staff_dashboard.jsp?msg=error");
        }
    }
}
