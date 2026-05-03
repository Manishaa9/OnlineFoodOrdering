package com.foodorder.controllers;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.*;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.foodorder.config.DBConfig;
import com.foodorder.controllers.CartServlet.CartItem;
import com.foodorder.model.User;

@WebServlet("/placeOrder")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User user = (User) session.getAttribute("loggedUser");

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/user/food");
            return;
        }

        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : cart.values()) {
            total = total.add(item.getTotal());
        }

        Connection con = null;
        try {
            con = DBConfig.getConnection();
            con.setAutoCommit(false);

            PreparedStatement psOrder = con.prepareStatement(
                "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, 'completed')",
                Statement.RETURN_GENERATED_KEYS);
            psOrder.setInt(1, user.getId());
            psOrder.setBigDecimal(2, total);
            psOrder.executeUpdate();

            ResultSet rsKeys = psOrder.getGeneratedKeys();
            int orderId = 0;
            if (rsKeys.next()) orderId = rsKeys.getInt(1);

            PreparedStatement psItem = con.prepareStatement(
                "INSERT INTO order_items (order_id, food_item_id, quantity, price) VALUES (?, ?, ?, ?)");
            for (Map.Entry<Integer, CartItem> entry : cart.entrySet()) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, entry.getKey());
                psItem.setInt(3, entry.getValue().getQuantity());
                psItem.setBigDecimal(4, entry.getValue().getPrice());
                psItem.addBatch();
            }
            psItem.executeBatch();
            con.commit();

            session.removeAttribute("cart");
            resp.sendRedirect(req.getContextPath() + "/user/orderHistory");
        } catch (SQLException e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/user/food?error=orderFailed");
        } finally {
            if (con != null) try { con.close(); } catch (SQLException e) {}
        }
    }
}