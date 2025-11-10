package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.MenuDao;
import dao.OrderDao;
import model.*;

import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.util.*;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // Get cart details from form
            String[] itemIds = request.getParameterValues("itemIds");
            if (itemIds == null || itemIds.length == 0) {
                response.sendRedirect("cart-checkout.jsp?msg=empty");
                return;
            }

            Map<Integer, Integer> itemQtyMap = new HashMap<>();
            for (String itemIdStr : itemIds) {
                int itemId = Integer.parseInt(itemIdStr);
                String qtyParam = request.getParameter("qty_" + itemId);
                if (qtyParam != null && !qtyParam.isEmpty()) {
                    int qty = Integer.parseInt(qtyParam);
                    if (qty > 0) {
                        itemQtyMap.put(itemId, qty);
                    }
                }
            }

            if (itemQtyMap.isEmpty()) {
                response.sendRedirect("cart-checkout.jsp?msg=empty");
                return;
            }

            double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));

            // Save the order
            Connection conn = DBConnection.getConnection();
            OrderDao orderDao = new OrderDao(conn);
            boolean success = orderDao.placeOrder(user.getId(), totalAmount, itemQtyMap);

            if (success) {
                // Clear cart in session
                session.removeAttribute("cart-list");
                response.sendRedirect("user_dashboard.jsp?msg=order_placed");
            } else {
                response.sendRedirect("cart-checkout.jsp?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart-checkout.jsp?msg=error");
        }
    }
}
