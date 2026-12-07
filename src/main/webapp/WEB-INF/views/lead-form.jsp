<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html><html><head><title>Loan Lead Form</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"></head><body>
<%@ include file="fragments.jspf" %><main class="container narrow">
<div class="page-head"><div><p class="eyebrow">CUSTOMER INFORMATION</p><h1>${lead.id == null ? 'Register new lead' : 'Update loan lead'}</h1><p>Enter accurate details and save the enquiry.</p></div></div>
<form:form class="panel form-grid" action="${pageContext.request.contextPath}/leads/save" modelAttribute="lead" method="post">
<form:hidden path="id"/>
<label>Applicant name<form:input path="applicantName" placeholder="Full name"/><form:errors path="applicantName" cssClass="error"/></label>
<label>Email<form:input path="email" type="email" placeholder="name@example.com"/><form:errors path="email" cssClass="error"/></label>
<label>Mobile number<form:input path="mobile" placeholder="10-digit mobile"/><form:errors path="mobile" cssClass="error"/></label>
<label>Loan type<form:select path="loanType"><form:option value="" label="Select loan type"/><form:option value="Home Loan"/><form:option value="Personal Loan"/><form:option value="Business Loan"/><form:option value="Car Loan"/><form:option value="Education Loan"/><form:option value="Loan Against Property"/></form:select><form:errors path="loanType" cssClass="error"/></label>
<label>Requested amount (₹)<form:input path="requestedAmount" type="number" step="1000" placeholder="500000"/><form:errors path="requestedAmount" cssClass="error"/></label>
<label>City<form:input path="city" placeholder="Pune"/><form:errors path="city" cssClass="error"/></label>
<label>Employment type<form:select path="employmentType"><form:option value="" label="Select"/><form:option value="Salaried"/><form:option value="Self Employed"/><form:option value="Business Owner"/></form:select><form:errors path="employmentType" cssClass="error"/></label>
<label>DSA / Agent name<form:input path="dsaName" placeholder="Agent name"/><form:errors path="dsaName" cssClass="error"/></label>
<label>Status<form:select path="status"><form:option value="NEW"/><form:option value="CONTACTED"/><form:option value="DOCUMENTS_PENDING"/><form:option value="IN_PROGRESS"/><form:option value="APPROVED"/><form:option value="REJECTED"/><form:option value="DISBURSED"/></form:select></label>
<label class="full">Remarks<form:textarea path="remarks" rows="3" placeholder="Follow-up notes"/></label>
<div class="full actions"><button class="btn">Save lead</button><a class="btn secondary" href="${pageContext.request.contextPath}/leads">Cancel</a></div>
</form:form></main></body></html>
