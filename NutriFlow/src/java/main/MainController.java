package main;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "MainController", urlPatterns = {"/MainController"})
public class MainController extends HttpServlet {
    private static final String DEFAULT_PAGE = "ShoppingController";
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String url = DEFAULT_PAGE;
        try {
            String action = request.getParameter("action");
            if (action == null) {
                url = DEFAULT_PAGE;
            } else {
                switch (action) {
                    case "Login": url = "LoginController"; break;
                    case "Logout": url = "LogoutController"; break;
                    case "GoShopping": url = "ShoppingController"; break;
                    case "Add": url = "AddController"; break;
                    case "ViewCart": url = "viewCart.jsp"; break;
                    case "Edit": url = "EditController"; break;
                    case "Detail": url = "DetailController"; break;
                    case "Remove": url = "RemoveController"; break;
                    case "Checkout": url = "CheckoutController"; break;
                    case "Search": url = "SearchController"; break;
                    case "Create": url = "CreateController"; break;
                    case "Update": url = "UpdateController"; break;
                    case "Delete": url = "DeleteController"; break;
                    case "Register": url = "RegisterController"; break;
                }
            }
        } catch (Exception e) {
            log("Error at MainController: " + e.toString());
        } finally {
            request.getRequestDispatcher(url).forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
}