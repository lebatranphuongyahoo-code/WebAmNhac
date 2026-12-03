<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Đăng nhập"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<section class="auth-wrapper" aria-labelledby="auth-title">
  <div class="auth-card">
    <header class="auth-header">
      <span class="badge">Chào mừng trở lại</span>
      <h1 id="auth-title">Đăng nhập</h1>
      <p>Tiếp tục khám phá những giai điệu bạn yêu thích.</p>
    </header>
    <c:if test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:if>
    <c:if test="${param.registered == '1'}"><p class="alert alert-success" role="status">Đăng ký thành công, hãy đăng nhập.</p></c:if>
    <form method="post" action="${pageContext.request.contextPath}/login">
      <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
      <input type="hidden" name="song" value="${fn:escapeXml(param.song)}">
      <div class="form-group">
        <label for="username">Tên đăng nhập</label>
        <input id="username" name="username" autocomplete="username" required value="${fn:escapeXml(param.username)}">
      </div>
      <div class="form-group">
        <label for="password">Mật khẩu</label>
        <input id="password" type="password" name="password" autocomplete="current-password" required>
      </div>
      <button class="btn btn-block" type="submit">Đăng nhập</button>
    </form>
    <p class="auth-footer">Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register">Đăng ký ngay</a></p>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
