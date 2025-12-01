package ModelAdmin;

import java.util.Date;

public class Order {
    private int orderID;
    private int userID;
    private String deliAddress;
    private double totalAmount;
    private Date orderDate;
    private String status;
    private int addressID;
    private String paymentMethod;
    // Constructor
    public Order() {
        
    }
    

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

        
    public int getAddressID() {
        return addressID;
    }

    public void setAddressID(int addressID) {
        this.addressID = addressID;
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
}
