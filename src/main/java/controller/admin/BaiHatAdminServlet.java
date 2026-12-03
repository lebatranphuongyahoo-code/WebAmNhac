package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bean.BaiHat;
import model.bo.BaiHatBO;
import model.bo.LookupBO;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

@WebServlet(urlPatterns={"/admin/baihat","/admin/baihat/form","/admin/baihat/save","/admin/baihat/delete"})
public class BaiHatAdminServlet extends HttpServlet {
    private final BaiHatBO bo = new BaiHatBO();
    protected void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException{
        try {
            if (req.getServletPath().endsWith("/form")) {
                Integer id = parseId(req.getParameter("id"));
                if (id == null) { res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã bài hát không hợp lệ."); return; }
                BaiHat b = id == 0 ? new BaiHat() : bo.find(id);
                if (b == null) { res.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài hát."); return; }
                req.setAttribute("baiHat",b); loadLookups(req);
                req.getRequestDispatcher("/WEB-INF/views/admin/baihat-form.jsp").forward(req,res);
            } else {
                String q=req.getParameter("q"); req.setAttribute("q",q==null?"":q);
                if(q!=null&&!q.trim().isEmpty()) req.setAttribute("items",bo.search(q));
                else req.setAttribute("items",bo.list(parse(req.getParameter("page"),1),10,null).getItems());
                req.getRequestDispatcher("/WEB-INF/views/admin/baihat.jsp").forward(req,res);
            }
        } catch(Exception e){throw new ServletException(e);}
    }
    protected void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException{
        try {
            String path=req.getServletPath();
            if(path.endsWith("/delete")){
                Integer id = parseId(req.getParameter("id"));
                if (id == null || id == 0) { res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã bài hát không hợp lệ."); return; }
                if (!bo.delete(id)) { res.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài hát."); return; }
                redirect(req, res, "Đã xóa bài hát"); return;
            }
            Integer id = parseId(req.getParameter("id"));
            if (id == null) { res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã bài hát không hợp lệ."); return; }
            BaiHat b=read(req); b.setId(id);
            List<String> errors=bo.validate(b);
            if(!errors.isEmpty()){ req.setAttribute("errors",errors); req.setAttribute("baiHat",b); loadLookups(req); req.getRequestDispatcher("/WEB-INF/views/admin/baihat-form.jsp").forward(req,res); return; }
            if(b.getId()==0) bo.insert(b);
            else if (!bo.update(b)) { res.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài hát."); return; }
            redirect(req, res, "Đã lưu bài hát");
        } catch(Exception e){ throw new ServletException(e); }
    }
    private void redirect(HttpServletRequest req, HttpServletResponse res, String message) throws IOException {
        res.sendRedirect(req.getContextPath() + "/admin/baihat?msg=" + URLEncoder.encode(message, StandardCharsets.UTF_8));
    }
    private BaiHat read(HttpServletRequest r){
        BaiHat b=new BaiHat(); b.setTenBaiHat(r.getParameter("tenBaiHat")); b.setNghesiId(parse(r.getParameter("nghesiId"),0));
        b.setTheloaiId(parse(r.getParameter("theloaiId"),0)); Integer a=nullable(r.getParameter("albumId")); b.setAlbumId(a);
        b.setNamSangTac(nullable(r.getParameter("namSangTac"))); b.setThoiLuong(nullable(r.getParameter("thoiLuong")));
        b.setLoiBaiHat(r.getParameter("loiBaiHat")); b.setLinkNghe(r.getParameter("linkNghe")); return b;
    }
    private void loadLookups(HttpServletRequest r)throws Exception{LookupBO l=new LookupBO();r.setAttribute("ngheSis",l.allNgheSi());r.setAttribute("albums",l.allAlbum());r.setAttribute("theloais",l.allTheLoai());}
    private int parse(String s,int d){try{return Integer.parseInt(s);}catch(Exception e){return d;}}
    private Integer parseId(String s) {
        if (s == null || s.isBlank()) return 0;
        try { int id = Integer.parseInt(s); return id > 0 ? id : null; }
        catch (NumberFormatException e) { return null; }
    }
    private Integer nullable(String s){try{return s==null||s.isBlank()?null:Integer.valueOf(s);}catch(Exception e){return null;}}
}
