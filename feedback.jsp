<!DOCTYPE html>
<html>
<head>
<title>Student Feedback System</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #4facfe, #00f2fe);
    margin: 0;
}

.container {
    width: 420px;
    background: white;
    margin: 60px auto;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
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
}

button {
    width: 100%;
    background: #4facfe;
    color: white;
    border: none;
    padding: 12px;
    font-size: 16px;
    border-radius: 6px;
    cursor: pointer;
}

button:hover {
    background: #00c6ff;
}

.error {
    color: red;
    font-size: 13px;
}
</style>

<script>
function validateForm() {

    let name = document.getElementById("name").value.trim();
    let email = document.getElementById("email").value.trim();

    let namePattern = /^[A-Za-z ]{3,}$/;
    let emailPattern = /^[^ ]+@[^ ]+\.[a-z]{2,}$/;

    if (!namePattern.test(name)) {
        alert("Name must contain only letters and be at least 3 characters");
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

<div class="container">
<h2>Student Feedback</h2>

<form action="submit" method="post" onsubmit="return validateForm();">

<label>Name</label>
<input type="text" id="name" name="name" required
       pattern="[A-Za-z ]{3,}"
       title="Only letters, minimum 3 characters">

<label>Email</label>
<input type="email" id="email" name="email" required>

<label>Course</label>
<input type="text" name="course" required>

<label>Rating</label>
<select name="rating">
<option value="5">Excellent</option>
<option value="4">Good</option>
<option value="3">Average</option>
<option value="2">Poor</option>
<option value="1">Very Poor</option>
</select>

<label>Comments</label>
<textarea name="comments" rows="4"></textarea>

<button type="submit">Submit Feedback</button>

</form>

<br>
<a href="viewFeedback.jsp">View Feedback List</a>

</div>

</body>
</html>
