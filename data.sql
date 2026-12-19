INSERT ALL
  INTO Customer VALUES (1, 'Zainab Ahmed', '0501111111', 'zainab@mail.com', DATE '2005-03-12')
  INTO Customer VALUES (2, 'Sara Khalid', '0502222222', 'sara@mail.com', DATE '1998-07-25')
  INTO Customer VALUES (3, 'Noura Ali', '0503333333', 'noura@mail.com', DATE '1990-11-02')
  INTO Customer VALUES (4, 'Fahad Saleh', '0504444444', 'fahad@mail.com', DATE '1985-01-18')
  INTO Customer VALUES (5, 'Mona Hassan', '0505555555', 'mona@mail.com', DATE '2001-09-30')
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Employees VALUES (1, 'Khalid Omar', '0551111111', 'Manager') 
  INTO Employees VALUES (2, 'Huda Salem', '0552222222', 'Cashier') 
  INTO Employees VALUES (3, 'Yousef Nasser', '0553333333', 'Optometrist')
  INTO Employees VALUES (4, 'Lama Fahad', '0554444444', 'Sales')
  INTO Employees VALUES (5, 'Majed Saad', '0555555555', 'Cashier')
SELECT 1 FROM DUAL;

INSERT ALL
INTO Products VALUES (1, 'Frame', 'RB3025', 600)
  INTO Products VALUES (2, 'Sunglasses','OO9208', 750)
  INTO Products VALUES (3, 'Frame', 'GG0061', 1200)
  INTO Products VALUES (4, 'Contact Lens', 'AC-01', 120)
  INTO Products VALUES (5, 'Frame', 'TF5198', 500)
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Lenses VALUES (1, 'Single Vision', 'Plastic', 150)
  INTO Lenses VALUES (2, 'Progressive','Polycarbonate', 400) 
  INTO Lenses VALUES (3, 'Bifocal', 'Glass', 300)
  INTO Lenses VALUES (4, 'Blue Light', 'Plastic', 250)
  INTO Lenses VALUES (5,'Photochromic', 'Polycarbonate', 450)
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Inventory VALUES (1, 1, NULL) 
  INTO Inventory VALUES (2, 2, NULL) 
  INTO Inventory VALUES (3, 3, NULL) 
  INTO Inventory VALUES (4, 4,NULL)
  INTO Inventory VALUES (5, 5, NULL)
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Supplier (SupplierName, Phone, Address) VALUES ('Vision OpticalCo.', '0501234567', 'Dammam')
  INTO Supplier (SupplierName, Phone, Address) VALUES ('Future Vision Co.', '0561234567', 'Khobar') 
  INTO Supplier (SupplierName, Phone, Address) VALUES ('ClearOptical Supplies', '0551234567', 'Riyadh')
  INTO Supplier (SupplierName, Phone, Address) VALUES ('Elite Vision Co.', '0541234567', 'Jeddah')
  INTO Supplier (SupplierName, Phone, Address) VALUES ('Elite Vision Co.', '0541234567', 'Abha')
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Prescription VALUES (1, 1, DATE'2026-01-10', -1.50, -0.50, 90, -1.75, -0.25, 85)
  INTO Prescription VALUES (2, 2, DATE'2026-02-15', 0.50, 0.00, 0, 0.75, 0.00, 0)
  INTO Prescription VALUES (3, 3, DATE'2026-03-20', -2.00, -1.00, 180, -2.25, -0.75, 175) 
  INTO Prescription VALUES (4, 4, DATE'2026-04-05', 1.25,0.50, 45, 1.00, 0.50, 50)
  INTO Prescription VALUES (5, 5, DATE'2026-05-12', -0.75, 0.00, 0, -1.00, -0.25, 10)
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Orders (OrderID, OrderDate, Status, TotalAmount, CustomerID) VALUES (1, DATE'2026-11-22', 'Completed', 450, 1)
  INTO Orders (OrderID, OrderDate, Status, TotalAmount, CustomerID) VALUES (2, DATE'2026-11-22','Pending', 85, 2)
  INTO Orders (OrderID, OrderDate, Status, TotalAmount, CustomerID) VALUES (3, DATE'2026-10-12', 'Processing', 1140, 3)
  INTO Orders (OrderID, OrderDate, Status, TotalAmount, CustomerID) VALUES (4, DATE'2026-11-22', 'Pending', 300, 3)
  INTO Orders (OrderID, OrderDate, Status, TotalAmount, CustomerID) VALUES (21, DATE'2026-11-22', 'Pending', 340, 4)
  INTO Orders (OrderID, OrderDate, Status, TotalAmount, CustomerID) VALUES (22, DATE'2026-11-22', 'Pending', 450, 2)
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Order_Details VALUES (1, 1, 1, 1, 1, 750)
  INTO Order_Details VALUES (2, 2, 2, NULL, 1, 750)
  INTO Order_Details VALUES (3,3, 3, 2, 1, 1600)
  INTO Order_Details VALUES (4, 4, 4, NULL, 2, 120)
  INTO Order_Details VALUES (5, 5, 5, 4, 1, 750)
SELECT 1 FROM DUAL;

INSERT ALL
  INTO Payment VALUES (1, 1, 2, DATE'2026-10-01', 'Card', 'Paid', 750)
  INTO Payment VALUES (2, 2, 2, DATE'2026-10-05', 'Cash', 'Paid', 750) 
  INTO Payment VALUES (3, 3, 5, DATE'2026-10-12', 'Card','Pending', 1600) 
  INTO Payment VALUES (4, 4, 5, DATE'2026-10-20', 'Cash', 'Paid', 240)
  INTO Payment VALUES (5, 5, 2, DATE'2026-11-02', 'Card', 'Pending', 750)
SELECT 1 FROM DUAL;