<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>All Feedback</title>

<style>

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #2bb3c0, #4e9ad6);
    padding: 40px;
}

.container {
    background: #f2f2f2;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0px 8px 25px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    margin-bottom: 25px;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 8px;
    overflow: hidden;
}

th {
    background: #4e9ad6;
    color: white;
    padding: 12px;
}

td {
    padding: 10px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background: #f5f9ff;
}

.action a {
    text-decoration: none;
    padding: 6px 10px;
    border-radius: 6px;
    font-size: 13px;
    margin: 2px;
}

.edit {
    background: #ffc107;
    color: black;
}

.delete {
    background: #dc3545;
    color: white;
}

.add-btn {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 18px;
    background: #4e9ad6;
    color: white;
    border-radius: 8px;
    text-decoration: none;
}

.add-btn:hover {
    background: #357db5;
}

</style>
</head>

<body>

<div class="container">

<h2>Student Feedback List</h2>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Course</th>
<th>Rating</th>
<th>Comments</th>
<th>Actions</th>
</tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/feedbackdb",
"root",
"Megha@2004");

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM feedback");

while(rs.next()) {
%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("name")%></td>
<td><%=rs.getString("email")%></td>
<td><%=rs.getString("course")%></td>
<td><%=rs.getInt("rating")%></td>
<td><%=rs.getString("comments")%></td>

<td class="action">
<a class="edit" href="edit.jsp?id=<%=rs.getInt("id")%>">Edit</a>
<a class="delete" href="delete?id=<%=rs.getInt("id")%>"
   onclick="return confirm('Delete this feedback?')">
   Delete
</a>
</td>

</tr>

<%
}
con.close();
%>

</table>

<a class="add-btn" href="feedback.jsp"> Add New Feedback</a>

</div>

</body>
</html>
