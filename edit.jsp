<%@ page import="java.sql.*" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/feedbackdb",
"root",
"Megha@2004");

PreparedStatement ps =
con.prepareStatement("SELECT * FROM feedback WHERE id=?");
ps.setInt(1,id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Feedback</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #2bb3c0, #4e9ad6);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.card {
    background: #f2f2f2;
    padding: 30px;
    width: 420px;
    border-radius: 12px;
    box-shadow: 0px 8px 25px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

label {
    font-weight: bold;
}

input, textarea, select {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    margin-bottom: 14px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
}

button {
    width: 100%;
    padding: 12px;
    background: #4e9ad6;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 8px;
    cursor: pointer;
}

button:hover {
    background: #357db5;
}

.back {
    text-align: center;
    margin-top: 12px;
}
</style>

<script>
function validateEditForm() {

    let name = document.getElementById("name").value.trim();
    let email = document.getElementById("email").value.trim();

    let namePattern = /^[A-Za-z ]{3,}$/;
    let emailPattern = /^[^ ]+@[^ ]+\.[a-z]{2,}$/;

    if (!namePattern.test(name)) {
        alert("Name must contain only letters and minimum 3 characters");
        return false;
    }

    if (!emailPattern.test(email)) {
        alert("Enter valid email address");
        return false;
    }

    return true;
}
</script>

</head>

<body>

<div class="card">

<h2>Edit Feedback</h2>

<form action="update" method="post" onsubmit="return validateEditForm();">

<input type="hidden" name="id" value="<%=id%>">

<label>Name</label>
<input id="name" name="name"
       value="<%=rs.getString("name")%>"
       required
       pattern="[A-Za-z ]{3,}"
       title="Only letters, minimum 3 characters">

<label>Email</label>
<input id="email" type="email" name="email"
       value="<%=rs.getString("email")%>"
       required>

<label>Course</label>
<input name="course"
       value="<%=rs.getString("course")%>"
       required>

<label>Rating</label>
<select name="rating">
<option value="5" <%= rs.getInt("rating")==5?"selected":"" %>>Excellent</option>
<option value="4" <%= rs.getInt("rating")==4?"selected":"" %>>Good</option>
<option value="3" <%= rs.getInt("rating")==3?"selected":"" %>>Average</option>
<option value="2" <%= rs.getInt("rating")==2?"selected":"" %>>Poor</option>
<option value="1" <%= rs.getInt("rating")==1?"selected":"" %>>Very Poor</option>
</select>

<label>Comments</label>
<textarea name="comments" rows="4"><%=rs.getString("comments")%></textarea>

<button type="submit">Update Feedback</button>

</form>

<div class="back">
<a href="viewFeedback.jsp">Back to List</a>
</div>

</div>

</body>
</html>

<%
con.close();
%>
