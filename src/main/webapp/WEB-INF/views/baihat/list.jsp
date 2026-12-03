<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<c:if test="${not empty error}"><p class="alert alert-error" role="alert"><c:out value="${error}"/></p></c:if>
<div class="section-header">
  <div><h1>Danh sách bài hát</h1><p class="muted">Lọc theo thể loại hoặc tìm nhanh từ thanh tìm kiếm.</p></div>
</div>
<form class="filter-bar" method="get" action="${pageContext.request.contextPath}/baihat">
  <label for="genre">Thể loại</label>
  <select id="genre" name="theloai">
    <option value="">Tất cả thể loại</option>
    <c:forEach var="t" items="${theloais}"><option value="${t.id}" ${t.id == theloaiId ? 'selected' : ''}><c:out value="${t.tenTheLoai}"/></option></c:forEach>
  </select>
  <button class="btn" type="submit">Lọc bài hát</button>
</form>
<c:choose>
  <c:when test="${empty data.items}"><p class="empty-state">Chưa có bài hát phù hợp với bộ lọc này.</p></c:when>
  <c:otherwise>
    <div class="grid">
      <c:forEach var="b" items="${data.items}">
        <article class="card card-interactive">
          <a class="card-title" href="${pageContext.request.contextPath}/baihat/detail?id=${b.id}"><c:out value="${b.tenBaiHat}"/></a>
          <p class="card-meta"><c:out value="${b.tenNgheSi}"/></p>
          <div class="card-footer-row"><span class="badge badge-neutral"><c:out value="${b.tenTheLoai}"/></span><span><c:out value="${b.luotNghe}"/> lượt nghe</span></div>
        </article>
      </c:forEach>
    </div>
    <nav class="pagination" aria-label="Phân trang">
      <c:if test="${data.page > 1}"><a class="page-link" href="?page=${data.page - 1}&amp;theloai=${theloaiId}">Trước</a></c:if>
      <c:forEach begin="1" end="${data.totalPages}" var="p"><a class="page-link ${p == data.page ? 'active' : ''}" href="?page=${p}&amp;theloai=${theloaiId}" aria-current="${p == data.page ? 'page' : 'false'}">${p}</a></c:forEach>
      <c:if test="${data.page < data.totalPages}"><a class="page-link" href="?page=${data.page + 1}&amp;theloai=${theloaiId}">Sau</a></c:if>
    </nav>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
