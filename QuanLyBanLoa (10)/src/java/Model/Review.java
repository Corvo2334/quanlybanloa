/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

/**
 *
 * @author QUANG TRUNG
 */
public class Review {
    private int reviewID;
    private int productID;
    private int userID;
    private int rating;
    private String comment;
    private boolean isPurchased;
    private String reviewDate;

    
    // constructor, getter, setter (NetBeans: Alt+Insert → Getter and Setter)
    
    public Review(int reviewID, int productID, int userID, int rating, String comment, boolean isPurchased, String reviewDate) {
        this.reviewID = reviewID;
        this.productID = productID;
        this.userID = userID;
        this.rating = rating;
        this.comment = comment;
        this.isPurchased = isPurchased;
        this.reviewDate = reviewDate;
    }
    public Review( int productID, int userID, int rating, String comment) {
        this.productID = productID;
        this.userID = userID;
        this.rating = rating;
        this.comment = comment;
    }
    public Review(){}

    public int getProductID() {
        return productID;
    }

    public void setProductID(int productID) {
        this.productID = productID;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }
    
    public int getReviewID() {
        return reviewID;
    }

    public void setReviewID(int reviewID) {
        this.reviewID = reviewID;
    }


    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public boolean isIsPurchased() {
        return isPurchased;
    }

    public void setIsPurchased(boolean isPurchased) {
        this.isPurchased = isPurchased;
    }

    public String getReviewDate() {
        return reviewDate;
    }

    public void setReviewDate(String reviewDate) {
        this.reviewDate = reviewDate;
    }
    
}