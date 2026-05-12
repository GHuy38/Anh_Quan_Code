/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package user;

import utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    private static final String LOGIN = "SELECT username, full_name, role FROM Users WHERE username=? AND password=?";
    private static final String SEARCH = "SELECT username, full_name, role FROM Users WHERE full_name LIKE ?";
    private static final String UPDATE = "UPDATE Users SET full_name=?, role=? WHERE username=?";
    private static final String DELETE = "DELETE FROM Users WHERE username=?";
    private static final String INSERT = "INSERT INTO Users(username, full_name, role, password) VALUES(?,?,?,?)";

    // Hàm phụ trợ map Role: DB(ADMIN) <-> App(AD)
    private String mapRoleToApp(String dbRole) { return "ADMIN".equals(dbRole) ? "AD" : "US"; }
    private String mapRoleToDB(String appRole) { return "AD".equals(appRole) ? "ADMIN" : "CUSTOMER"; }

    public UserDTO checkLogin(String userID, String password) throws SQLException {
        UserDTO user = null;
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(LOGIN)) {
            ptm.setString(1, userID);
            ptm.setString(2, password);
            try (ResultSet rs = ptm.executeQuery()) {
                if (rs.next()) {
                    String fullName = rs.getString("full_name");
                    String roleID = mapRoleToApp(rs.getString("role"));
                    user = new UserDTO(userID, fullName, roleID, "***");
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return user;
    }

    public List<UserDTO> getListUser(String search) throws SQLException {
        List<UserDTO> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(SEARCH)) {
            ptm.setString(1, "%" + search + "%");
            try (ResultSet rs = ptm.executeQuery()) {
                while (rs.next()) {
                    String userID = rs.getString("username");
                    String fullName = rs.getString("full_name");
                    String roleID = mapRoleToApp(rs.getString("role"));
                    list.add(new UserDTO(userID, fullName, roleID, "***"));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public boolean insert(UserDTO user) throws SQLException, Exception {
        boolean check = false;
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(INSERT)) {
            ptm.setString(1, user.getUserID());
            ptm.setString(2, user.getFullName());
            ptm.setString(3, mapRoleToDB(user.getRoleID()));
            ptm.setString(4, user.getPassword());
            check = ptm.executeUpdate() > 0;
        } catch (Exception e) { throw e; } // Đẩy lỗi ra để Controller check duplicate
        return check;
    }

    public boolean update(UserDTO user) throws SQLException {
        boolean check = false;
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(UPDATE)) {
            ptm.setString(1, user.getFullName());
            ptm.setString(2, mapRoleToDB(user.getRoleID()));
            ptm.setString(3, user.getUserID());
            check = ptm.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return check;
    }

    public boolean delete(String userID) throws SQLException {
        boolean check = false;
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ptm = conn.prepareStatement(DELETE)) {
            ptm.setString(1, userID);
            check = ptm.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return check;
    }
}