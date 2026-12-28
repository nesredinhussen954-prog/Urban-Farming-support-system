package com.urbanfarming.servlet;
import com.urbanfarming.model.User;
import com.urbanfarming.util.DBConnection;
import com.urbanfarming.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email=request.getParameter("email");
        String password=request.getParameter("password");
        String sql="SELECT id,full_name,email,role FROM users WHERE email=? AND password_hash=?";
        try(Connection con=DBConnection.getConnection(); PreparedStatement ps=con.prepareStatement(sql)){
            ps.setString(1,email); ps.setString(2,PasswordUtil.sha256(password));
            try(ResultSet rs=ps.executeQuery()){
                if(rs.next()){
                    HttpSession session=request.getSession(true);
                    session.setAttribute("user",new User(rs.getInt("id"),rs.getString("full_name"),rs.getString("email"),rs.getString("role")));
                    response.sendRedirect(request.getContextPath()+"/dashboard");
                } else {
                    request.setAttribute("error","Incorrect email or password.");
                    request.getRequestDispatcher("/index.jsp").forward(request,response);
                }
            }
        } catch(SQLException e){ throw new ServletException("Database login failed. Check DBConnection settings.",e); }
    }
}