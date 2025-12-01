package Model;

import java.time.LocalDateTime;

public class User {
    private int userID;
    private String fullName;
    private String email;
    private String phone;
    private String passwordHash;
    private String ConfirmPasswordHash;
    private LocalDateTime createdAt;
    private LocalDateTime lastLogin;

    public User() {}

    public User(int userID, String fullName, String email, String phone,
                String passwordHash, LocalDateTime createdAt, LocalDateTime lastLogin) {
        this.userID = userID;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.passwordHash = passwordHash;
        this.createdAt = createdAt;
        this.lastLogin = lastLogin;
    }
    public User(int userID, String fullName, String email, String phone,
                String passwordHash,String ConfirmPasswordHash,  LocalDateTime createdAt, LocalDateTime lastLogin) {
        this.userID = userID;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.passwordHash = passwordHash;
        this.ConfirmPasswordHash = ConfirmPasswordHash;
        this.createdAt = createdAt;
        this.lastLogin = lastLogin;
    }

    public String getConfirmPasswordHash() {
        return ConfirmPasswordHash;
    }

    public void setConfirmPasswordHash(String ConfirmPasswordHash) {
        this.ConfirmPasswordHash = ConfirmPasswordHash;
    }

    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getLastLogin() { return lastLogin; }
    public void setLastLogin(LocalDateTime lastLogin) { this.lastLogin = lastLogin; }
}
