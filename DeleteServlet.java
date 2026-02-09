package com.app;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/delete")
public class DeleteServlet extends HttpServlet {

protected void doGet(HttpServletRequest req, HttpServletResponse resp)
throws IOException {

try {
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/feedbackdb","root","Megha@2004");

int id = Integer.parseInt(req.getParameter("id"));

PreparedStatement ps =
con.prepareStatement("delete from feedback where id=?");

ps.setInt(1, id);
ps.executeUpdate();

resp.sendRedirect("viewFeedback.jsp");

} catch(Exception e) {
resp.getWriter().println(e);
}
}
}
