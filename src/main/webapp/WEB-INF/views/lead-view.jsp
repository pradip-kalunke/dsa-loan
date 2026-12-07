<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html><html><head><title>Lead details</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head><body>
<%@ include file="fragments.jspf" %><main class="container narrow">
<div class="page-head"><div><p class="eyebrow">LEAD DETAILS</p><h1><c:out value="${lead.applicantName}"/></h1><p>Lead reference #${lead.id}</p></div><a class="btn secondary" href="${pageContext.request.contextPath}/leads/edit/${lead.id}">Edit details</a></div>
<section class="panel detail-grid">
<div><span>Loan type</span><strong><c:out value="${lead.loanType}"/></strong></div><div><span>Requested amount</span><strong>₹ <fmt:formatNumber value="${lead.requestedAmount}" minFractionDigits="2"/></strong></div>
<div><span>Mobile</span><strong><c:out value="${lead.mobile}"/></strong></div><div><span>Email</span><strong><c:out value="${lead.email}"/></strong></div>
<div><span>City</span><strong><c:out value="${lead.city}"/></strong></div><div><span>Employment</span><strong><c:out value="${lead.employmentType}"/></strong></div>
<div><span>DSA agent</span><strong><c:out value="${lead.dsaName}"/></strong></div><div><span>Current status</span><strong class="pill"><c:out value="${lead.status}"/></strong></div>
<div class="full"><span>Remarks</span><strong><c:out value="${lead.remarks == null ? '—' : lead.remarks}"/></strong></div></section>
<section class="panel"><h2>Update application progress</h2><form method="post" action="${pageContext.request.contextPath}/leads/status/${lead.id}" class="form-grid">
<label>Status<select name="status"><c:forEach var="s" items="${['NEW','CONTACTED','DOCUMENTS_PENDING','IN_PROGRESS','APPROVED','REJECTED','DISBURSED']}"><option value="${s}" ${lead.status == s ? 'selected' : ''}>${s}</option></c:forEach></select></label>
<label>Follow-up remarks<input name="remarks" placeholder="Add latest update"></label><div class="full"><button class="btn">Update status</button></div></form></section>
<form method="post" action="${pageContext.request.contextPath}/leads/delete/${lead.id}" onsubmit="return confirm('Delete this lead?')"><button class="btn danger">Delete lead</button> <a href="${pageContext.request.contextPath}/leads">Back to leads</a></form>
</main></body></html>
