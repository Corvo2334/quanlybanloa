package Model;

public class ContactMessage {
    private String fullName;
    private String email;
    private String phone;
    private String topic;
    private String subject;
    private String message;
    private String attachmentName;
    private String attachmentPath; // nếu không lưu file ra đĩa thì để null
    private String ip;
    private String userAgent;
    private boolean sentOk;

    // getters/setters
    public String getFullName() { return fullName; }
    public void setFullName(String v) { this.fullName = v; }
    public String getEmail() { return email; }
    public void setEmail(String v) { this.email = v; }
    public String getPhone() { return phone; }
    public void setPhone(String v) { this.phone = v; }
    public String getTopic() { return topic; }
    public void setTopic(String v) { this.topic = v; }
    public String getSubject() { return subject; }
    public void setSubject(String v) { this.subject = v; }
    public String getMessage() { return message; }
    public void setMessage(String v) { this.message = v; }
    public String getAttachmentName() { return attachmentName; }
    public void setAttachmentName(String v) { this.attachmentName = v; }
    public String getAttachmentPath() { return attachmentPath; }
    public void setAttachmentPath(String v) { this.attachmentPath = v; }
    public String getIp() { return ip; }
    public void setIp(String v) { this.ip = v; }
    public String getUserAgent() { return userAgent; }
    public void setUserAgent(String v) { this.userAgent = v; }
    public boolean isSentOk() { return sentOk; }
    public void setSentOk(boolean v) { this.sentOk = v; }
}
