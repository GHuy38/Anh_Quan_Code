package controllers.product;

import shopping.Product;
import shopping.ProductDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "DetailController", urlPatterns = {"/DetailController"})
public class DetailController extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try {
            String id = request.getParameter("id");
            ProductDAO dao = new ProductDAO();
            Product product = dao.getProductById(id);
            
            if (product != null) {
                request.setAttribute("PRODUCT", product);
                request.getRequestDispatcher("productDetail.jsp").forward(request, response);
            } else {
                response.sendRedirect("MainController?action=GoShopping"); // Không thấy thì về trang chủ
            }
        } catch (Exception e) {
            log("Error at DetailController: " + e.toString());
        }
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
}