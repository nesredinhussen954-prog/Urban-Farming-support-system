package com.urbanfarming.servlet;
import com.urbanfarming.model.User;
import com.urbanfarming.util.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
@WebServlet("/plots")
public class PlotServlet extends HttpServlet {
 @Override protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
  User user=(User)req.getSession().getAttribute("user");
  List<Map<String,Object>> plots=new ArrayList<>();
  String sql=user.getRole().equals("ADMIN")||user.getRole().equals("MANAGER")
    ?"SELECT p.*,u.full_name FROM plots p JOIN users u ON p.farmer_id=u.id ORDER BY p.id DESC"
    :"SELECT p.*,u.full_name FROM plots p JOIN users u ON p.farmer_id=u.id WHERE p.farmer_id=? ORDER BY p.id DESC";
  try(Connection c=DBConnection.getConnection();PreparedStatement ps=c.prepareStatement(sql)){
   if(!(user.getRole().equals("ADMIN")||user.getRole().equals("MANAGER")))ps.setInt(1,user.getId());
   try(ResultSet rs=ps.executeQuery()){while(rs.next()){
    Map<String,Object> p=new HashMap<>();p.put("id",rs.getInt("id"));p.put("name",rs.getString("plot_name"));
    p.put("location",rs.getString("location"));p.put("area",rs.getBigDecimal("area_m2"));p.put("soil",rs.getString("soil_type"));p.put("farmer",rs.getString("full_name"));plots.add(p);
   }}
  }catch(SQLException e){throw new ServletException(e);}
  req.setAttribute("plots",plots);req.getRequestDispatcher("/plots.jsp").forward(req,resp);
 }
 @Override protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
  User user=(User)req.getSession().getAttribute("user");
  if(!user.getRole().equals("FARMER")){resp.sendError(403,"Only farmers can add plots in this starter.");return;}
  String sql="INSERT INTO plots(farmer_id,plot_name,location,area_m2,soil_type) VALUES(?,?,?,?,?)";
  try(Connection c=DBConnection.getConnection();PreparedStatement ps=c.prepareStatement(sql)){
   ps.setInt(1,user.getId());ps.setString(2,req.getParameter("plotName"));ps.setString(3,req.getParameter("location"));
   ps.setBigDecimal(4,new java.math.BigDecimal(req.getParameter("area")));ps.setString(5,req.getParameter("soilType"));ps.executeUpdate();
  }catch(SQLException|NumberFormatException e){throw new ServletException("Could not save plot. Check the entered area and database.",e);}
  resp.sendRedirect(req.getContextPath()+"/plots");
 }
}