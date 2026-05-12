package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtils {

    private static final String DB_NAME = "NutriOverflow";
    private static final String USER_NAME = "sa"; // Đảm bảo đúng tên đăng nhập SQL Server của bạn (thường là sa)
    private static final String PASSWORD = "12345"; // Đảm bảo đúng mật khẩu SQL Server của bạn

    public static Connection getConnectionV1() throws ClassNotFoundException, SQLException {
        Connection conn = null;
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        String url = "jdbc:sqlserver://localhost:1433;databaseName=" + DB_NAME;
        conn = DriverManager.getConnection(url, USER_NAME, PASSWORD);
        return conn;
    }

    // Sửa lại hàm này để dùng thẳng V1 (sửa xong nó sẽ áp dụng cho toàn bộ DAO)
    public static Connection getConnection() throws Exception {
        return getConnectionV1();
    }
}