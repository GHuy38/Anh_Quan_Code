package controllers.auth;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import user.UserDAO;
import user.UserDTO;

@WebServlet(name = "LoginController", urlPatterns = {"/LoginController"})
public class LoginController extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String loginType = request.getParameter("loginType"); // ADMIN hoặc CUSTOMER
        String url = ("ADMIN".equals(loginType)) ? "admin_login.jsp" : "login.jsp";
        
        try {
            String userID = request.getParameter("userID");
            String password = request.getParameter("password");
            UserDAO dao = new UserDAO();
            UserDTO loginUser = dao.checkLogin(userID, password);
            
            if (loginUser != null) {
                String roleID = loginUser.getRoleID();
                
                if ("ADMIN".equals(loginType)) {
                    if ("AD".equals(roleID)) {
                        HttpSession session = request.getSession();
                        session.setAttribute("LOGIN_USER", loginUser);
                        url = "MainController?action=Search"; // Vào trang quản lý
                    } else {
                        request.setAttribute("ERROR_MESSAGE", "Bạn không có quyền truy cập trang Quản Trị!");
                    }
                } else {
                    // Luồng CUSTOMER (cho phép cả Admin mua hàng nếu muốn)
                    HttpSession session = request.getSession();
                    session.setAttribute("LOGIN_USER", loginUser);
                    url = "MainController?action=GoShopping"; // Mua hàng
                }
            } else {
                request.setAttribute("ERROR_MESSAGE", "Sai tên đăng nhập hoặc mật khẩu!");
            }
        } catch (Exception e) {
            log("Error at LoginController: " + e.toString());
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
}