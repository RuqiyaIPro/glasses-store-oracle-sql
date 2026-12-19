CREATE OR REPLACE PROCEDURE Add_Supplier (
 p_name IN VARCHAR2,
 p_phone IN VARCHAR2,
 p_address IN VARCHAR2
) AS
BEGIN
 INSERT INTO Supplier (SupplierName, Phone, Address)
 VALUES (p_name, p_phone, p_address);
 COMMIT;
END;
/


BEGIN Add_Supplier('Vision Optical Co.', '0501234567', 'Dammam'); END;
CREATE OR REPLACE PROCEDURE Add_Order (
 p_status IN VARCHAR2,
 p_total IN NUMBER,
 p_customer_id IN NUMBER
) AS
BEGIN
 INSERT INTO Orders (Status, TotalAmount, CustomerID)
 VALUES (p_status, p_total, p_customer_id);
 COMMIT;
END;
/


BEGIN Add_Order('Pending', 500, 1); END;
CREATE OR REPLACE PROCEDURE Increase_Product_Prices
AS
BEGIN
 UPDATE Products
 SET Price = ROUND(Price * 1.05, 2)
 WHERE ProductType IN ('Frame', 'Sunglasses');
 COMMIT;
 DBMS_OUTPUT.PUT_LINE('Glasses prices increased by 5% successfully.');
END;
/

BEGIN Increase_Product_Prices; END;
CREATE OR REPLACE PROCEDURE Reduce_Lens_Prices AS
BEGIN
 UPDATE Lenses
 SET Price = ROUND(Price * 0.90, 2);
 COMMIT;
 DBMS_OUTPUT.PUT_LINE('Lens prices reduced by 10% successfully.');
END;
/

BEGIN Reduce_Lens_Prices; END;
CREATE OR REPLACE PROCEDURE Highest_Order_Discount AS
BEGIN
 UPDATE Orders
 SET TotalAmount = ROUND(TotalAmount * 0.95, 2)
 WHERE OrderID = (
 SELECT OrderID
 FROM Order_Details
 GROUP BY OrderID
 ORDER BY SUM(Quantity * UnitPrice) DESC, OrderID
 FETCH FIRST 1 ROW ONLY
 );
 COMMIT;
 DBMS_OUTPUT.PUT_LINE('5% discount applied successfully.');
END;
/

BEGIN Highest_Order_Discount; END;
CREATE OR REPLACE VIEW v_inventory_items AS
SELECT i.InventoryID,
 NVL2(i.ProductID, 'Product', 'Lens') AS ItemKind,
 NVL(p.ModelNumber, l.LensType) AS ItemName,
 NVL(p.Price, l.Price) AS Price
FROM Inventory i
LEFT JOIN Products p ON i.ProductID = p.ProductID
LEFT JOIN Lenses l ON i.LensID = l.LensID;
SELECT * FROM v_inventory_items;
CREATE OR REPLACE PROCEDURE Loyal_Customer_Discount AS


BEGIN
 UPDATE Orders
 SET TotalAmount = ROUND(TotalAmount * 0.95, 2)
 WHERE CustomerID IN (
 SELECT CustomerID
 FROM Orders
 WHERE Status <> 'Cancelled'
 GROUP BY CustomerID
 HAVING COUNT(OrderID) >= 3
 )
 AND Status IN ('Pending', 'Processing');
 COMMIT;
END;
/

BEGIN Loyal_Customer_Discount; END
/