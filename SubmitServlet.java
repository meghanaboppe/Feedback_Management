package com.app;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/submit")
public class SubmitServlet extends HttpServlet {

 protected void doPost(HttpServletRequest req, HttpServletResponse resp)
 throws ServletException, IOException {

  try {
   Class.forName("com.mysql.cj.jdbc.Driver");

   Connection con = DriverManager.getConnection(
     "jdbc:mysql://localhost:3306/feedbackdb",
     "root",
     "Megha@2004"
   );

   PreparedStatement ps = con.prepareStatement(
     "insert into feedback(name,email,course,rating,comments) values(?,?,?,?,?)"
   );

   ps.setString(1, req.getParameter("name"));
   ps.setString(2, req.getParameter("email"));
   ps.setString(3, req.getParameter("course"));
   ps.setInt(4, Integer.parseInt(req.getParameter("rating")));
   ps.setString(5, req.getParameter("comments"));

   ps.executeUpdate();

   resp.sendRedirect("viewFeedback.jsp");


  } catch(Exception e) {
   resp.getWriter().println(e);
  }
 }
}
