<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("pageTitle", "Biên tập bài hát"); %>
<% request.setAttribute("extraCss", "admin.css"); %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="/WEB-INF/views/admin/_layout-start.jspf" %>

<div class="admin-content">
<div class="section-header"><div><h1>${baiHat.id == 0 ? 'Thêm bài hát' : 'Sửa bài hát'}</h1><p class="muted">Nhập thông tin bài hát và chọn nghệ sĩ, thể loại.</p></div></div>
<c:forEach var="e" items="${errors}"><p class="alert alert-error" role="alert"><c:out value="${e}"/></p></c:forEach>
<form class="card" method="post" action="${pageContext.request.contextPath}/admin/baihat/save">
  <%@ include file="/WEB-INF/views/common/csrf.jspf" %>
  <input type="hidden" name="id" value="${baiHat.id}">
  <div class="form-group">
    <label for="song-name">Tên bài hát</label>
    <input id="song-name" name="tenBaiHat" maxlength="150" required value="${fn:escapeXml(baiHat.tenBaiHat)}">
  </div>
  <div class="form-row-2">
    <div class="form-group">
      <label for="artist">Nghệ sĩ</label>
      <select class="music-select" id="artist" name="nghesiId" required>
        <option value="">Chọn nghệ sĩ</option>
        <c:forEach var="n" items="${ngheSis}"><option value="${n.id}" ${n.id == baiHat.nghesiId ? 'selected' : ''}><c:out value="${n.tenNgheSi}"/></option></c:forEach>
      </select>
    </div>
    <div class="form-group">
      <label for="album">Album</label>
      <select class="music-select" id="album" name="albumId">
        <option value="">Không thuộc album</option>
        <c:forEach var="a" items="${albums}"><option value="${a.id}" ${a.id == baiHat.albumId ? 'selected' : ''}><c:out value="${a.tenAlbum}"/> · <c:out value="${a.tenNgheSi}"/></option></c:forEach>
      </select>
    </div>
  </div>
  <div class="form-row-2">
    <div class="form-group">
      <label for="genre">Thể loại</label>
      <select class="music-select" id="genre" name="theloaiId" required>
        <option value="">Chọn thể loại</option>
        <c:forEach var="t" items="${theloais}"><option value="${t.id}" ${t.id == baiHat.theloaiId ? 'selected' : ''}><c:out value="${t.tenTheLoai}"/></option></c:forEach>
      </select>
    </div>
    <div class="form-group">
      <label for="year">Năm sáng tác</label>
      <input id="year" type="number" name="namSangTac" min="1900" max="2100" value="${baiHat.namSangTac}">
    </div>
  </div>
  <div class="form-group">
    <label for="duration">Thời lượng (giây)</label>
    <input id="duration" type="number" name="thoiLuong" min="0" value="${baiHat.thoiLuong}">
  </div>
  <div class="form-group">
    <label for="link">Link YouTube</label>
    <input id="link" type="url" name="linkNghe" maxlength="255" placeholder="https://www.youtube.com/embed/..." value="${fn:escapeXml(baiHat.linkNghe)}">
  </div>
  <div class="form-group">
    <label for="song-intro">Giới thiệu bài hát</label>
    <textarea id="song-intro" name="gioiThieuBaiHat" rows="4" maxlength="2000"><c:out value="${gioiThieuBaiHat}"/></textarea>
  </div>
  <div class="form-group">
    <label for="lyrics">Lời bài hát</label>
    <textarea id="lyrics" name="loiBaiHat" rows="8"><c:out value="${loiBaiHat}"/></textarea>
  </div>
  <div class="form-actions">
    <button class="btn" type="submit">Lưu bài hát</button>
    <a class="btn btn-secondary" href="${pageContext.request.contextPath}/admin/baihat">Hủy</a>
  </div>
</form>
</div>

<%@ include file="/WEB-INF/views/admin/_layout-end.jspf" %>
