package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.UserDao;
import model.User;
import util.DBConnection;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role"); // fetched from form

        User user = new User(name, email, password, role);
//        user.setName(name);
//        user.setEmail(email);
//        user.setPassword(password);
//        user.setRole(role);

        UserDao dao = new UserDao(DBConnection.getConnection());
        boolean result = dao.registerUser(user);

        if (result) {
            response.sendRedirect("login.jsp?msg=success");
        } else {
            response.sendRedirect("register.jsp?msg=error");
        }
    }
}
