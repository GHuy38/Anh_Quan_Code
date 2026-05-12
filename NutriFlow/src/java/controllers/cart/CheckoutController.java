/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controllers.cart;



import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import shopping.Cart;
import shopping.OrderDAO;
import user.UserDTO;

@WebServlet(name = "CheckoutController", urlPatterns = {"/CheckoutController"})
public class CheckoutController extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = "viewCart.jsp";
        try {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("LOGIN_USER") == null) {
                // Đá về trang đăng nhập nếu cố tình lách luật gọi link
                request.setAttribute("ERROR_MESSAGE", "Vui lòng đăng nhập để thanh toán!");
                url = "login.jsp";
            } else {
                UserDTO user = (UserDTO) session.getAttribute("LOGIN_USER");
                Cart cart = (Cart) session.getAttribute("CART");
                
                if (cart == null || cart.getCart().isEmpty()) {
                    request.setAttribute("ERROR_MESSAGE", "Giỏ hàng trống!");
                } else {
                    OrderDAO dao = new OrderDAO();
                    if (dao.checkOut(user.getUserID(), cart)) {
                        session.removeAttribute("CART");
                        request.setAttribute("MESSAGE", "Đặt hàng thành công! Kiện hàng đang được đóng gói.");
                        url = "ShoppingController";
                    } else {
                        request.setAttribute("ERROR_MESSAGE", "Hệ thống bận, vui lòng thử lại!");
                    }
                }
            }
        } catch (Exception e) {
            log("Error at CheckoutController: " + e.toString());
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
}