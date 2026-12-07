<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
	<title>Loan Leads</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<%@ include file="fragments.jspf" %>
<main class="container">
	<div class="page-head">
		<div>
			<p class="eyebrow">CUSTOMER PIPELINE</p>
			<h1>Loan Leads</h1>
			<p>Manage and review customer loan enquiries.</p>
		</div>
		<a class="btn" href="${pageContext.request.contextPath}/leads/new">+ Add lead</a>
	</div>

	<form class="search" action="${pageContext.request.contextPath}/leads" method="get">
		<label for="customerName">Customer name</label>
		<input id="customerName" name="q" value="<c:out value='${q}'/>"
			placeholder="Search by customer name">
		<button class="btn" type="submit">Search</button>
		<a href="${pageContext.request.contextPath}/leads">Clear</a>
	</form>

	<section class="panel">
		<div class="table-wrap">
			<table>
				<thead>
				<tr>
					<th>ID</th><th>Applicant</th><th>Loan type</th><th>Requested amount</th>
					<th>Mobile</th><th>DSA</th><th>Status</th><th>Action</th>
				</tr>
				</thead>
				<tbody>
				<c:forEach var="l" items="${leads}">
					<tr>
						<td>${l.id}</td>
						<td><c:out value="${l.applicantName}"/></td>
						<td><c:out value="${l.loanType}"/></td>
						<td><fmt:formatNumber value="${l.requestedAmount}" minFractionDigits="2"/></td>
						<td><c:out value="${l.mobile}"/></td>
						<td><c:out value="${l.dsaName}"/></td>
						<td><span class="pill"><c:out value="${l.status}"/></span></td>
						<td>
							<a href="${pageContext.request.contextPath}/leads/view/${l.id}">View</a> ·
							<a href="${pageContext.request.contextPath}/leads/edit/${l.id}">Edit</a>
						</td>
					</tr>
				</c:forEach>

				<c:if test="${empty leads}">
					<tr>
						<td colspan="8">
							<c:choose>
								<c:when test="${searchPerformed}">
									No loan applications found for customer name "<c:out value='${q}'/>".
								</c:when>
								<c:otherwise>No loan applications exist.</c:otherwise>
							</c:choose>
						</td>
					</tr>
				</c:if>
				</tbody>
			</table>
		</div>
	</section>
</main>
</body>
</html>