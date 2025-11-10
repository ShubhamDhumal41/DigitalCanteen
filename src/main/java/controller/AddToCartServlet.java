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

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Read item data from request
            int itemId = Integer.parseInt(request.getParameter("itemId"));
            String itemName = request.getParameter("itemName");
            double itemPrice = Double.parseDouble(request.getParameter("itemPrice"));

            // Get session
            HttpSession session = request.getSession();
            ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");

            if (cartList == null) {
                // If no cart yet, create new
                cartList = new ArrayList<>();
                Cart cart = new Cart(itemId, itemName, itemPrice, 1);
                cartList.add(cart);
                session.setAttribute("cart-list", cartList);
            } else {
                boolean exist = false;
                for (Cart c : cartList) {
                    if (c.getId() == itemId) {
                        c.setQuantity(c.getQuantity() + 1);
                        exist = true;
                        break;
                    }
                }
                if (!exist) {
                    Cart cart = new Cart(itemId, itemName, itemPrice, 1);
                    cartList.add(cart);
                }
                session.setAttribute("cart-list", cartList);
            }

            response.sendRedirect("menu.jsp?msg=added");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("menu.jsp?msg=error");
        }
    }
}
