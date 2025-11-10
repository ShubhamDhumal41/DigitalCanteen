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

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            int itemId = Integer.parseInt(request.getParameter("id"));

            HttpSession session = request.getSession();
            ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");

            if (cartList != null && action != null) {
                for (int i = 0; i < cartList.size(); i++) {
                    if (cartList.get(i).getId() == itemId) {
                        if (action.equals("inc")) {
                            cartList.get(i).setQuantity(cartList.get(i).getQuantity() + 1);
                        } else if (action.equals("dec")) {
                            int qty = cartList.get(i).getQuantity() - 1;
                            if (qty <= 0) {
                                cartList.remove(i);
                            } else {
                                cartList.get(i).setQuantity(qty);
                            }
                        }
                        break;
                    }
                }
                session.setAttribute("cart-list", cartList);
            }

            response.sendRedirect("cart.jsp?msg=updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?msg=error");
        }
    }
}
