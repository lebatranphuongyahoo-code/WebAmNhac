<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle","Biên tập bài hát"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<%@ include file="/WEB-INF/views/admin/_nav.jspf" %>
<h1>${baiHat.id == 0 ? 'Thêm bài hát' : 'Sửa bài hát'}</h1>
<c:if test="${not empty errors}">
  <ul class="error">
    <c:forEach var="e" items="${errors}"><li><c:out value="${e}"/></li></c:forEach>
  </ul>
</c:if>
<form method="post" action="${pageContext.request.contextPath}/admin/baihat/save">
  <input type="hidden" name="id" value="${baiHat.id}">
  <p><label>Tên bài hát <input name="tenBaiHat" required maxlength="150" value="${fn:escapeXml(baiHat.tenBaiHat)}"></label></p>
  <p><label>Nghệ sĩ
    <select name="nghesiId" required>
      <option value="">-- Chọn nghệ sĩ --</option>
      <c:forEach var="n" items="${ngheSis}"><option value="${n.id}" ${n.id == baiHat.nghesiId ? 'selected' : ''}><c:out value="${n.tenNgheSi}"/></option></c:forEach>
    </select>
  </label></p>
  <p><label>Album
    <select name="albumId">
      <option value="">Không có album</option>
      <c:forEach var="a" items="${albums}"><option value="${a.id}" ${a.id == baiHat.albumId ? 'selected' : ''}><c:out value="${a.tenAlbum}"/></option></c:forEach>
    </select>
  </label></p>
  <p><label>Thể loại
    <select name="theloaiId" required>
      <option value="">-- Chọn thể loại --</option>
      <c:forEach var="t" items="${theloais}"><option value="${t.id}" ${t.id == baiHat.theloaiId ? 'selected' : ''}><c:out value="${t.tenTheLoai}"/></option></c:forEach>
    </select>
  </label></p>
  <p><label>Năm sáng tác <input name="namSangTac" type="number" min="1900" max="2100" value="${baiHat.namSangTac}"></label></p>
  <p><label>Thời lượng (giây) <input name="thoiLuong" type="number" min="0" value="${baiHat.thoiLuong}"></label></p>
  <p><label>Link nghe YouTube <input name="linkNghe" value="${fn:escapeXml(baiHat.linkNghe)}" placeholder="https://www.youtube.com/embed/..."></label></p>
  <p><label>Lời bài hát <textarea name="loiBaiHat" rows="8"><c:out value="${baiHat.loiBaiHat}"/></textarea></label></p>
  <button class="btn">Lưu</button>
</form>
<p><a href="${pageContext.request.contextPath}/admin/baihat">← Về danh sách bài hát</a></p>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
