    package ModelAdmin;  // ← CHỮ THƯỜNG HOÀN TOÀN (quan trọng nhất!)

    import java.sql.Timestamp;  // ← Phải dùng Timestamp, không dùng Date
    import java.util.Date;

    /**
     * @author QUANG TRUNG
     */
    public class Admin {
        private int adminID;
        private String employeeID;
        private String fullName;
        private String gender;
        private Date dateOfBirth;
        private String address;
        private String role;
        private String email;
        private String phone;
        private Timestamp createdAt;      // ← Dùng Timestamp
        private Timestamp lastLogin;      // ← Dùng Timestamp
        private String passWord;
        public Admin() {}

        // Getter & Setter (tên field và tên biến phải nhất quán)
        public int getAdminID() {
            return adminID;
        }
        public void setAdminID(int adminID) {
            this.adminID = adminID;
        }

        public String getEmployeeID() {
            return employeeID;
        }
        public void setEmployeeID(String employeeID) {
            this.employeeID = employeeID;
        }

        public String getFullName() {
            return fullName;
        }
        public void setFullName(String fullName) {
            this.fullName = fullName;
        }

        public String getGender() {
            return gender;
        }
        public void setGender(String gender) {
            this.gender = gender;
        }

        public Date getDateOfBirth() {
            return dateOfBirth;
        }
        public void setDateOfBirth(Date dateOfBirth) {
            this.dateOfBirth = dateOfBirth;
        }

        public String getAddress() {
            return address;
        }
        public void setAddress(String address) {
            this.address = address;
        }

        public String getRole() {
            return role;
        }
        public void setRole(String role) {
            this.role = role;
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

        public Timestamp getCreatedAt() {
            return createdAt;
        }
        public void setCreatedAt(Timestamp createdAt) {
            this.createdAt = createdAt;
        }

        public Timestamp getLastLogin() {
            return lastLogin;
        }
        public void setLastLogin(Timestamp lastLogin) {
            this.lastLogin = lastLogin;
        }

    public String getPassWord() {
        return passWord;
    }

    public void setPassWord(String passWord) {
        this.passWord = passWord;
    }
        
    }