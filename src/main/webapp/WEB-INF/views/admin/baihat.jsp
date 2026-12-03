<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Quản lý bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/admin/_nav.jspf" %>

<div class="section-header">
  <div><h1>Quản lý bài hát</h1><p class="muted">Thêm, chỉnh sửa hoặc xóa bài hát trong thư viện.</p></div>
  <a class="btn" href="${pageContext.request.contextPath}/admin/baihat/form">Thêm bài hát</a>
</div>
<c:if test="${not empty param.msg}"><p class="alert alert-success" role="status"><c:out value="${param.msg}"/></p></c:if>
<form class="filter-bar" method="get" action="${pageContext.request.contextPath}/admin/baihat" role="search">
  <label for="song-search">Tìm bài hát</label>
  <input id="song-search" type="search" name="q" value="${fn:escapeXml(q)}" placeholder="Tên bài hát hoặc nghệ sĩ">
  <button class="btn" type="submit">Tìm</button>
</form>
<c:choose>
  <c:when test="${empty items}"><p class="empty-state">Không có bài hát nào phù hợp.</p></c:when>
  <c:otherwise>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Bài hát</th><th>Nghệ sĩ</th><th>Thao tác</th></tr></thead>
        <tbody>
          <c:forEach var="b" items="${items}">
            <tr>
              <td><c:out value="${b.tenBaiHat}"/></td>
              <td><c:out value="${b.tenNgheSi}"/></td>
              <td>
                <div class="table-actions">
                  <a class="btn btn-secondary btn-sm" href="${pageContext.request.contextPath}/admin/baihat/form?id=${b.id}">Sửa</a>
                  <form method="post" action="${pageContext.request.contextPath}/admin/baihat/delete" onsubmit="return confirm('Xóa bài hát này?')">
                    <input type="hidden" name="id" value="${b.id}">
                    <button class="btn btn-danger btn-sm" type="submit">Xóa</button>
                  </form>
                </div>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </c:otherwise>
</c:choose>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
