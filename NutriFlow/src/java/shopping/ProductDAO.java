package shopping;

import utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {
    
    public List<Product> getAllProduct() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT product_id, name, description, price, stock_quantity, image_url FROM Products WHERE stock_quantity > 0";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(sql);
             ResultSet rs = ptm.executeQuery()) {
            while (rs.next()) {
                list.add(new Product(
                    String.valueOf(rs.getInt("product_id")), rs.getString("name"),
                    rs.getString("description"), rs.getDouble("price"),
                    rs.getInt("stock_quantity"), rs.getString("image_url")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public List<Product> getProductByName(String search) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT product_id, name, description, price, stock_quantity, image_url FROM Products WHERE stock_quantity > 0 AND name LIKE ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(sql)) {
            ptm.setString(1, "%" + search + "%");
            try (ResultSet rs = ptm.executeQuery()) {
                while (rs.next()) {
                    list.add(new Product(
                        String.valueOf(rs.getInt("product_id")), rs.getString("name"),
                        rs.getString("description"), rs.getDouble("price"),
                        rs.getInt("stock_quantity"), rs.getString("image_url")
                    ));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public Product getProductById(String id) {
        String sql = "SELECT product_id, name, description, price, stock_quantity, image_url FROM Products WHERE product_id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(sql)) {
            ptm.setString(1, id);
            try (ResultSet rs = ptm.executeQuery()) {
                if (rs.next()) {
                    return new Product(
                        String.valueOf(rs.getInt("product_id")), rs.getString("name"),
                        rs.getString("description"), rs.getDouble("price"),
                        rs.getInt("stock_quantity"), rs.getString("image_url")
                    );
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
}