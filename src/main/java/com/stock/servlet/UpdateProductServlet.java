package com.stock.servlet;

import com.stock.dao.ProductDAO;
import com.stock.model.Product;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "UpdateProductServlet", urlPatterns = "/update-product")
public class UpdateProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Long id = Long.parseLong(request.getParameter("id"));
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double price = Double.parseDouble(request.getParameter("price"));

            Product product = productDAO.getProductById(id);
            if (product != null) {
                product.setName(name);
                product.setDescription(description);
                product.setQuantity(quantity);
                product.setPrice(price);

                productDAO.updateProduct(product);
                response.sendRedirect("dashboard.jsp?success=Product updated successfully!");
            } else {
                response.sendRedirect("dashboard.jsp?error=Product not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=Error updating product: " + e.getMessage());
        }
    }
}