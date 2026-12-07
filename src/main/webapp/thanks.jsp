<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="styles/thanks.css">
</head>
<body>
	<div class="container">
		<h1>Thanks for joining our email list</h1>
		<p>Here is the information that you entered:</p>
		<p>First user:</p>
		<div class="infor_container">
			<div class="infor_item">
				<label for="email">Email:</label>
				<input id="email" type="text" name="email" value="${sessionScope.users[0].email}">
			</div>
			<div class="infor_item">
				<label for="firstName">First Name:</label>
				<input id="firstName" type="text" name="firstName" value="${sessionScope.users[0].firstName}">
			</div>
			<div class="infor_item">
				<label for="lastName">Last Name:</label>
				<input id="lastName" type="text" name="lastName" value="${sessionScope.users[0].lastName}">
			</div>
		</div>
		<p>Second user:</p>
		<div class="infor_container">
			<div class="infor_item">
				<label for="email">Email:</label>
				<input id="email" type="text" name="email" value="${sessionScope.users[1].email}">
			</div>
			<div class="infor_item">
				<label for="firstName">First Name:</label>
				<input id="firstName" type="text" name="firstName" value="${sessionScope.users[1].firstName}">
			</div>
			<div class="infor_item">
				<label for="lastName">Last Name:</label>
				<input id="lastName" type="text" name="lastName" value="${sessionScope.users[1].lastName}">
			</div>
		</div>
		<p>To enter another email address, click on the Back 
		    button in your browser or the Return button shown 
		    below.</p>
		<form action="" method="get">
	        <input type="hidden" name="action" value="join">
	        <input type="hidden" name="user" value="${requestScope.user}">
	        <input type="submit" value="Return">
	    </form>
	</div>
<c:import url="/includes/footer.jsp"></c:import>