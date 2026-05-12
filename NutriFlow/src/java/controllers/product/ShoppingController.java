/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controllers.product;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import shopping.Product;
import shopping.ProductDAO;

@WebServlet(name = "ShoppingController", urlPatterns = {"/ShoppingController"})
public class ShoppingController extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8"); // Bắt buộc để search được Tiếng Việt
        response.setContentType("text/html;charset=UTF-8");
        
        try {
            String txtSearch = request.getParameter("txtSearch");
            ProductDAO dao = new ProductDAO();
            List<Product> listProduct;
            
            // Nếu có gõ chữ vào ô search thì tìm theo chữ, không thì in ra tất cả
            if (txtSearch == null || txtSearch.trim().isEmpty()) {
                listProduct = dao.getAllProduct();
            } else {
                listProduct = dao.getProductByName(txtSearch);
            }
            
            request.setAttribute("LIST_PRODUCT", listProduct);
        } catch (Exception e) {
            log("Error at ShoppingController: " + e.toString());
        } finally {
            request.getRequestDispatcher("shopping.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
}