<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Đăng ký"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<section class="auth-wrapper" aria-labelledby="auth-title">
  <div class="auth-card">
    <header class="auth-header">
      <span class="badge">Tạo tài khoản miễn phí</span>
      <h1 id="auth-title">Tham gia <c:out value="${siteName}"/></h1>
      <p>Lưu lại những bài hát bạn muốn nghe thêm lần nữa.</p>
    </header>
    <c:if test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:if>
    <form method="post" action="${pageContext.request.contextPath}/register">
      <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
      <div class="form-group">
        <label for="username">Tên đăng nhập</label>
        <input id="username" name="username" autocomplete="username" required value="${fn:escapeXml(param.username)}">
      </div>
      <div class="form-group">
        <label for="email">Email</label>
        <input id="email" type="email" name="email" autocomplete="email" required value="${fn:escapeXml(param.email)}">
      </div>
      <div class="form-group">
        <label for="fullname">Họ tên</label>
        <input id="fullname" name="fullname" autocomplete="name" value="${fn:escapeXml(param.fullname)}">
      </div>
      <div class="form-group">
        <label for="password">Mật khẩu</label>
        <input id="password" type="password" name="password" autocomplete="new-password" required>
      </div>
      <div class="form-group">
        <label for="confirm">Xác nhận mật khẩu</label>
        <input id="confirm" type="password" name="confirm" autocomplete="new-password" required>
      </div>
      <button class="btn btn-block" type="submit">Tạo tài khoản</button>
    </form>
    <p class="auth-footer">Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a></p>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
