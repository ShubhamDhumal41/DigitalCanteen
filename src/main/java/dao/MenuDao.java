package dao;

import java.sql.*;
import java.util.*;
import model.MenuItem;

public class MenuDao {
    private Connection conn;

    public MenuDao(Connection conn) {
        this.conn = conn;
    }

    public List<MenuItem> getAllAvailableItems() {
        List<MenuItem> list = new ArrayList<>();
        String sql = "SELECT * FROM menu_items WHERE available = TRUE";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                MenuItem item = new MenuItem();
                item.setId(rs.getInt("id"));
                item.setName(rs.getString("name"));
                item.setPrice(rs.getDouble("price"));
                item.setPrepTime(rs.getInt("prep_time"));
                item.setAvailable(rs.getBoolean("available"));
                list.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
