<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:import url="/includes/header.html"></c:import>
<div class="container">
	<h1>Join our email list</h1>
    <p>To join our email list, enter your name and
       email address below.</p>
    <c:if test="${message != null}">
    	<p class="message"><i>${message}</i></p>
    </c:if>
	<form action="EmailListServlet" method="get">
		<input type="hidden" name="action" value="add">
		<div class="input_group">
			<label for="email">Email:</label>
			<input id="email" type="text" name="email" value="${sessionScope.user.email}">
		</div>
		<div class="input_group">
			<label for="firstName">First Name:</label>
			<input id="firstName" type="text" name="firstName" value="${sessionScope.user.firstName}">
		</div>
		<div class="input_group">
			<label for="lastName">Last Name:</label>
			<input id="lastName" type="text" name="lastName" value="${sessionScope.user.lastName}">
		</div>
		<div class="footer">
			<button type="submit" value="Join now">Join now</button>
		</div>
	</form>
</div>
<c:import url="/includes/footer.jsp"></c:import>