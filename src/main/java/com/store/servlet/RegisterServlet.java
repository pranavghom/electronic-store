package com.store.servlet;

import com.store.dao.UserDAO;
import com.store.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User(name, email, password, "CUSTOMER");
        UserDAO dao = new UserDAO();
        boolean success = dao.registerUser(user);

        HttpSession session = request.getSession();
        if (success) {
            session.setAttribute("succMsg", "Registration Successful! Please Login.");
            response.sendRedirect("login.jsp");
        } else {
            session.setAttribute("errorMsg", "Registration Failed! Email may already exist.");
            response.sendRedirect("register.jsp");
        }
    }
}
