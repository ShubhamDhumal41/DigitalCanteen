package controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Cart;

@WebServlet("/RemoveFromCartServlet")
public class RemoveFromCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Get the item ID to remove
            int itemId = Integer.parseInt(request.getParameter("id"));

            // Get the session and cart-list
            HttpSession session = request.getSession();
            ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");

            if (cartList != null) {
                cartList.removeIf(c -> c.getId() == itemId);
                session.setAttribute("cart-list", cartList);
            }

            // Redirect back to cart page
            response.sendRedirect("cart.jsp?msg=removed");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?msg=error");
        }
    }
}
