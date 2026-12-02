<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Hồ sơ"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<c:if test="${not empty sessionScope.success}"><p class="success"><c:out value="${sessionScope.success}"/></p><c:remove var="success" scope="session"/></c:if>
<c:if test="${not empty error}"><p class="error"><c:out value="${error}"/></p></c:if>

<div class="grid">
  <div class="card">
    <h2>Thông tin cá nhân</h2>
    <form method="post">
      <input type="hidden" name="action" value="profile">
      <p>Tên đăng nhập<br><strong><c:out value="${sessionScope.currentUser.username}"/></strong></p>
      <p><label>Họ tên<br><input name="fullname" value="${fn:escapeXml(sessionScope.currentUser.fullname)}"></label></p>
      <p><label>Email<br><input type="email" name="email" required value="${fn:escapeXml(sessionScope.currentUser.email)}"></label></p>
      <button class="btn" type="submit">Lưu hồ sơ</button>
    </form>
  </div>
  <div class="card">
    <h2>Đổi mật khẩu</h2>
    <form method="post">
      <input type="hidden" name="action" value="password">
      <p><label>Mật khẩu hiện tại<br><input type="password" name="oldPassword" required></label></p>
      <p><label>Mật khẩu mới<br><input type="password" name="newPassword" required></label></p>
      <p><label>Xác nhận mật khẩu mới<br><input type="password" name="confirmPassword" required></label></p>
      <button class="btn" type="submit">Đổi mật khẩu</button>
    </form>
  </div>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
