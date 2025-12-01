package Controller;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Properties;

// Jakarta Mail / Activation
import jakarta.mail.Authenticator;
import jakarta.mail.Address;
import jakarta.activation.DataHandler;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeBodyPart;
import jakarta.mail.internet.MimeMessage;
import jakarta.mail.internet.MimeMultipart;
import jakarta.mail.internet.MimeUtility;
import jakarta.activation.DataSource;

// JDBC + servlet
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import Utils.DBConnection;            // ✅ đúng theo cây thư mục bạn gửi

import javax.servlet.ServletContext; // Tomcat 9: javax.servlet.*, Tomcat 10+: đổi sang jakarta.servlet.*
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet(name = "ContactServlet", urlPatterns = {"/contact"})
@MultipartConfig(
        fileSizeThreshold = 256 * 1024, // 256KB
        maxFileSize = 5L * 1024L * 1024L, // 5MB
        maxRequestSize = 6L * 1024L * 1024L // ~5MB + form
)
public class ContactServlet extends HttpServlet {

    private String smtpHost, smtpPort, smtpUser, smtpPass, smtpFrom, adminEmail;
    private boolean useAuth, startTLS, useSSL;

    @Override
    public void init() throws ServletException {
        ServletContext ctx = getServletContext();
        smtpHost = must(ctx, "smtp.host");
        smtpPort = def(ctx, "smtp.port", "587");
        smtpUser = must(ctx, "smtp.user");
        smtpPass = must(ctx, "smtp.pass");
        smtpFrom = def(ctx, "smtp.from", smtpUser);
        adminEmail = must(ctx, "admin.email");
        useAuth = Boolean.parseBoolean(def(ctx, "smtp.auth", "true"));
        startTLS = Boolean.parseBoolean(def(ctx, "smtp.starttls", "true"));
        useSSL = Boolean.parseBoolean(def(ctx, "smtp.ssl", "false"));
    }

    private static String must(ServletContext c, String name) {
        String v = c.getInitParameter(name);
        if (v == null || v.trim().isEmpty()) {
            throw new IllegalStateException("Missing context-param: " + name);
        }
        return v.trim();
    }

    private static String def(ServletContext c, String name, String d) {
        String v = c.getInitParameter(name);
        return (v == null || v.trim().isEmpty()) ? d : v.trim();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding(StandardCharsets.UTF_8.name());

        // Honeypot
        if (hasText(req.getParameter("website"))) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Bot detected");
            return;
        }

        String fullName = trim(req.getParameter("fullName"));
        String email = trim(req.getParameter("email"));
        String phone = trim(req.getParameter("phone"));
        String topic = trim(req.getParameter("topic"));
        String subject = trim(req.getParameter("subject"));
        String message = trim(req.getParameter("message"));
        boolean consent = req.getParameter("consent") != null;

        if (!hasText(fullName) || !hasText(email) || !hasText(topic)
                || !hasText(subject) || !hasText(message) || !consent) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thiếu thông tin bắt buộc.");
            return;
        }

        Part file = null;
        try {
            file = req.getPart("attachment");
        } catch (IllegalStateException ex) {
            resp.sendError(HttpServletResponse.SC_REQUEST_ENTITY_TOO_LARGE, "File vượt quá 5MB.");
            return;
        }

        // ===== Gửi mail (có thể fail) =====
        boolean sentOk;
        try {
            sendMail(fullName, email, phone, topic, subject, message, file);
            sentOk = true;
        } catch (MessagingException e) {
            sentOk = false; // vẫn lưu DB để theo dõi
            e.printStackTrace();
        }

        // ===== Chuẩn bị dữ liệu lưu DB =====
        String attachmentName = null;
        if (file != null && file.getSize() > 0) {
            attachmentName = file.getSubmittedFileName();
        }

        // Lưu DB (dù gửi mail thành công hay không)
        saveToDb(
                fullName, email, phone, topic, subject, message,
                attachmentName, null, // attachment_path chưa dùng
                req.getRemoteAddr(),
                req.getHeader("User-Agent"),
                sentOk
        );

        // ===== Phản hồi =====
        if (sentOk) {
            resp.sendRedirect(req.getContextPath() + "/sendForm.jsp?ok=1");
        } else {
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Gửi mail thất bại, thông tin đã được lưu để xử lý.");
        }
    }

    private void sendMail(String fullName, String email, String phone, String topic,
            String subject, String content, Part file)
            throws MessagingException, IOException {

        Properties p = new Properties();
        p.put("mail.smtp.host", smtpHost);
        p.put("mail.smtp.port", smtpPort);
        p.put("mail.smtp.auth", String.valueOf(useAuth));
        p.put("mail.smtp.starttls.enable", String.valueOf(startTLS));
        p.put("mail.smtp.ssl.enable", String.valueOf(useSSL));

        Session session = Session.getInstance(p, useAuth ? new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(smtpUser, smtpPass);
            }
        } : null);

        MimeMessage msg = new MimeMessage(session);
        msg.setFrom(new InternetAddress(smtpFrom, "Website Liên hệ từ khách hàng", StandardCharsets.UTF_8.name()));
        msg.addRecipients(Message.RecipientType.TO, InternetAddress.parse(adminEmail, false));
        msg.setReplyTo(new Address[]{new InternetAddress(email, fullName, StandardCharsets.UTF_8.name())});
        msg.setSubject("[Liên hệ] " + subject, StandardCharsets.UTF_8.name());

        StringBuilder html = new StringBuilder();
        html.append("<div style='font-family:Arial,Helvetica,sans-serif;font-size:14px'>")
                .append("<h3>Thông tin liên hệ từ website</h3>")
                .append("<p><b>Họ tên:</b> ").append(esc(fullName)).append("</p>")
                .append("<p><b>Email:</b> ").append(esc(email)).append("</p>");
        if (hasText(phone)) {
            html.append("<p><b>Điện thoại:</b> ").append(esc(phone)).append("</p>");
        }
        html.append("<p><b>Chủ đề:</b> ").append(esc(topic)).append("</p>")
                .append("<p><b>Nội dung:</b><br>").append(nl2br(esc(content))).append("</p>")
                .append("</div>");

        MimeBodyPart body = new MimeBodyPart();
        body.setContent(html.toString(), "text/html; charset=UTF-8");

        MimeMultipart multi = new MimeMultipart();
        multi.addBodyPart(body);

        if (file != null && file.getSize() > 0) {
            String name = file.getSubmittedFileName();
            String lower = name == null ? "" : name.toLowerCase();
            if (!(lower.endsWith(".pdf") || lower.endsWith(".jpg") || lower.endsWith(".jpeg") || lower.endsWith(".png"))) {
                throw new MessagingException("Định dạng file không được phép.");
            }
            MimeBodyPart att = new MimeBodyPart();
            att.setFileName(MimeUtility.encodeText(name, "UTF-8", null));

            DataHandler dh = new DataHandler(new DataSource() {
                @Override
                public java.io.InputStream getInputStream() throws IOException {
                    return file.getInputStream();
                }

                @Override
                public java.io.OutputStream getOutputStream() throws IOException {
                    throw new IOException("read only");
                }

                @Override
                public String getContentType() {
                    return file.getContentType();
                }

                @Override
                public String getName() {
                    return name == null ? "attachment" : name;
                }
            });
            att.setDataHandler(dh);
            multi.addBodyPart(att);
        }

        msg.setContent(multi);
        Transport.send(msg);
    }

    // ===== LƯU CSDL (dùng Utils.DBConnection) =====
    private void saveToDb(String fullName, String email, String phone,
            String topic, String subject, String message,
            String attachmentName, String attachmentPath,
            String ip, String userAgent, boolean sentOk) {

        final String sql = "INSERT INTO contact_messages "
                + "(full_name,email,phone,topic,subject,message,"
                + " attachment_name,attachment_path,ip_address,user_agent,sent_ok) "
                + "VALUES (?,?,?,?,?,?,?,?,?,?,?)";

        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, topic);
            ps.setString(5, subject);
            ps.setString(6, message);
            ps.setString(7, attachmentName);
            ps.setString(8, attachmentPath);
            ps.setString(9, ip);
            ps.setString(10, userAgent);
            ps.setBoolean(11, sentOk);

            ps.executeUpdate();
        } catch (SQLException e) {
            // log lỗi DB, không chặn luồng người dùng
            e.printStackTrace();
        }
    }

    // Helpers
    private static boolean hasText(String s) {
        return s != null && !s.trim().isEmpty();
    }

    private static String trim(String s) {
        return s == null ? "" : s.trim();
    }

    private static String esc(String s) {
        return s.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;")
                .replace("'", "&#x27;");
    }

    private static String nl2br(String s) {
        return s.replace("\r\n", "\n").replace("\r", "\n").replace("\n", "<br>");
    }
}
