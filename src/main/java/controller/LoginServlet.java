package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.UserDao;
import model.User;
import util.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDao dao = new UserDao(DBConnection.getConnection());
        User user = dao.loginUser(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            if ("staff".equals(user.getRole())) {
                response.sendRedirect("staff_dashboard.jsp");
            } else {
                response.sendRedirect("menu.jsp");
            }
        } else {
            response.sendRedirect("login.jsp?msg=error");
        }
    }
}
