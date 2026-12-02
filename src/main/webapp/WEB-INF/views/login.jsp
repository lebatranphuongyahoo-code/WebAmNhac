<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Đăng nhập"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<div class="card">
  <h1>Đăng nhập</h1>
  <c:if test="${not empty error}"><p class="error"><c:out value="${error}"/></p></c:if>
  <c:if test="${param.registered == '1'}"><p class="success">Đăng ký thành công, hãy đăng nhập.</p></c:if>
  <form method="post" action="${pageContext.request.contextPath}/login">
    <p><label>Tên đăng nhập<br><input name="username" required value="${fn:escapeXml(param.username)}"></label></p>
    <p><label>Mật khẩu<br><input type="password" name="password" required></label></p>
    <button class="btn" type="submit">Đăng nhập</button>
  </form>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
