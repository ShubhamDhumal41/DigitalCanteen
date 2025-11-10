package dao;

import java.sql.*;
import java.util.*;

import model.Order;
import model.OrderItem;

public class OrderDao {
    private Connection conn;

    public OrderDao(Connection conn) {
        this.conn = conn;
    }

    public boolean placeOrder(int userId, double totalAmount, Map<Integer, Integer> itemQtyMap) {
        String insertOrderSQL = "INSERT INTO orders (user_id, total_amount, order_status) VALUES (?, ?, 'Pending')";
        String insertItemSQL = "INSERT INTO order_items (order_id, item_id, quantity) VALUES (?, ?, ?)";

        try {
            conn.setAutoCommit(false);

            // Insert into orders table
            int orderId = -1;
            try (PreparedStatement ps = conn.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, userId);
                ps.setDouble(2, totalAmount);
                ps.executeUpdate();

                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        orderId = rs.getInt(1);
                    } else {
                        conn.rollback();
                        return false;
                    }
                }
            }

            // Insert into order_items
            try (PreparedStatement psItem = conn.prepareStatement(insertItemSQL)) {
                for (Map.Entry<Integer, Integer> entry : itemQtyMap.entrySet()) {
                    int itemId = entry.getKey();
                    int quantity = entry.getValue();

                    psItem.setInt(1, orderId);
                    psItem.setInt(2, itemId);
                    psItem.setInt(3, quantity);
                    psItem.addBatch();
                }
                psItem.executeBatch();
            }

            conn.commit();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            return false;
        } finally {
            try { conn.setAutoCommit(true); } catch (SQLException ex) { ex.printStackTrace(); }
        }
    }

    public ResultSet getAllPendingOrders() {
        String sql = "SELECT o.id AS order_id, u.name AS customer_name, o.total_amount, o.order_status, o.timestamp " +
                     "FROM orders o JOIN users u ON o.user_id = u.id " +
                     "WHERE o.order_status != 'Completed' ORDER BY o.timestamp ASC";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            return ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET order_status = ? WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public ResultSet getUserOrders(int userId) {
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY timestamp DESC";
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            return ps.executeQuery();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public int getOrderETA(int orderId) {
        int etaMinutes = 0;
        try {
            PreparedStatement currentPs = conn.prepareStatement("SELECT timestamp FROM orders WHERE id = ?");
            currentPs.setInt(1, orderId);
            ResultSet rsCurr = currentPs.executeQuery();
            if (!rsCurr.next()) return 0;

            Timestamp currentTime = rsCurr.getTimestamp("timestamp");

            String queueSql = "SELECT oi.quantity, mi.prep_time " +
                    "FROM orders o " +
                    "JOIN order_items oi ON o.id = oi.order_id " +
                    "JOIN menu_items mi ON oi.item_id = mi.id " +
                    "WHERE o.timestamp < ? AND o.order_status != 'Completed'";

            PreparedStatement queuePs = conn.prepareStatement(queueSql);
            queuePs.setTimestamp(1, currentTime);
            ResultSet rsQueue = queuePs.executeQuery();
            while (rsQueue.next()) {
                int qty = rsQueue.getInt("quantity");
                int prep = rsQueue.getInt("prep_time");
                etaMinutes += qty * prep;
            }

            String ownSql = "SELECT oi.quantity, mi.prep_time FROM order_items oi " +
                            "JOIN menu_items mi ON oi.item_id = mi.id WHERE oi.order_id = ?";
            PreparedStatement ownPs = conn.prepareStatement(ownSql);
            ownPs.setInt(1, orderId);
            ResultSet rsOwn = ownPs.executeQuery();
            while (rsOwn.next()) {
                etaMinutes += rsOwn.getInt("quantity") * rsOwn.getInt("prep_time");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return etaMinutes;
    }

    public Order getOrderById(int orderId) {
        String sql = "SELECT o.id, o.user_id, o.total_amount, o.order_status, o.timestamp, u.name FROM orders o JOIN users u ON o.user_id = u.id WHERE o.id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order order = new Order();
                    order.setId(rs.getInt("id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setCustomerName(rs.getString("name"));
                    order.setTotalAmount(rs.getDouble("total_amount"));
                    order.setOrderStatus(rs.getString("order_status"));
                    order.setTimestamp(rs.getTimestamp("timestamp"));
                    order.setUserName(rs.getString("name"));
                    return order;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT oi.item_id, m.name, oi.quantity, m.price FROM order_items oi JOIN menu_items m ON oi.item_id = m.id WHERE oi.order_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setItemId(rs.getInt("item_id"));
                    item.setItemName(rs.getString("name"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setPrice(rs.getDouble("price"));
                    items.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

}
