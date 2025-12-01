package Model;

import java.util.Date;
import java.util.List; // QUAN TRỌNG: Thêm import List

public class Order {
    private int orderID;
    private int userID;
    private String deliAddress;
    private double totalAmount;
    private Date orderDate;
    private String status;
    private int addressID;
    private String paymentMethod;
    
    private List<OrderDetail> details; // THÊM: Danh sách chi tiết

    // CONSTRUCTOR RỖNG (BẮT BUỘC cho OrderDAO)
    public Order() {
    }
    
    // Constructor (Giữ lại các constructor cũ của bạn)
    public Order(int userID, String deliAddress, double totalAmount, String status) {
        this.userID = userID;
        this.deliAddress = deliAddress;
        this.totalAmount = totalAmount;
        this.status = status;
    }

    public Order(int orderID, int userID,int addressID, Date orderDate, double totalAmount, String deliAddress, String status,String PaymentMethod ) {
        this.orderID = orderID;
        this.userID = userID;
        this.deliAddress = deliAddress;
        this.totalAmount = totalAmount;
        this.orderDate = orderDate;
        this.status = status;
        this.addressID = addressID;
        this.paymentMethod = paymentMethod;
    }

    // Getters & Setters
    public int getOrderID() { return orderID; }
    public void setOrderID(int orderID) { this.orderID = orderID; }
    public int getUserID() { return userID; }
    public void setUserID(int userID) { this.userID = userID; }
    public String getDeliAddress() { return deliAddress; }
    public void setDeliAddress(String deliAddress) { this.deliAddress = deliAddress; }
    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    public Date getOrderDate() { return orderDate; }
    public void setOrderDate(Date orderDate) { this.orderDate = orderDate; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }
    public int getAddressID() { return addressID; }
    public void setAddressID(int addressID) { this.addressID = addressID; }
    
    // Getter/Setter cho Chi tiết đơn hàng
    public List<OrderDetail> getDetails() { return details; }
    public void setDetails(List<OrderDetail> details) { this.details = details; }
}