package com.foodorder.controllers;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.foodorder.model.User;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public static class CartItem {
        private int quantity;
        private BigDecimal price;
        public CartItem(int quantity, BigDecimal price) { this.quantity = quantity; this.price = price; }
        public int getQuantity() { return quantity; }
        public void setQuantity(int quantity) { this.quantity = quantity; }
        public BigDecimal getPrice() { return price; }
        public BigDecimal getTotal() { return price.multiply(BigDecimal.valueOf(quantity)); }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null) cart = new HashMap<>();

        String action = req.getParameter("action");
        int foodId = Integer.parseInt(req.getParameter("foodId"));
        BigDecimal price = new BigDecimal(req.getParameter("price"));

        if ("add".equals(action)) {
            CartItem item = cart.get(foodId);
            if (item == null) {
                cart.put(foodId, new CartItem(1, price));
            } else {
                item.setQuantity(item.getQuantity() + 1);
            }
        } else if ("remove".equals(action)) {
            cart.remove(foodId);
        } else if ("update".equals(action)) {
            int qty = Integer.parseInt(req.getParameter("quantity"));
            if (qty <= 0) cart.remove(foodId);
            else {
                CartItem item = cart.get(foodId);
                if (item != null) item.setQuantity(qty);
            }
        }
        session.setAttribute("cartMessage", "✅ Item added to cart!");
        session.setAttribute("cart", cart);
        resp.sendRedirect(req.getContextPath() + "/user/food");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/pages/user/cart.jsp").forward(req, resp);
    }
}

