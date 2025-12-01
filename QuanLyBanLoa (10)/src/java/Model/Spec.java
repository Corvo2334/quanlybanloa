package Model;

public class Spec {
    private int specID;
    private int productID;
    private String specName;
    private String specValue;

    // constructor rỗng
    public Spec() {}

    // getter setter (Alt+Insert trong NetBeans)
    public int getSpecID() { return specID; }
    public void setSpecID(int specID) { this.specID = specID; }

    public int getProductID() { return productID; }
    public void setProductID(int productID) { this.productID = productID; }

    public String getSpecName() { return specName; }
    public void setSpecName(String specName) { this.specName = specName; }

    public String getSpecValue() { return specValue; }
    public void setSpecValue(String specValue) { this.specValue = specValue; }
}