package com.store.servlet;

import com.store.dao.ProductDAO;
import com.store.model.CartItem;
import com.store.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        int productId = Integer.parseInt(request.getParameter("id"));

        HttpSession session = request.getSession();
        List<CartItem> cartList = (List<CartItem>) session.getAttribute("cartList");

        if (cartList == null) {
            cartList = new ArrayList<>();
            session.setAttribute("cartList", cartList);
        }

        ProductDAO productDAO = new ProductDAO();

        if ("add".equalsIgnoreCase(action)) {
            boolean exists = false;
            for (CartItem item : cartList) {
                if (item.getProduct().getId() == productId) {
                    item.setQuantity(item.getQuantity() + 1);
                    exists = true;
                    break;
                }
            }
            if (!exists) {
                Product product = productDAO.getProductById(productId);
                if (product != null) {
                    cartList.add(new CartItem(product, 1));
                }
            }
            session.setAttribute("succMsg", "Item added to your cart!");
            response.sendRedirect("index.jsp");

        } else if ("update".equalsIgnoreCase(action)) {
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            for (CartItem item : cartList) {
                if (item.getProduct().getId() == productId) {
                    if (quantity > 0) {
                        item.setQuantity(quantity);
                    } else {
                        cartList.remove(item);
                    }
                    break;
                }
            }
            response.sendRedirect("cart.jsp");

        } else if ("remove".equalsIgnoreCase(action)) {
            cartList.removeIf(item -> item.getProduct().getId() == productId);
            session.setAttribute("succMsg", "Item removed from cart.");
            response.sendRedirect("cart.jsp");
        }
    }
}
