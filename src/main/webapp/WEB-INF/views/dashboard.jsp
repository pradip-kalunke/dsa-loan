<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html><html><head><title>DSA Loan Desk</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head><body>
<%@ include file="fragments.jspf" %><main class="container">
<div class="hero"><div><p class="eyebrow">DIRECT SELLING AGENT PORTAL</p><h1>Loan Lead Dashboard</h1><p>Track customer enquiries, follow-ups and application progress.</p></div><a class="btn" href="${pageContext.request.contextPath}/leads/new">Create new lead</a></div>
<section class="stats">
<div class="stat"><span>Total leads</span><strong>${total}</strong></div>
<div class="stat"><span>New</span><strong>${newCount}</strong></div>
<div class="stat"><span>In progress</span><strong>${inProgress}</strong></div>
<div class="stat"><span>Approved</span><strong>${approved}</strong></div>
</section>
<section class="panel"><div class="panel-head"><h2>Recently added leads</h2><a href="${pageContext.request.contextPath}/leads">View all</a></div><div class="table-wrap"><table>
<thead><tr><th>Applicant</th><th>Loan type</th><th>Amount</th><th>Mobile</th><th>Status</th><th></th></tr></thead><tbody>
<c:forEach var="l" items="${recentLeads}"><tr><td><c:out value="${l.applicantName}"/></td><td><c:out value="${l.loanType}"/></td><td><fmt:formatNumber value="${l.requestedAmount}" minFractionDigits="2"/></td><td><c:out value="${l.mobile}"/></td><td><span class="pill"><c:out value="${l.status}"/></span></td><td><a href="${pageContext.request.contextPath}/leads/view/${l.id}">Details</a></td></tr></c:forEach>
<c:if test="${empty recentLeads}"><tr><td colspan="6">No leads available. Create your first lead.</td></tr></c:if>
</tbody></table></div></section></main></body></html>
