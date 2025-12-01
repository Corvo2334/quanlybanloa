package Model;

import java.time.LocalDateTime;

public class UserRegister {
    private int userID;
    private String fullName;
    private String email;
    private String phone;
    private String passwordHash;
    private String confirmPasswordHash;
    private LocalDateTime  createdAt;
    private LocalDateTime  lastLogin;

    public UserRegister() {}

    public UserRegister(int userID, String fullName, String email, String phone,
                String passwordHash, String confirmPasswordHash,
                LocalDateTime  createdAt, LocalDateTime  lastLogin) {
        this.userID = userID;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.passwordHash = passwordHash;
        this.confirmPasswordHash = confirmPasswordHash;
        this.createdAt = createdAt;
        this.lastLogin = lastLogin;
    }

    // Getter và Setter
    public int getUserID() {
        return userID;
    }
    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getFullName() {
        return fullName;
    }
    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }
    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPasswordHash() {
        return passwordHash;
    }
    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public String getConfirmPasswordHash() {
        return confirmPasswordHash;
    }
    public void setConfirmPasswordHash(String confirmPasswordHash) {
        this.confirmPasswordHash = confirmPasswordHash;
    }

    public LocalDateTime  getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(LocalDateTime  createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime  getLastLogin() {
        return lastLogin;
    }
    public void setLastLogin(LocalDateTime  lastLogin) {
        this.lastLogin = lastLogin;
    }
}
