<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Tổng quan quản trị"); %>
<% request.setAttribute("extraCss", "admin.css"); %>
<%@ include file="/WEB-INF/views/admin/_layout-start.jspf" %>
<div class="admin-content">
<div class="section-header"><div><h1>Tổng quan quản trị</h1><p class="muted">Tình hình nội dung âm nhạc trong hệ thống.</p></div></div>
<div class="stat-grid">
  <div class="stat-card"><div class="stat-label">Bài hát</div><strong class="stat-value"><c:out value="${songs}"/></strong></div>
  <div class="stat-card"><div class="stat-label">Nghệ sĩ</div><strong class="stat-value"><c:out value="${artists}"/></strong></div>
  <div class="stat-card"><div class="stat-label">Album</div><strong class="stat-value"><c:out value="${albums}"/></strong></div>
  <div class="stat-card"><div class="stat-label">Tài khoản</div><strong class="stat-value"><c:out value="${users}"/></strong></div>
  <div class="stat-card"><div class="stat-label">Lượt xem</div><strong class="stat-value"><c:out value="${views}"/></strong></div>
</div>
<div class="section-header"><h2>Bài hát được xem nhiều</h2></div>
<c:choose>
  <c:when test="${empty top}"><p class="empty-state">Chưa có bài hát để xếp hạng.</p></c:when>
  <c:otherwise>
    <div class="card chart-list">
      <c:forEach var="song" items="${top}">
        <div class="chart-row">
          <div class="chart-meta">
            <a href="${pageContext.request.contextPath}/baihat/detail?id=${song.id}"><c:out value="${song.tenBaiHat}"/></a>
            <span><c:out value="${song.luotNghe}"/> lượt</span>
          </div>
        </div>
      </c:forEach>
    </div>
  </c:otherwise>
</c:choose>
</div>
<%@ include file="/WEB-INF/views/admin/_layout-end.jspf" %>
