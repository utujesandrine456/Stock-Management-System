package com.stock.servlet;

import com.stock.dao.ProductDAO;
import com.stock.model.Product;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "AddProductServlet", urlPatterns = "/add-product")
public class AddProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect to form page
        response.sendRedirect("index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form data
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double price = Double.parseDouble(request.getParameter("price"));

            // Create and save product
            Product product = new Product(name, description, quantity, price);
            Long productId = productDAO.saveProduct(product);

            if (productId != null) {
                // Success - redirect to dashboard
                response.sendRedirect("dashboard.jsp?success=Product added successfully! ID: " + productId);
            } else {
                // Error - back to form
                response.sendRedirect("index.jsp?error=Failed to save product");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=Error: " + e.getMessage());
        }
    }
}