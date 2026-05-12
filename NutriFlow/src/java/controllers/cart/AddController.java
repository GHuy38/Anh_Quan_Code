package controllers.cart;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import shopping.Cart;
import shopping.Product;

@WebServlet(name = "AddController", urlPatterns = {"/AddController"})
public class AddController extends HttpServlet {
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String url = "ShoppingController"; 
        
        try {
            String strProduct = request.getParameter("product");
            if (strProduct != null) {
                String[] arrProduct = strProduct.split("-");
                String id = arrProduct[0];
                String name = arrProduct[1];
                double price = Double.parseDouble(arrProduct[2]);
                int quantity = Integer.parseInt(request.getParameter("quantity"));

                HttpSession session = request.getSession();
                Cart cart = (Cart) session.getAttribute("CART");
                if (cart == null) {
                    cart = new Cart();
                }

                Product product = new Product();
                product.setId(id);
                product.setName(name);
                product.setPrice(price);
                product.setQuantity(quantity);

                if (cart.add(product)) {
                    session.setAttribute("CART", cart);
                    request.setAttribute("MESSAGE", "Đã thêm " + quantity + " " + name + " vào giỏ hàng!");
                }
            }
        } catch (Exception e) {
            log("Error at AddController: " + e.toString()); 
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException { 
        processRequest(request, response); 
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException { 
        processRequest(request, response); 
    }
}