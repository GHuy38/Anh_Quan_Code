/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package shopping;

import utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class OrderDAO {
    public boolean checkOut(String username, Cart cart) throws Exception {
        boolean check = false;
        Connection conn = null;
        
        String sqlGetUser = "SELECT user_id FROM Users WHERE username=?";
        String sqlOrder = "INSERT INTO Orders(user_id, order_date, status, total_amount) VALUES(?, GETDATE(), 'PENDING', ?)";
        String sqlDetail = "INSERT INTO Order_Details(order_id, product_id, quantity, price_at_purchase) VALUES(?,?,?,?)";
        String sqlUpdateStock = "UPDATE Products SET stock_quantity = stock_quantity - ? WHERE product_id = ?";

        try {
            conn = DBUtils.getConnection();
            if (conn != null) {
                conn.setAutoCommit(false); // Bắt đầu Transaction

                // 1. Lấy user_id (INT) từ username
                int userId = -1;
                try (PreparedStatement ptmUser = conn.prepareStatement(sqlGetUser)) {
                    ptmUser.setString(1, username);
                    try (ResultSet rs = ptmUser.executeQuery()) {
                        if (rs.next()) userId = rs.getInt("user_id");
                    }
                }
                
                if (userId == -1) throw new Exception("Không tìm thấy user_id tương ứng!");

                // 2. Tạo Bill (Orders)
                int orderId = 0;
                try (PreparedStatement ptmOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS)) {
                    ptmOrder.setInt(1, userId);
                    ptmOrder.setDouble(2, cart.getTotal());
                    ptmOrder.executeUpdate();
                    
                    try (ResultSet rs = ptmOrder.getGeneratedKeys()) {
                        if (rs.next()) orderId = rs.getInt(1);
                    }
                }

                // 3. Insert Chi tiết đơn hàng và Trừ tồn kho
                for (Product p : cart.getCart().values()) {
                    int productId = Integer.parseInt(p.getId());
                    
                    try (PreparedStatement ptmDetail = conn.prepareStatement(sqlDetail)) {
                        ptmDetail.setInt(1, orderId);
                        ptmDetail.setInt(2, productId);
                        ptmDetail.setInt(3, p.getQuantity());
                        ptmDetail.setDouble(4, p.getPrice());
                        ptmDetail.executeUpdate();
                    }
                    
                    try (PreparedStatement ptmStock = conn.prepareStatement(sqlUpdateStock)) {
                        ptmStock.setInt(1, p.getQuantity());
                        ptmStock.setInt(2, productId);
                        ptmStock.executeUpdate();
                    }
                }
                
                conn.commit(); // Thành công tất cả thì Commit
                check = true;
            }
        } catch (Exception e) {
            if (conn != null) conn.rollback(); // Có lỗi thì Rollback không trừ tiền/trừ kho sai
            e.printStackTrace();
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
        return check;
    }
}