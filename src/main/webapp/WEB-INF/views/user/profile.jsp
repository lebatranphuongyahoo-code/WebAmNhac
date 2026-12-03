<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Hồ sơ"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<div class="section-header"><div><h1>Hồ sơ của bạn</h1><p class="muted">Cập nhật thông tin cá nhân và mật khẩu.</p></div></div>
<c:if test="${not empty sessionScope.success}"><p class="alert alert-success" role="status"><c:out value="${sessionScope.success}"/></p><c:remove var="success" scope="session"/></c:if>
<c:if test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:if>

<div class="grid-2">
  <div class="card">
    <h2>Thông tin cá nhân</h2>
    <form method="post" action="${pageContext.request.contextPath}/user/profile">
      <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
      <input type="hidden" name="action" value="profile">
      <p>Tên đăng nhập<br><strong><c:out value="${sessionScope.currentUser.username}"/></strong></p>
      <div class="form-group">
        <label for="fullname">Họ tên</label>
        <input id="fullname" name="fullname" autocomplete="name" maxlength="100" value="${fn:escapeXml(param.action == 'profile' ? param.fullname : sessionScope.currentUser.fullname)}">
      </div>
      <div class="form-group">
        <label for="email">Email</label>
        <input id="email" type="email" name="email" autocomplete="email" maxlength="100" required value="${fn:escapeXml(param.action == 'profile' ? param.email : sessionScope.currentUser.email)}">
      </div>
      <button class="btn" type="submit">Lưu hồ sơ</button>
    </form>
  </div>
  <div class="card">
    <h2>Đổi mật khẩu</h2>
    <form method="post" action="${pageContext.request.contextPath}/user/profile">
      <input type="hidden" name="action" value="password">
      <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
      <div class="form-group">
        <label for="oldPassword">Mật khẩu hiện tại</label>
        <input id="oldPassword" type="password" name="oldPassword" autocomplete="current-password" required>
      </div>
      <div class="form-group">
        <label for="newPassword">Mật khẩu mới</label>
        <input id="newPassword" type="password" name="newPassword" autocomplete="new-password" required>
      </div>
      <div class="form-group">
        <label for="confirmPassword">Xác nhận mật khẩu mới</label>
        <input id="confirmPassword" type="password" name="confirmPassword" autocomplete="new-password" required>
      </div>
      <button class="btn" type="submit">Đổi mật khẩu</button>
    </form>
  </div>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
