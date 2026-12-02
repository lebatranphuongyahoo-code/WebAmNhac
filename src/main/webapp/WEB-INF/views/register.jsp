<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Đăng ký"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<div class="card">
  <h1>Đăng ký tài khoản</h1>
  <c:if test="${not empty error}"><p class="error"><c:out value="${error}"/></p></c:if>
  <form method="post" action="${pageContext.request.contextPath}/register">
    <p><label>Tên đăng nhập<br><input name="username" required value="${fn:escapeXml(param.username)}"></label></p>
    <p><label>Email<br><input type="email" name="email" required value="${fn:escapeXml(param.email)}"></label></p>
    <p><label>Họ tên<br><input name="fullname" value="${fn:escapeXml(param.fullname)}"></label></p>
    <p><label>Mật khẩu<br><input type="password" name="password" required></label></p>
    <p><label>Xác nhận mật khẩu<br><input type="password" name="confirm" required></label></p>
    <button class="btn" type="submit">Đăng ký</button>
  </form>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
