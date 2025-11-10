package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

import dao.OrderDao;
import model.*;
import util.DBConnection;

import java.io.*;
import java.sql.Connection;
import java.util.List;

@WebServlet("/InvoiceServlet")
public class InvoiceServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String orderIdStr = request.getParameter("orderId");
        if (orderIdStr == null) {
            response.sendRedirect("user_orders.jsp?msg=invalid");
            return;
        }

        int orderId = Integer.parseInt(orderIdStr);

        Connection conn = DBConnection.getConnection();
        OrderDao orderDao = new OrderDao(conn);

        // Get order details
        Order order = orderDao.getOrderById(orderId);
        List<OrderItem> items = orderDao.getOrderItems(orderId);

        if (order == null || items == null) {
            response.sendRedirect("user_orders.jsp?msg=notfound");
            return;
        }

        // PDF generation
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=invoice_" + orderId + ".pdf");

        try {
            OutputStream out = response.getOutputStream();
            Document document = new Document();
            PdfWriter.getInstance(document, out);

            document.open();

            // Header
            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20);
            Paragraph title = new Paragraph("Digital Canteen - Order Invoice", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);

            document.add(new Paragraph("Order ID: " + order.getId()));
            document.add(new Paragraph("Customer Name: " + order.getCustomerName()));
            document.add(new Paragraph("Date: " + order.getTimestamp()));
            document.add(new Paragraph("Status: " + order.getOrderStatus()));
            document.add(new Paragraph(" ")); // spacer

            // Table
            PdfPTable table = new PdfPTable(4);
            table.setWidthPercentage(100);
            table.addCell("Item Name");
            table.addCell("Price (₹)");
            table.addCell("Quantity");
            table.addCell("Subtotal (₹)");

            double grandTotal = 0.0;
            for (OrderItem item : items) {
                table.addCell(item.getItemName());
                table.addCell(String.format("%.2f", item.getPrice()));
                table.addCell(String.valueOf(item.getQuantity()));
                double subtotal = item.getPrice() * item.getQuantity();
                table.addCell(String.format("%.2f", subtotal));
                grandTotal += subtotal;
            }

            document.add(table);

            document.add(new Paragraph(" "));
            Paragraph totalPara = new Paragraph("Grand Total: ₹" + String.format("%.2f", grandTotal));
            totalPara.setAlignment(Element.ALIGN_RIGHT);
            document.add(totalPara);

            document.close();
            out.flush();
            out.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("user_orders.jsp?msg=error");
        }
    }
}
