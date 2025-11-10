package controller;

import dao.OrderDao;
import util.DBConnection;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import jakarta.servlet.ServletException;

@WebServlet("/liveQueue")
public class LiveQueueServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        try {
            OrderDao dao = new OrderDao(DBConnection.getConnection());
            ResultSet rs = dao.getAllPendingOrders();

            StringBuilder json = new StringBuilder("[");
            boolean first = true;

            while (rs != null && rs.next()) {
                if (!first) json.append(",");
                json.append("{")
                    .append("\"order_id\":").append(rs.getInt("order_id")).append(",")
                    .append("\"customer_name\":\"").append(rs.getString("customer_name")).append("\",")
                    .append("\"total_amount\":").append(rs.getDouble("total_amount")).append(",")
                    .append("\"order_status\":\"").append(rs.getString("order_status")).append("\",")
                    .append("\"timestamp\":\"").append(rs.getTimestamp("timestamp")).append("\"")
                    .append("}");
                first = false;
            }
            json.append("]");

            out.print(json.toString());
            out.flush();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
