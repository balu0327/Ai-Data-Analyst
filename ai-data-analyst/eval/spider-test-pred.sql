SELECT COUNT(*) AS club_count FROM club
SELECT COUNT(*) AS club_count FROM club
SELECT Name FROM club ORDER BY Name ASC
SELECT Name FROM club ORDER BY Name
SELECT Manager, Captain FROM club
SELECT Manager, Captain FROM club
SELECT Name FROM club WHERE Manufacturer != 'Nike'
SELECT Name FROM club WHERE Manufacturer != 'Nike'
SELECT Name FROM player ORDER BY Wins_count ASC
SELECT Name FROM player ORDER BY Wins_count ASC
SELECT Name FROM player ORDER BY Earnings DESC LIMIT 1
SELECT Name FROM player ORDER BY Earnings DESC LIMIT 1
SELECT DISTINCT Country FROM player WHERE Earnings > 1200000
SELECT DISTINCT Country FROM player WHERE Earnings > 1200000
SELECT Country FROM player WHERE Wins_count > 2 ORDER BY Earnings DESC LIMIT 1
SELECT Country FROM player WHERE Wins_count > 2 ORDER BY Earnings DESC LIMIT 1
SELECT p.Name AS player_name, c.Name AS club_name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT p.Name AS player_name, c.Name AS club_name FROM player p JOIN club c ON p.Club_ID = c.Club_ID
SELECT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID WHERE p.Wins_count > 2
SELECT c.Name FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID, c.Name HAVING COUNT(p.Wins_count) > 2
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT p.Name FROM player p JOIN club c ON p.Club_ID = c.Club_ID WHERE c.Manager = 'Sam Allardyce'
SELECT c.Name, AVG(p.Earnings) AS avg_earnings FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID, c.Name ORDER BY avg_earnings DESC
SELECT c.Name, AVG(p.Earnings) AS avg_earnings FROM club c JOIN player p ON c.Club_ID = p.Club_ID GROUP BY c.Club_ID, c.Name ORDER BY avg_earnings DESC
SELECT Manufacturer, COUNT(*) AS club_count FROM club GROUP BY Manufacturer
SELECT Manufacturer, COUNT(*) AS club_count FROM club GROUP BY Manufacturer
SELECT Manufacturer AS most_common_manufacturer FROM club GROUP BY Manufacturer ORDER BY COUNT(*) DESC LIMIT 1
SELECT Manufacturer AS most_common_manufacturer FROM club GROUP BY Manufacturer ORDER BY COUNT(*) DESC LIMIT 1
SELECT Manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Manufacturer AS manufacturer FROM club GROUP BY Manufacturer HAVING COUNT(*) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(*) > 1
SELECT Country FROM player GROUP BY Country HAVING COUNT(*) > 1
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT Name FROM club WHERE Club_ID NOT IN (SELECT Club_ID FROM player)
SELECT Country FROM player WHERE Earnings > 1400000 OR Earnings < 1100000
SELECT Country FROM player WHERE Earnings > 1400000 INTERSECT SELECT Country FROM player WHERE Earnings < 1100000
SELECT COUNT(DISTINCT Country) AS distinct_countries FROM player
SELECT COUNT(DISTINCT Country) AS country_count FROM player
SELECT Earnings FROM player WHERE Country IN ('Australia', 'Zimbabwe')
SELECT Earnings FROM player WHERE Country IN ('Australia', 'Zimbabwe')
SELECT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.customer_id, c.customer_first_name, c.customer_last_name HAVING COUNT(o.order_id) > 2 AND COUNT(oi.order_item_id) >= 3
SELECT c.customer_id, c.customer_first_name, c.customer_last_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY c.customer_id, c.customer_first_name, c.customer_last_name HAVING COUNT(o.order_id) > 2 AND COUNT(oi.order_item_id) >= 3
SELECT o.order_id, o.order_status_code, COUNT(oi.order_item_id) AS product_count FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code
SELECT o.order_id, o.order_status_code, COUNT(oi.order_item_id) AS product_count FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_status_code
SELECT date_order_placed FROM orders WHERE date_order_placed = (SELECT MIN(date_order_placed) FROM orders) OR order_id IN (SELECT order_id FROM order_items GROUP BY order_id HAVING COUNT(*) > 1)
SELECT MIN(date_order_placed) AS earliest_order_date, date_order_placed AS order_date FROM Orders WHERE order_id IN ( SELECT order_id FROM Order_Items GROUP BY order_id HAVING COUNT(order_item_id) > 1 )
SELECT customer_first_name, customer_middle_initial, customer_last_name FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Orders)
SELECT customer_first_name, customer_last_name, customer_middle_initial FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Orders)
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p WHERE p.product_id NOT IN ( SELECT oi.product_id FROM Order_Items oi GROUP BY oi.product_id HAVING COUNT(*) >= 2 )
SELECT p.product_id, p.product_name, p.product_price, p.product_color FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name, p.product_price, p.product_color HAVING COUNT(oi.order_id) < 2
SELECT order_id, date_order_placed FROM Orders WHERE order_id IN ( SELECT order_id FROM Order_Items GROUP BY order_id HAVING COUNT(order_item_id) >= 2 )
SELECT order_id, date_order_placed FROM Orders WHERE order_id IN ( SELECT order_id FROM Order_Items GROUP BY order_id HAVING COUNT(order_item_id) >= 2 )
SELECT p.product_id, p.product_name, p.product_price, COUNT(*) AS order_count FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id GROUP BY p.product_id, p.product_name, p.product_price ORDER BY order_count DESC LIMIT 1
SELECT p.product_id, p.product_name, p.product_price, COUNT(oi.order_item_id) AS order_count FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name, p.product_price ORDER BY order_count DESC LIMIT 1
SELECT o.order_id, SUM(p.product_price) AS total_price FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id ORDER BY total_price ASC LIMIT 1
SELECT o.order_id, SUM(oi.order_item_id * p.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id ORDER BY total_cost ASC LIMIT 1
SELECT payment_method_code AS most_popular_payment_method FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT payment_method_code AS payment_method, COUNT(*) AS customer_count FROM Customer_Payment_Methods GROUP BY payment_method_code ORDER BY customer_count DESC LIMIT 1
SELECT c.gender_code AS gender, COUNT(DISTINCT p.product_id) AS product_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(DISTINCT p.product_id) AS product_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS order_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT c.gender_code, COUNT(o.order_id) AS order_count FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id GROUP BY c.gender_code
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, pm.payment_method_code FROM Customers c JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, pm.payment_method_code FROM Customers c JOIN Customer_Payment_Methods pm ON c.customer_id = pm.customer_id
SELECT i.invoice_status_code, i.invoice_date, s.shipment_date FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number
SELECT invoice_status_code, invoice_date, shipment_date FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON p.product_id = oi.product_id JOIN Shipment_Items si ON oi.order_item_id = si.order_item_id JOIN Shipments s ON si.shipment_id = s.shipment_id
SELECT p.product_name, s.shipment_date FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id JOIN Shipment_Items si ON si.order_item_id = oi.order_item_id JOIN Shipments s ON s.shipment_id = si.shipment_id
SELECT order_item_status_code, shipment_tracking_number FROM Order_Items JOIN Shipment_Items ON Order_Items.order_item_id = Shipment_Items.order_item_id JOIN Shipments ON Shipment_Items.shipment_id = Shipments.shipment_id
SELECT order_item_status_code, shipment_tracking_number FROM Order_Items oi JOIN Shipments s ON oi.order_id = s.order_id
SELECT p.product_name, p.product_color FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id JOIN Shipments s ON s.order_id = oi.order_id JOIN Shipment_Items si ON si.order_item_id = oi.order_item_id WHERE s.shipment_date IS NOT NULL
SELECT p.product_name, p.product_color FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id JOIN Shipments s ON s.order_id = oi.order_id
SELECT DISTINCT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id JOIN Orders o ON o.order_id = oi.order_id JOIN Customers c ON c.customer_id = o.customer_id WHERE c.gender_code = 'Female'
SELECT DISTINCT p.product_name, p.product_price, p.product_description FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id JOIN Orders o ON o.order_id = oi.order_id JOIN Customers c ON c.customer_id = o.customer_id WHERE c.gender_code = 'Female'
SELECT 'no query'
SELECT DISTINCT invoice_status_code FROM Invoices WHERE invoice_number NOT IN (SELECT invoice_number FROM Shipments)
SELECT o.order_id, o.date_order_placed, SUM(oi.order_item_status_code = 'Delivered' * p.product_price) AS total_cost FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id GROUP BY o.order_id, o.date_order_placed
SELECT o.order_id, o.date_order_placed AS order_date, SUM(i.order_item_status_code = 'Delivered' * p.product_price) AS total_amount_paid FROM orders o JOIN order_items i ON o.order_id = i.order_id JOIN products p ON i.product_id = p.product_id GROUP BY o.order_id, o.date_order_placed
SELECT COUNT(DISTINCT customer_id) AS customer_count FROM orders
SELECT COUNT(DISTINCT customer_id) AS customer_count FROM orders
SELECT COUNT(DISTINCT order_item_status_code) AS item_state_count FROM Order_Items
SELECT COUNT(DISTINCT order_item_status_code) AS item_status_count FROM Order_Items
SELECT COUNT(DISTINCT payment_method_code) AS payment_method_count FROM Customer_Payment_Methods
SELECT COUNT(DISTINCT payment_method_code) AS payment_method_count FROM Customer_Payment_Methods
SELECT login_name, login_password FROM Customers WHERE phone_number LIKE '+12%'
SELECT login_name, login_password FROM Customers WHERE phone_number LIKE '+12%'
SELECT product_size FROM products WHERE product_name LIKE '%Dell%'
SELECT product_size FROM products WHERE product_name LIKE '%Dell%'
SELECT product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT product_price, product_size FROM Products WHERE product_price > (SELECT AVG(product_price) FROM Products)
SELECT COUNT(*) AS product_count FROM Products WHERE product_id NOT IN (SELECT product_id FROM Order_Items)
SELECT COUNT(*) AS product_count FROM Products WHERE product_id NOT IN (SELECT product_id FROM Order_Items)
SELECT COUNT(*) AS customer_count FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Customer_Payment_Methods)
SELECT COUNT(*) AS customer_count FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Customer_Payment_Methods)
SELECT DISTINCT order_status_code, date_order_placed FROM orders
SELECT order_status_code, date_order_placed FROM orders
SELECT address_line_1, town_city, county FROM Customers WHERE country = 'USA'
SELECT address_line_1, town_city, county FROM Customers WHERE country = 'USA'
SELECT c.customer_first_name, p.product_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT c.customer_first_name, p.product_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
SELECT COUNT(*) AS item_count FROM shipment_items
SELECT COUNT(*) AS product_count FROM Shipment_Items
SELECT AVG(product_price) AS average_price FROM Products
SELECT AVG(product_price) AS average_price FROM products
SELECT AVG(p.product_price) AS average_price FROM Order_Items oi JOIN Products p ON p.product_id = oi.product_id
SELECT AVG(product_price) AS average_price FROM Products WHERE product_id IN (SELECT product_id FROM Order_Items)
SELECT email_address, town_city, county FROM Customers GROUP BY gender_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.email_address, c.town_city, c.county FROM Customers c WHERE c.gender_code = ( SELECT gender_code FROM ( SELECT gender_code, COUNT(*) AS order_count FROM Orders o JOIN Customers c ON o.customer_id = c.customer_id GROUP BY gender_code ) ORDER BY order_count ASC LIMIT 1 )
SELECT DISTINCT o.date_order_placed FROM orders o JOIN customer_payment_methods cmp ON o.customer_id = cmp.customer_id GROUP BY o.customer_id, o.date_order_placed HAVING COUNT(cmp.payment_method_code) >= 2
SELECT DISTINCT o.date_order_placed FROM orders o JOIN customer_payment_methods cmp ON o.customer_id = cmp.customer_id GROUP BY o.customer_id, o.date_order_placed HAVING COUNT(cmp.payment_method_code) >= 2
SELECT order_status_code FROM orders GROUP BY order_status_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT order_status_code, COUNT(*) AS order_count FROM Orders GROUP BY order_status_code ORDER BY order_count ASC LIMIT 1
SELECT p.product_id, p.product_description FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id GROUP BY p.product_id, p.product_description HAVING COUNT(oi.order_item_id) > 3
SELECT p.product_id, p.product_description FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id GROUP BY p.product_id, p.product_description HAVING COUNT(oi.order_item_id) > 3
SELECT i.invoice_date, i.invoice_number FROM Invoices i JOIN Shipments s ON i.invoice_number = s.invoice_number GROUP BY i.invoice_number HAVING COUNT(*) >= 2
SELECT invoice_number, invoice_date FROM Invoices WHERE invoice_number IN ( SELECT invoice_number FROM Shipments GROUP BY invoice_number HAVING COUNT(*) >= 2 )
SELECT shipment_tracking_number, shipment_date FROM shipments
SELECT shipment_tracking_number, shipment_date FROM shipments
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT product_color, product_description, product_size FROM Products WHERE product_price < (SELECT MAX(product_price) FROM Products)
SELECT Name FROM director WHERE Age > (SELECT AVG(Age) FROM director)
SELECT name FROM director ORDER BY age DESC LIMIT 1
SELECT COUNT(*) AS channel_count FROM channel WHERE internet LIKE '%bbc%'
SELECT COUNT(DISTINCT digital_terrestrial_channel) AS digital_channel_count FROM channel WHERE digital_terrestrial_channel != 'unavailable'
SELECT Title FROM program ORDER BY Start_Year DESC
SELECT d.Name AS director_name FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID, d.Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.Name, d.Age FROM director d JOIN program p ON d.Director_ID = p.Director_ID GROUP BY d.Director_ID, d.Name, d.Age ORDER BY COUNT(p.Program_ID) DESC LIMIT 1
SELECT title FROM program ORDER BY start_year DESC LIMIT 1
SELECT c.Name, c.Internet AS website_link FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID, c.Name, c.Internet HAVING COUNT(p.Program_ID) > 1
SELECT c.Name AS channel_name, COUNT(p.Program_ID) AS program_count FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Name
SELECT COUNT(*) AS channel_count FROM channel WHERE Channel_ID NOT IN (SELECT Channel_ID FROM program)
SELECT d.Name FROM director d JOIN program p ON d.Director_ID = p.Director_ID WHERE p.Title = 'Dracula'
SELECT c.Name, c.Internet FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID GROUP BY c.Channel_ID, c.Name, c.Internet ORDER BY COUNT(p.Program_ID) DESC LIMIT 1
SELECT Name FROM director WHERE Age BETWEEN 30 AND 60
SELECT DISTINCT c.Name FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID JOIN director d ON p.Director_ID = d.Director_ID WHERE d.Age < 40 INTERSECT SELECT DISTINCT c.Name FROM channel c JOIN program p ON c.Channel_ID = p.Channel_ID JOIN director d ON p.Director_ID = d.Director_ID WHERE d.Age > 60
SELECT Channel_ID, Name FROM channel WHERE Channel_ID NOT IN (SELECT Channel_ID FROM program WHERE Director_ID = (SELECT Director_ID FROM director WHERE Name = 'Hank Baskett'))
SELECT COUNT(*) AS radio_count FROM radio
SELECT transmitter FROM radio ORDER BY erp_kw ASC
SELECT tv_show_name, Original_Airdate FROM tv_show
SELECT station_name FROM city_channel WHERE affiliation != 'ABC'
SELECT Transmitter FROM radio WHERE ERP_kW > 150 OR ERP_kW < 30
SELECT Transmitter FROM radio ORDER BY ERP_kW DESC LIMIT 1
SELECT AVG(ERP_kW) AS average_erp FROM radio
SELECT affiliation, COUNT(*) AS channel_count FROM city_channel GROUP BY affiliation
SELECT affiliation AS most_common_affiliation FROM city_channel GROUP BY affiliation ORDER BY COUNT(*) DESC LIMIT 1
SELECT affiliation FROM city_channel GROUP BY affiliation HAVING COUNT(*) > 3
SELECT city, station_name FROM city_channel ORDER BY station_name ASC
SELECT r.Transmitter, cc.City FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID
SELECT r.Transmitter, cc.Station_name FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID JOIN city_channel cc ON ccr.City_channel_ID = cc.ID ORDER BY r.ERP_kW DESC
SELECT r.Transmitter, COUNT(ccr.City_channel_ID) AS channel_count FROM radio r JOIN city_channel_radio ccr ON r.Radio_ID = ccr.Radio_ID GROUP BY r.Transmitter
SELECT DISTINCT transmitter FROM radio WHERE radio_id NOT IN (SELECT city_channel_radio.radio_id FROM city_channel_radio)
SELECT Model FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle WHERE Power > 6000)
SELECT Model FROM vehicle WHERE Power > 6000 ORDER BY Top_Speed DESC LIMIT 1
SELECT Name FROM driver WHERE Citizenship = 'United States'
SELECT Name FROM driver WHERE Citizenship = 'United States'
SELECT Driver_ID, COUNT(Vehicle_ID) AS vehicle_count FROM vehicle_driver GROUP BY Driver_ID ORDER BY vehicle_count DESC LIMIT 1
SELECT Driver_ID, COUNT(Vehicle_ID) AS vehicle_count FROM vehicle_driver GROUP BY Driver_ID ORDER BY vehicle_count DESC LIMIT 1
SELECT MAX(Power) AS max_power, AVG(Power) AS avg_power FROM vehicle WHERE Builder = 'Zhuzhou'
SELECT MAX(Power) AS max_power, AVG(Power) AS avg_power FROM vehicle WHERE Builder = 'Zhuzhou'
SELECT Vehicle_ID FROM vehicle_driver GROUP BY Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT Vehicle_ID FROM vehicle_driver GROUP BY Vehicle_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT Top_Speed, Power FROM vehicle WHERE Build_Year = '1996'
SELECT Top_Speed, Power FROM vehicle WHERE Build_Year = '1996'
SELECT Build_Year, Model, Builder FROM vehicle
SELECT Build_Year, Model, Builder FROM vehicle
SELECT COUNT(DISTINCT Driver_ID) AS driver_count FROM vehicle_driver JOIN vehicle ON vehicle.Vehicle_ID = vehicle_driver.Vehicle_ID WHERE vehicle.Build_Year = '2012'
SELECT COUNT(DISTINCT v.Driver_ID) AS driver_count FROM vehicle_driver v JOIN vehicle vh ON v.Vehicle_ID = vh.Vehicle_ID WHERE vh.Build_Year = '2012'
SELECT COUNT(*) AS driver_count FROM driver WHERE Racing_Series = 'NASCAR'
SELECT COUNT(*) AS driver_count FROM driver WHERE Racing_Series = 'NASCAR'
SELECT AVG(Top_Speed) AS average_top_speed FROM vehicle
SELECT AVG(Top_Speed) AS average_top_speed FROM vehicle
SELECT DISTINCT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT d.Name FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Power > 5000
SELECT Model FROM vehicle WHERE Total_Production > '100' OR Top_Speed > 150
SELECT Model FROM vehicle WHERE Total_Production > '100' OR Top_Speed > 150
SELECT Model, Build_Year FROM vehicle WHERE Model LIKE '%DJ%'
SELECT Model, Build_Year FROM vehicle WHERE Model LIKE '%DJ%'
SELECT Model FROM vehicle WHERE Vehicle_ID NOT IN (SELECT Vehicle_ID FROM vehicle_driver)
SELECT Model FROM vehicle WHERE Vehicle_ID NOT IN (SELECT Vehicle_ID FROM vehicle_driver)
SELECT v.Vehicle_ID, v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID, v.Model HAVING COUNT(vd.Driver_ID) >= 2 OR v.Builder = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID GROUP BY v.Vehicle_ID, v.Model HAVING COUNT(vd.Driver_ID) = 2 OR v.Builder = 'Ziyang'
SELECT v.Vehicle_ID, v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID JOIN driver d ON d.Driver_ID = vd.Driver_ID WHERE d.Name = 'Jeff Gordon' GROUP BY v.Vehicle_ID, v.Model HAVING COUNT(vd.Driver_ID) > 2 OR d.Name = 'Jeff Gordon'
SELECT v.Vehicle_ID, v.Model FROM vehicle v JOIN vehicle_driver vd ON v.Vehicle_ID = vd.Vehicle_ID WHERE vd.Driver_ID = 1 GROUP BY v.Vehicle_ID, v.Model HAVING COUNT(vd.Driver_ID) > 2
SELECT COUNT(*) AS vehicle_count FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT COUNT(*) AS vehicle_count FROM vehicle WHERE Top_Speed = (SELECT MAX(Top_Speed) FROM vehicle)
SELECT Name FROM driver ORDER BY Name
SELECT Name FROM driver ORDER BY Name
SELECT Racing_Series, COUNT(*) AS driver_count FROM driver GROUP BY Racing_Series
SELECT Racing_Series, COUNT(Driver_ID) AS driver_count FROM driver GROUP BY Racing_Series
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT d.Name, d.Citizenship FROM driver d JOIN vehicle_driver vd ON d.Driver_ID = vd.Driver_ID JOIN vehicle v ON vd.Vehicle_ID = v.Vehicle_ID WHERE v.Model = 'DJ1'
SELECT COUNT(*) AS driver_count FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) AS driver_count FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM vehicle_driver)
SELECT COUNT(*) AS exam_count FROM Exams
SELECT COUNT(*) AS exam_count FROM Exams
SELECT DISTINCT subject_code FROM exams ORDER BY subject_code ASC
SELECT DISTINCT subject_code FROM exams ORDER BY subject_code
SELECT Exam_Name, Exam_Date FROM Exams WHERE Subject_Code != 'Database'
SELECT Exam_Date, Exam_Name FROM Exams WHERE Subject_Code != 'Database'
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT Exam_Date FROM Exams WHERE Subject_Code LIKE '%data%' ORDER BY Exam_Date DESC
SELECT Type_of_Question_Code AS question_type, COUNT(*) AS question_count FROM Questions GROUP BY Type_of_Question_Code
SELECT Type_of_Question_Code, COUNT(*) AS question_count FROM Questions GROUP BY Type_of_Question_Code
SELECT DISTINCT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal'
SELECT DISTINCT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal'
SELECT COUNT(DISTINCT Comments) AS comment_count FROM Student_Answers
SELECT COUNT(DISTINCT Comments) AS comment_count FROM Student_Answers
SELECT Student_Answer_Text, COUNT(*) AS count FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY count DESC
SELECT Student_Answer_Text, COUNT(*) AS frequency FROM Student_Answers GROUP BY Student_Answer_Text ORDER BY frequency DESC
SELECT s.First_Name, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID
SELECT s.First_Name, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID
SELECT s.Email_Adress, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID ORDER BY sa.Date_of_Answer DESC
SELECT s.Email_Adress, sa.Date_of_Answer FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID ORDER BY sa.Date_of_Answer DESC
SELECT Assessment FROM Student_Assessments GROUP BY Assessment ORDER BY COUNT(*) ASC LIMIT 1
SELECT Assessment AS assessment, COUNT(*) AS frequency FROM Student_Assessments GROUP BY Assessment ORDER BY frequency ASC LIMIT 1
SELECT s.First_Name FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID GROUP BY s.Student_ID, s.First_Name HAVING COUNT(sa.Student_Answer_ID) >= 2
SELECT s.First_Name FROM Students s JOIN Student_Answers sa ON s.Student_ID = sa.Student_ID GROUP BY s.Student_ID, s.First_Name HAVING COUNT(sa.Student_Answer_ID) >= 2
SELECT Valid_Answer_Text FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY COUNT(*) DESC LIMIT 1
SELECT Valid_Answer_Text FROM Valid_Answers GROUP BY Valid_Answer_Text ORDER BY COUNT(*) DESC LIMIT 1
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT Last_Name FROM Students WHERE Gender_MFU != 'M'
SELECT Gender_MFU AS gender, COUNT(*) AS student_count FROM Students GROUP BY Gender_MFU
SELECT Gender_MFU AS gender_code, COUNT(*) AS student_count FROM Students GROUP BY Gender_MFU
SELECT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M')
SELECT Last_Name FROM Students WHERE Gender_MFU IN ('F', 'M')
SELECT First_Name FROM Students WHERE Student_ID NOT IN (SELECT Student_ID FROM Student_Answers)
SELECT First_Name FROM Students WHERE Student_ID NOT IN (SELECT Student_ID FROM Student_Answers)
SELECT Student_Answer_Text FROM Student_Answers WHERE Student_Answer_Text IN ( SELECT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal' ) AND Student_Answer_Text IN ( SELECT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Absent' )
SELECT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Normal' INTERSECT SELECT Student_Answer_Text FROM Student_Answers WHERE Comments = 'Absent'
SELECT Type_of_Question_Code AS question_type FROM Questions GROUP BY Type_of_Question_Code HAVING COUNT(*) >= 3
SELECT Type_of_Question_Code FROM Questions GROUP BY Type_of_Question_Code HAVING COUNT(*) >= 3
SELECT * FROM Students
SELECT * FROM Students
SELECT COUNT(*) AS address_count FROM addresses
SELECT COUNT(*) AS address_count FROM addresses
SELECT address_id, address_details FROM addresses
SELECT address_id, address_details FROM addresses
SELECT COUNT(*) AS product_count FROM products
SELECT COUNT(*) AS product_count FROM products
SELECT product_id, product_type_code, product_name FROM products
SELECT product_id, product_type_code, product_name FROM products
SELECT product_price FROM products WHERE product_name = 'Monitor'
SELECT product_price AS monitor_price FROM products WHERE product_name = 'Monitor'
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT MIN(product_price) AS min_price, AVG(product_price) AS avg_price, MAX(product_price) AS max_price FROM Products
SELECT AVG(product_price) AS average_price FROM Products WHERE product_type_code = 'Clothes'
SELECT AVG(product_price) AS avg_price FROM products WHERE product_type_code = 'Clothes'
SELECT COUNT(*) AS hardware_count FROM products WHERE product_type_code = 'Hardware'
SELECT COUNT(*) AS hardware_count FROM products WHERE product_type_code = 'Hardware'
SELECT product_name FROM products WHERE product_price > (SELECT AVG(product_price) FROM products)
SELECT product_name FROM products WHERE product_price > (SELECT AVG(product_price) FROM products)
SELECT product_name FROM Products WHERE product_type_code = 'Hardware' AND product_price > (SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Hardware')
SELECT product_name FROM Products WHERE product_type_code = 'Hardware' AND product_price > (SELECT AVG(product_price) FROM Products WHERE product_type_code = 'Hardware')
SELECT product_name FROM products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT product_name FROM products WHERE product_type_code = 'Clothes' ORDER BY product_price DESC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT product_id, product_name FROM Products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC LIMIT 1
SELECT product_name FROM products ORDER BY product_price DESC
SELECT product_name FROM products ORDER BY product_price DESC
SELECT product_name FROM products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC
SELECT product_name FROM products WHERE product_type_code = 'Hardware' ORDER BY product_price ASC
SELECT product_type_code, COUNT(*) AS product_count FROM Products GROUP BY product_type_code
SELECT product_type_code, COUNT(*) AS product_count FROM Products GROUP BY product_type_code
SELECT product_type_code, AVG(product_price) AS avg_price FROM Products GROUP BY product_type_code
SELECT product_type_code, AVG(product_price) AS average_price FROM Products GROUP BY product_type_code
SELECT product_type_code FROM products GROUP BY product_type_code HAVING COUNT(*) >= 2
SELECT product_type_code FROM products GROUP BY product_type_code HAVING COUNT(*) >= 2
SELECT product_type_code AS product_type, COUNT(*) AS product_count FROM Products GROUP BY product_type_code ORDER BY product_count DESC LIMIT 1
SELECT product_type_code AS most_frequent_type FROM Products GROUP BY product_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) AS customer_count FROM customers
SELECT COUNT(*) AS customer_count FROM customers
SELECT customer_id, customer_name FROM customers
SELECT customer_id, customer_name FROM customers
SELECT customer_address, customer_phone, customer_email FROM Customers WHERE customer_name = 'Jeromy'
SELECT a.address_details, c.customer_phone, c.customer_email FROM Customers c JOIN Addresses a ON c.address_id = a.address_id WHERE c.customer_name = 'Jeromy'
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code
SELECT payment_method_code, COUNT(*) AS customer_count FROM Customers GROUP BY payment_method_code
SELECT payment_method_code AS most_common_method FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT payment_method_code AS most_common_payment_method FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT customer_name, payment_method_code FROM Customers GROUP BY customer_name, payment_method_code HAVING COUNT(*) = (SELECT MIN(c) FROM (SELECT COUNT(*) AS c FROM Customers GROUP BY payment_method_code))
SELECT customer_name FROM Customers GROUP BY payment_method_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT payment_method_code, customer_number FROM Customers WHERE customer_name = 'Jeromy'
SELECT payment_method_code, customer_number FROM Customers WHERE customer_name = 'Jeromy'
SELECT DISTINCT payment_method_code FROM Customers
SELECT DISTINCT payment_method_code FROM Customers
SELECT product_id, product_type_code FROM products ORDER BY product_name
SELECT product_id, product_type_code FROM products ORDER BY product_name
SELECT product_type_code AS least_products_type FROM Products GROUP BY product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT product_type_code FROM products GROUP BY product_type_code ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) AS order_count FROM customer_orders
SELECT COUNT(*) AS order_count FROM customer_orders
SELECT o.order_id, o.order_date, o.order_status_code FROM Customer_Orders o JOIN Customers c ON c.customer_id = o.customer_id WHERE c.customer_name = 'Jeromy'
SELECT o.order_id, o.order_date, o.order_status_code FROM Customer_Orders o JOIN Customers c ON c.customer_id = o.customer_id WHERE c.customer_name = 'Jeromy'
SELECT c.customer_name, c.customer_id, COUNT(o.order_id) AS order_count FROM Customers c JOIN Customer_Orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name
SELECT c.customer_name, c.customer_id, COUNT(o.order_id) AS order_count FROM Customers c JOIN Customer_Orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name, c.customer_phone, c.customer_email ORDER BY COUNT(co.order_id) DESC LIMIT 1
SELECT c.customer_id, c.customer_name, c.customer_phone, c.customer_email FROM Customers c JOIN Customer_Orders co ON c.customer_id = co.customer_id GROUP BY c.customer_id, c.customer_name, c.customer_phone, c.customer_email ORDER BY COUNT(co.order_id) DESC LIMIT 1
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code, COUNT(*) AS order_count FROM Customer_Orders GROUP BY order_status_code
SELECT order_status_code AS most_common_status FROM Customer_Orders GROUP BY order_status_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT order_status_code AS most_frequent_status FROM Customer_Orders GROUP BY order_status_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) AS customer_count FROM customers WHERE customer_id NOT IN (SELECT customer_id FROM customer_orders)
SELECT COUNT(*) AS customer_count FROM Customers WHERE customer_id NOT IN (SELECT customer_id FROM Customer_Orders)
SELECT product_name FROM products WHERE product_id NOT IN (SELECT product_id FROM order_items)
SELECT product_name FROM products WHERE product_id NOT IN (SELECT product_id FROM order_items)
SELECT SUM(order_quantity) AS total_ordered FROM Order_Items oi JOIN Products p ON p.product_id = oi.product_id WHERE p.product_name = 'Monitor'
SELECT SUM(order_quantity) AS total_ordered FROM Order_Items JOIN Products ON Products.product_id = Order_Items.product_id WHERE product_name = 'Monitor'
SELECT COUNT(DISTINCT c.customer_id) AS customer_count FROM Customers c JOIN Customer_Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT o.customer_id) AS customer_count FROM Customer_Orders o JOIN Order_Items oi ON oi.order_id = o.order_id JOIN Products p ON p.product_id = oi.product_id WHERE p.product_name = 'Monitor'
SELECT COUNT(DISTINCT customer_id) AS customer_count FROM Customer_Orders
SELECT COUNT(DISTINCT customer_id) AS customer_count FROM Customer_Orders
SELECT customer_id FROM customers WHERE customer_id NOT IN (SELECT customer_id FROM customer_orders)
SELECT customer_id FROM customers WHERE customer_id NOT IN (SELECT customer_id FROM customer_orders)
SELECT o.order_date, o.order_id FROM Customer_Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_date HAVING SUM(oi.order_quantity) > 6 OR COUNT(oi.product_id) > 3
SELECT o.order_id, o.order_date FROM Customer_Orders o JOIN Order_Items oi ON o.order_id = oi.order_id GROUP BY o.order_id, o.order_date HAVING SUM(oi.order_quantity) > 6 OR COUNT(oi.product_id) > 3
SELECT COUNT(*) AS building_count FROM building
SELECT COUNT(*) AS building_count FROM building
SELECT Name FROM building ORDER BY Number_of_Stories ASC
SELECT Name FROM building ORDER BY Number_of_Stories ASC
SELECT Address FROM building ORDER BY Completed_Year DESC
SELECT Address FROM building ORDER BY Completed_Year DESC
SELECT MAX(Number_of_Stories) AS max_stories FROM building WHERE Completed_Year != 1980
SELECT MAX(Number_of_Stories) AS max_stories FROM building WHERE Completed_Year != 1980
SELECT AVG(Population) AS average_population FROM region
SELECT AVG(Population) AS average_population FROM region
SELECT name FROM region ORDER BY name ASC
SELECT name FROM region ORDER BY name
SELECT Capital FROM region WHERE Area > 10000
SELECT Capital FROM region WHERE Area > 10000
SELECT Capital FROM region ORDER BY Population DESC LIMIT 1
SELECT Name, Capital FROM region ORDER BY Population DESC LIMIT 1
SELECT name FROM region ORDER BY area DESC LIMIT 5
SELECT name FROM region ORDER BY area DESC LIMIT 5
SELECT b.Name AS building_name, r.Name AS region_name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT b.Name AS building_name, r.Name AS region_name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT r.Name FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID, r.Name HAVING COUNT(*) > 1
SELECT r.Name AS region_name FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID, r.Name HAVING COUNT(*) > 1
SELECT r.Capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID, r.Capital ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.Name AS region_name, r.Capital AS capital FROM region r JOIN building b ON r.Region_ID = b.Region_ID GROUP BY r.Region_ID, r.Name, r.Capital ORDER BY COUNT(*) DESC LIMIT 1
SELECT b.address, r.capital FROM building b JOIN region r ON b.region_id = r.region_id
SELECT b.Address, r.Name FROM building b JOIN region r ON b.Region_ID = r.Region_ID
SELECT SUM(Number_of_Stories) AS total_stories FROM building b JOIN region r ON r.Region_ID = b.Region_ID WHERE r.Name = 'Abruzzo'
SELECT b.Name, b.Number_of_Stories FROM building b JOIN region r ON b.Region_ID = r.Region_ID WHERE r.Name = 'Abruzzo'
SELECT Completed_Year, COUNT(*) AS building_count FROM building GROUP BY Completed_Year ORDER BY Completed_Year
SELECT completed_year, COUNT(*) AS building_count FROM building GROUP BY completed_year
SELECT Completed_Year AS year FROM building GROUP BY Completed_Year ORDER BY COUNT(*) DESC LIMIT 1
SELECT completed_year AS year, COUNT(*) AS building_count FROM building GROUP BY completed_year ORDER BY building_count DESC LIMIT 1
SELECT name FROM region WHERE region_id NOT IN (SELECT region_id FROM building)
SELECT name FROM region WHERE region_id NOT IN (SELECT region_id FROM building)
SELECT completed_year FROM building WHERE number_of_stories > 20 INTERSECT SELECT completed_year FROM building WHERE number_of_stories < 15
SELECT DISTINCT completed_year FROM building WHERE number_of_stories > 20 INTERSECT SELECT DISTINCT completed_year FROM building WHERE number_of_stories < 15
SELECT DISTINCT Address FROM building
SELECT DISTINCT Address FROM building
SELECT Completed_Year FROM building ORDER BY Number_of_Stories DESC
SELECT Name, Completed_Year FROM building ORDER BY Number_of_Stories DESC
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT Channel_Details FROM Channels ORDER BY Channel_Details
SELECT COUNT(*) AS service_count FROM services
SELECT COUNT(*) AS service_count FROM services
SELECT Analytical_Layer_Type_Code AS most_common_type FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT Analytical_Layer_Type_Code AS most_common_type FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON cas.Service_ID = s.Service_ID JOIN Customers c ON c.Customer_ID = cas.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch'
SELECT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON cas.Service_ID = s.Service_ID JOIN Customers c ON c.Customer_ID = cas.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch'
SELECT s.Service_Details FROM Services s JOIN Customer_Interactions ci ON ci.Service_ID = s.Service_ID GROUP BY s.Service_ID, s.Service_Details HAVING COUNT(*) > 3
SELECT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON s.Service_ID = cas.Service_ID GROUP BY s.Service_ID, s.Service_Details HAVING COUNT(cas.Customer_ID) > 3
SELECT c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON ci.Customer_ID = c.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.Customer_Details, COUNT(cs.Service_ID) AS service_count FROM Customers c JOIN Customers_and_Services cs ON c.Customer_ID = cs.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details ORDER BY service_count DESC LIMIT 1
SELECT c.Customer_Details AS customer_name, COUNT(DISTINCT cs.Service_ID) AS service_count FROM Customers c JOIN Customers_and_Services cs ON c.Customer_ID = cs.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details ORDER BY service_count DESC LIMIT 1
SELECT c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID GROUP BY c.Customer_ID, c.Customer_Details ORDER BY COUNT(DISTINCT cas.Service_ID) DESC LIMIT 1
SELECT Customer_Details FROM Customers WHERE Customer_ID NOT IN (SELECT Customer_ID FROM Customer_Interactions)
SELECT Customer_Details FROM Customers WHERE Customer_ID NOT IN (SELECT Customer_ID FROM Customer_Interactions)
SELECT c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID JOIN Services s ON cas.Service_ID = s.Service_ID WHERE s.Service_Details = (SELECT Service_Details FROM Services GROUP BY Service_Details ORDER BY COUNT(*) ASC LIMIT 1)
SELECT DISTINCT c.Customer_Details FROM Customers c JOIN Customers_and_Services cas ON c.Customer_ID = cas.Customer_ID JOIN Services s ON cas.Service_ID = s.Service_ID GROUP BY c.Customer_Details ORDER BY COUNT(s.Service_Details) ASC LIMIT 1
SELECT COUNT(DISTINCT Customers_and_Services_Details) AS distinct_details_count FROM Customers_and_Services
SELECT COUNT(DISTINCT Services_and_Channels_Details) AS total_details FROM Customer_Interactions
SELECT Customer_Details FROM Customers WHERE Customer_Details LIKE '%Kutch%'
SELECT Customer_Details FROM Customers WHERE Customer_Details LIKE '%Kutch%'
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON cas.Service_ID = s.Service_ID JOIN Customers c ON c.Customer_ID = cas.Customer_ID JOIN Customer_Interactions ci ON ci.Service_ID = s.Service_ID WHERE c.Customer_Details = 'Hardy Kutch' OR ci.Services_and_Channels_Details = 'good'
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON cas.Service_ID = s.Service_ID JOIN Customers c ON c.Customer_ID = cas.Customer_ID JOIN Customer_Interactions ci ON ci.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch' OR ci.Services_and_Channels_Details = 'good'
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON cas.Service_ID = s.Service_ID JOIN Customers c ON c.Customer_ID = cas.Customer_ID JOIN Customer_Interactions ci ON ci.Customer_ID = c.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch' AND ci.Services_and_Channels_Details = 'bad'
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customers_and_Services cas ON cas.Service_ID = s.Service_ID JOIN Customer_Interactions ci ON ci.Service_ID = s.Service_ID JOIN Customers c ON c.Customer_ID = ci.Customer_ID WHERE c.Customer_Details = 'Hardy Kutch' AND ci.Services_and_Channels_Details = 'bad'
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customer_Interactions ci ON ci.Service_ID = s.Service_ID JOIN Channels c ON c.Channel_ID = ci.Channel_ID WHERE c.Channel_Details = '15 ij'
SELECT DISTINCT s.Service_Details FROM Services s JOIN Customer_Interactions ci ON ci.Service_ID = s.Service_ID WHERE ci.Channel_ID = (SELECT Channel_ID FROM Channels WHERE Channel_Details = '15 ij')
SELECT c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON ci.Customer_ID = c.Customer_ID WHERE ci.Status_Code = 'Stuck' AND ci.Services_and_Channels_Details = 'bad'
SELECT c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON ci.Customer_ID = c.Customer_ID WHERE ci.Status_Code = 'Stuck' AND ci.Services_and_Channels_Details = 'bad'
SELECT COUNT(*) AS successful_integration_platforms FROM Integration_Platform WHERE Integration_Platform_Details = 'Success'
SELECT COUNT(*) AS success_count FROM Integration_Platform WHERE Integration_Platform_Details = 'Success'
SELECT 'no query'
SELECT DISTINCT c.Customer_Details FROM Customers c JOIN Customer_Interactions ci ON ci.Customer_ID = c.Customer_ID JOIN Integration_Platform ip ON ip.Customer_Interaction_ID = ci.Customer_Interaction_ID WHERE ip.Integration_Platform_Details = 'Fail'
SELECT Service_Details FROM Services WHERE Service_ID NOT IN (SELECT Service_ID FROM Customers_and_Services)
SELECT Service_Details FROM Services WHERE Service_ID NOT IN (SELECT Service_ID FROM Customers_and_Services)
SELECT Analytical_Layer_Type_Code, COUNT(*) AS usage_count FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code
SELECT Analytical_Layer_Type_Code, COUNT(*) AS usage_count FROM Analytical_Layer GROUP BY Analytical_Layer_Type_Code
SELECT s.Service_Details FROM Services s JOIN Customers_and_Services cs ON s.Service_ID = cs.Service_ID WHERE cs.Customers_and_Services_Details = 'Unsatisfied'
SELECT s.service_details FROM services s JOIN customers_and_services cas ON s.service_id = cas.service_id WHERE cas.customers_and_services_details = 'Unsatisfied'
SELECT COUNT(*) AS vehicle_count FROM Vehicles
SELECT COUNT(*) AS vehicle_count FROM Vehicles
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT name FROM Vehicles ORDER BY Model_year DESC
SELECT DISTINCT Type_of_powertrain FROM Vehicles
SELECT DISTINCT Type_of_powertrain FROM Vehicles
SELECT name, type_of_powertrain, annual_fuel_cost FROM Vehicles WHERE model_year IN (2013, 2014)
SELECT name, Type_of_powertrain, Annual_fuel_cost FROM Vehicles WHERE Model_year IN (2013, 2014)
SELECT Type_of_powertrain FROM Vehicles WHERE Model_year IN (2013, 2014) GROUP BY Type_of_powertrain HAVING COUNT(DISTINCT Model_year) = 2
SELECT Type_of_powertrain FROM Vehicles WHERE Model_year IN (2013, 2014) GROUP BY Type_of_powertrain HAVING COUNT(DISTINCT Model_year) = 2
SELECT Type_of_powertrain, COUNT(*) AS vehicle_count FROM Vehicles GROUP BY Type_of_powertrain
SELECT Type_of_powertrain, COUNT(*) AS vehicle_count FROM Vehicles GROUP BY Type_of_powertrain
SELECT Type_of_powertrain AS powertrain_type, COUNT(*) AS vehicle_count FROM Vehicles GROUP BY Type_of_powertrain ORDER BY vehicle_count DESC LIMIT 1
SELECT Type_of_powertrain AS most_common_powertrain FROM Vehicles GROUP BY Type_of_powertrain ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(annual_fuel_cost) AS min_annual_fuel_cost, MAX(annual_fuel_cost) AS max_annual_fuel_cost, AVG(annual_fuel_cost) AS avg_annual_fuel_cost FROM Vehicles
SELECT MIN(annual_fuel_cost) AS min_annual_fuel_cost, MAX(annual_fuel_cost) AS max_annual_fuel_cost, AVG(annual_fuel_cost) AS avg_annual_fuel_cost FROM Vehicles
SELECT name, Model_year FROM Vehicles WHERE City_fuel_economy_rate <= Highway_fuel_economy_rate
SELECT name, Model_year FROM Vehicles WHERE City_fuel_economy_rate <= Highway_fuel_economy_rate
SELECT Type_of_powertrain, AVG(Annual_fuel_cost) AS average_annual_fuel_cost FROM Vehicles GROUP BY Type_of_powertrain HAVING COUNT(*) >= 2
SELECT Type_of_powertrain, AVG(Annual_fuel_cost) AS average_annual_fuel_cost FROM Vehicles GROUP BY Type_of_powertrain HAVING COUNT(*) >= 2
SELECT name, age, membership_credit FROM Customers
SELECT name, age, membership_credit FROM Customers
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT name, age FROM Customers ORDER BY membership_credit DESC LIMIT 1
SELECT AVG(age) AS average_age FROM Customers WHERE membership_credit > (SELECT AVG(membership_credit) FROM Customers)
SELECT AVG(age) AS average_age FROM Customers WHERE membership_credit > (SELECT AVG(membership_credit) FROM Customers)
SELECT * FROM Discount
SELECT * FROM Discount
SELECT v.name, SUM(r.total_hours) AS total_hours FROM Vehicles v JOIN Renting_history r ON v.id = r.vehicles_id GROUP BY v.id, v.name
SELECT v.name, SUM(r.total_hours) AS total_hours FROM Vehicles v JOIN Renting_history r ON v.id = r.vehicles_id GROUP BY v.id, v.name
SELECT name FROM Vehicles WHERE id NOT IN (SELECT vehicles_id FROM Renting_history)
SELECT name FROM Vehicles WHERE id NOT IN (SELECT vehicles_id FROM Renting_history)
SELECT c.name FROM Customers c JOIN Renting_history r ON c.id = r.customer_id GROUP BY c.id, c.name HAVING COUNT(r.id) >= 2
SELECT c.name FROM Customers c JOIN Renting_history r ON c.id = r.customer_id GROUP BY c.id, c.name HAVING COUNT(r.id) >= 2
SELECT v.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name, v.Model_year ORDER BY COUNT(rh.id) DESC LIMIT 1
SELECT v.name, v.Model_year FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name, v.Model_year ORDER BY COUNT(rh.id) DESC LIMIT 1
SELECT v.name, SUM(r.total_hours) AS total_hours FROM Vehicles v JOIN Renting_history r ON v.id = r.vehicles_id GROUP BY v.name ORDER BY total_hours DESC
SELECT v.name FROM Vehicles v JOIN Renting_history r ON v.id = r.vehicles_id GROUP BY v.id, v.name ORDER BY SUM(r.total_hours) DESC
SELECT d.name AS discount_name FROM Discount d JOIN Renting_history r ON r.discount_id = d.id GROUP BY d.id, d.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.name AS discount_name FROM Discount d JOIN Renting_history r ON r.discount_id = d.id GROUP BY d.id, d.name ORDER BY COUNT(r.id) DESC LIMIT 1
SELECT v.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history r ON v.id = r.vehicles_id GROUP BY v.id, v.name, v.Type_of_powertrain HAVING SUM(r.total_hours) > 30
SELECT v.name, v.Type_of_powertrain FROM Vehicles v JOIN Renting_history rh ON v.id = rh.vehicles_id GROUP BY v.id, v.name, v.Type_of_powertrain HAVING SUM(rh.total_hours) > 30
SELECT Type_of_powertrain, AVG(City_fuel_economy_rate) AS avg_city_rate, AVG(Highway_fuel_economy_rate) AS avg_highway_rate FROM Vehicles GROUP BY Type_of_powertrain
SELECT Type_of_powertrain, AVG(City_fuel_economy_rate) AS avg_city_fuel, AVG(Highway_fuel_economy_rate) AS avg_highway_fuel FROM Vehicles GROUP BY Type_of_powertrain
SELECT AVG(amount_of_loan) AS average_loan_amount FROM Student_Loans
SELECT AVG(amount_of_loan) AS average_loan_amount FROM student_loans
SELECT s.student_id, s.bio_data FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data HAVING COUNT(c.class_id) >= 2 UNION SELECT s.student_id, s.bio_data FROM Students s LEFT JOIN Detention d ON s.student_id = d.student_id GROUP BY s.student_id, s.bio_data HAVING COUNT(d.detention_id) < 2
SELECT s.student_id, s.bio_data FROM Students s WHERE ( SELECT COUNT(*) FROM Classes c WHERE c.student_id = s.student_id ) >= 2 OR ( SELECT COUNT(*) FROM Detention d WHERE d.student_id = s.student_id ) < 2
SELECT teacher_details FROM Teachers WHERE teacher_id IN ( SELECT teacher_id FROM Classes WHERE class_details LIKE '%data%' ) AND teacher_id NOT IN ( SELECT teacher_id FROM Classes WHERE class_details LIKE 'net%' )
SELECT teacher_details FROM Teachers WHERE teacher_id IN ( SELECT teacher_id FROM Classes WHERE class_details LIKE '%data%' ) AND teacher_id NOT IN ( SELECT teacher_id FROM Classes WHERE class_details LIKE 'net%' )
SELECT bio_data FROM Students WHERE student_id NOT IN (SELECT student_id FROM Detention) AND student_id NOT IN (SELECT student_id FROM Student_Loans)
SELECT bio_data FROM Students WHERE student_id NOT IN (SELECT student_id FROM Detention) AND student_id NOT IN (SELECT student_id FROM Student_Loans)
SELECT s.student_id, s.bio_data, sl.amount_of_loan, sl.date_of_loan FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE s.student_id IN ( SELECT student_id FROM Achievements GROUP BY student_id HAVING COUNT(*) >= 2 )
SELECT s.student_id, s.bio_data, l.date_of_loan, l.amount_of_loan FROM Students s JOIN Student_Loans l ON s.student_id = l.student_id WHERE s.student_id IN ( SELECT student_id FROM Achievements GROUP BY student_id HAVING COUNT(*) >= 2 )
SELECT T1.teacher_details, T1.teacher_id FROM Teachers T1 JOIN Classes T2 ON T1.teacher_id = T2.teacher_id GROUP BY T1.teacher_id, T1.teacher_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.teacher_details, T1.teacher_id FROM Teachers AS T1 JOIN Classes AS T2 ON T1.teacher_id = T2.teacher_id GROUP BY T1.teacher_id, T1.teacher_details ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT detention_summary AS distinct_detention_descriptions FROM Detention
SELECT DISTINCT detention_summary AS detention_description FROM Detention
SELECT s.student_details, a.address_type_description FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Ref_Address_Types a ON sa.address_type_code = a.address_type_code
SELECT s.student_details, a.address_type_description FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Ref_Address_Types a ON sa.address_type_code = a.address_type_code
SELECT a.address_details, s.bio_data FROM Addresses a JOIN Students_Addresses sa ON a.address_id = sa.address_id JOIN Students s ON sa.student_id = s.student_id
SELECT s.bio_data, a.address_details FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Addresses a ON sa.address_id = a.address_id
SELECT s.bio_data, t.date_of_transcript FROM Students s JOIN Transcripts t ON s.student_id = t.student_id
SELECT s.bio_data, t.date_of_transcript FROM Students s JOIN Transcripts t ON s.student_id = t.student_id
SELECT behaviour_monitoring_details AS result_details, COUNT(*) AS student_count FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY student_count DESC LIMIT 1
SELECT behaviour_monitoring_details, COUNT(*) AS count FROM Behaviour_Monitoring GROUP BY behaviour_monitoring_details ORDER BY count DESC LIMIT 1
SELECT s.bio_data, s.student_details FROM Students s JOIN ( SELECT student_id, behaviour_monitoring_details FROM Behaviour_Monitoring GROUP BY student_id, behaviour_monitoring_details HAVING COUNT(*) = 3 ) b ON s.student_id = b.student_id JOIN ( SELECT student_id, achievement_details FROM Achievements GROUP BY student_id, achievement_details HAVING COUNT(*) = ( SELECT COUNT(*) FROM Achievements GROUP BY student_id ORDER BY COUNT(*) DESC LIMIT 1 ) ) a ON s.student_id = a.student_id
SELECT s.bio_data, s.student_details FROM Students s WHERE s.student_id IN ( SELECT student_id FROM Behaviour_Monitoring GROUP BY student_id HAVING COUNT(*) = 3 ) AND s.student_id IN ( SELECT student_id FROM Achievements GROUP BY student_id HAVING COUNT(*) = ( SELECT MAX(n) FROM ( SELECT COUNT(*) AS n FROM Achievements GROUP BY student_id ) ) )
SELECT s.bio_data FROM Students s JOIN Behaviour_Monitoring bm ON s.student_id = bm.student_id GROUP BY s.student_id, s.bio_data HAVING bm.behaviour_monitoring_details = (SELECT behaviour_monitoring_details FROM Behaviour_Monitoring WHERE student_id = s.student_id GROUP BY behaviour_monitoring_details ORDER BY COUNT(*) DESC LIMIT 1)
SELECT s.bio_data FROM Students s JOIN Behaviour_Monitoring bm ON s.student_id = bm.student_id GROUP BY s.student_id, s.bio_data ORDER BY COUNT(bm.behaviour_monitoring_details) DESC LIMIT 1
SELECT s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id
SELECT s.bio_data, se.event_date FROM Students s JOIN Student_Events se ON s.student_id = se.student_id
SELECT e.event_type_code, r.event_type_description, COUNT(e.student_id) AS student_count FROM Student_Events e JOIN Ref_Event_Types r ON r.event_type_code = e.event_type_code GROUP BY e.event_type_code, r.event_type_description ORDER BY student_count DESC LIMIT 1
SELECT e.event_type_code, r.event_type_description, COUNT(e.student_id) AS student_count FROM Student_Events e JOIN Ref_Event_Types r ON r.event_type_code = e.event_type_code GROUP BY e.event_type_code, r.event_type_description ORDER BY student_count DESC LIMIT 1
SELECT a.achievement_details, r.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type r ON r.achievement_type_code = a.achievement_type_code
SELECT a.achievement_details, r.achievement_type_description FROM Achievements a JOIN Ref_Achievement_Type r ON r.achievement_type_code = a.achievement_type_code
SELECT COUNT(DISTINCT t.teacher_id) AS teacher_count FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id WHERE c.student_id NOT IN (SELECT student_id FROM Achievements)
SELECT COUNT(DISTINCT t.teacher_id) AS teacher_count FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id WHERE c.student_id NOT IN (SELECT student_id FROM Achievements)
SELECT date_of_transcript, transcript_details FROM transcripts
SELECT date_of_transcript AS date, transcript_details AS detail FROM transcripts
SELECT achievement_type_code, achievement_details, date_achievement FROM Achievements
SELECT achievement_type_code, achievement_details, date_achievement FROM Achievements
SELECT datetime_detention_start, datetime_detention_end FROM Detention
SELECT datetime_detention_start, datetime_detention_end FROM Detention
SELECT bio_data FROM Students WHERE student_details LIKE '%Suite%'
SELECT bio_data FROM Students WHERE student_details LIKE '%Suite%'
SELECT t.teacher_details, s.student_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id GROUP BY t.teacher_details, s.student_details
SELECT t.teacher_details, s.student_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Students s ON c.student_id = s.student_id GROUP BY t.teacher_details, s.student_details HAVING COUNT(*) > 1
SELECT teacher_id, COUNT(class_id) AS course_count FROM Classes GROUP BY teacher_id ORDER BY course_count DESC LIMIT 1
SELECT teacher_id, COUNT(*) AS course_count FROM Classes GROUP BY teacher_id ORDER BY course_count DESC LIMIT 1
SELECT student_id, COUNT(*) AS course_count FROM Classes GROUP BY student_id ORDER BY course_count DESC LIMIT 1
SELECT student_id, COUNT(*) AS course_count FROM Classes GROUP BY student_id ORDER BY course_count DESC LIMIT 1
SELECT student_id, student_details FROM Students WHERE student_id IN ( SELECT student_id FROM Classes GROUP BY student_id HAVING COUNT(*) = 2 )
SELECT student_id, student_details FROM Students WHERE student_id IN ( SELECT student_id FROM Classes GROUP BY student_id HAVING COUNT(*) = 2 )
SELECT d.detention_type_code, r.detention_type_description FROM Detention d JOIN Ref_Detention_Type r ON r.detention_type_code = d.detention_type_code GROUP BY d.detention_type_code, r.detention_type_description ORDER BY COUNT(*) ASC LIMIT 1
SELECT d.detention_type_code, r.detention_type_description FROM Detention d JOIN Ref_Detention_Type r ON r.detention_type_code = d.detention_type_code GROUP BY d.detention_type_code, r.detention_type_description ORDER BY COUNT(*) ASC LIMIT 1
SELECT s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > (SELECT AVG(amount_of_loan) FROM Student_Loans)
SELECT s.bio_data, s.student_details FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id WHERE sl.amount_of_loan > (SELECT AVG(amount_of_loan) FROM Student_Loans)
SELECT MIN(date_of_loan) AS earliest_loan_date FROM Student_Loans
SELECT MIN(date_of_loan) AS earliest_loan_date FROM Student_Loans
SELECT s.student_id, s.bio_data FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id ORDER BY sl.amount_of_loan ASC LIMIT 1
SELECT s.bio_data FROM Students s JOIN Student_Loans sl ON s.student_id = sl.student_id ORDER BY sl.amount_of_loan ASC LIMIT 1
SELECT t.date_of_transcript FROM Transcripts t JOIN Student_Loans sl ON sl.student_id = t.student_id WHERE sl.amount_of_loan = (SELECT MAX(amount_of_loan) FROM Student_Loans)
SELECT t.date_of_transcript AS transcript_date FROM Transcripts t JOIN Student_Loans sl ON sl.student_id = t.student_id ORDER BY sl.amount_of_loan DESC LIMIT 1
SELECT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Transcripts tr ON c.student_id = tr.student_id WHERE tr.date_of_transcript = (SELECT MIN(date_of_transcript) FROM Transcripts)
SELECT t.teacher_details FROM Teachers t JOIN Classes c ON t.teacher_id = c.teacher_id JOIN Transcripts tr ON c.student_id = tr.student_id WHERE tr.date_of_transcript = (SELECT MIN(date_of_transcript) FROM Transcripts)
SELECT student_id, SUM(amount_of_loan) AS total_loan FROM Student_Loans GROUP BY student_id
SELECT student_id, SUM(amount_of_loan) AS total_loan_amount FROM Student_Loans GROUP BY student_id
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS course_count FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data
SELECT s.student_id, s.bio_data, COUNT(c.class_id) AS course_count FROM Students s JOIN Classes c ON s.student_id = c.student_id GROUP BY s.student_id, s.bio_data
SELECT COUNT(DISTINCT student_id) AS student_count FROM Detention
SELECT COUNT(DISTINCT student_id) AS student_count FROM Detention
SELECT 'no query'
SELECT 'no query'
SELECT s.bio_data FROM Students s WHERE s.student_id IN (SELECT student_id FROM Student_Events) AND s.student_id NOT IN (SELECT student_id FROM Student_Loans)
SELECT s.bio_data FROM Students s WHERE s.student_id IN (SELECT student_id FROM Student_Events) AND s.student_id NOT IN (SELECT student_id FROM Student_Loans)
SELECT s.student_id, MIN(sa.date_from) AS start_time, MAX(sa.date_to) AS end_time FROM Students s JOIN Students_Addresses sa ON s.student_id = sa.student_id JOIN Transcripts t ON s.student_id = t.student_id GROUP BY s.student_id HAVING COUNT(t.transcript_id) = 2
SELECT 'no query'
SELECT MIN(datetime_detention_start) AS earliest_detention_start FROM Detention
SELECT datetime_detention_start AS detention_start_date FROM Detention
SELECT Name FROM Author
SELECT Name FROM Author
SELECT Name, Address FROM Client
SELECT Name, Address FROM Client
SELECT Title, ISBN, SalePrice FROM Book
SELECT Title, ISBN, SalePrice FROM Book
SELECT COUNT(*) AS book_count FROM Book
SELECT COUNT(*) AS book_count FROM Book
SELECT COUNT(*) AS author_count FROM Author
SELECT COUNT(*) AS author_count FROM Author
SELECT COUNT(*) AS client_count FROM Client
SELECT COUNT(*) AS client_count FROM Client
SELECT Name, Address FROM Client ORDER BY Name
SELECT Name, Address FROM Client ORDER BY Name
SELECT b.Title, a.Name FROM Book b JOIN Author a ON b.Author = a.idAuthor
SELECT b.Title, a.Name AS Author FROM Book b JOIN Author a ON b.Author = a.idAuthor
SELECT o.IdOrder, c.Name FROM Orders o JOIN Client c ON o.IdClient = c.IdClient
SELECT o.IdOrder, c.Name AS client_name FROM Orders o JOIN Client c ON o.IdClient = c.IdClient
SELECT a.Name, COUNT(b.ISBN) AS book_count FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN GROUP BY a.idAuthor, a.Name
SELECT a.Name, COUNT(b.ISBN) AS book_count FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN GROUP BY a.idAuthor, a.Name
SELECT ISBN, COUNT(*) AS order_count FROM Books_Order GROUP BY ISBN
SELECT b.ISBN, b.Title, COUNT(bo.IdOrder) AS order_count FROM Book b LEFT JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN, b.Title
SELECT ISBN, SUM(amount) AS total_amount_ordered FROM Books_Order GROUP BY ISBN
SELECT ISBN, SUM(amount) AS total_ordered FROM Books_Order GROUP BY ISBN
SELECT b.Title FROM Book b JOIN Books_Order bo ON bo.ISBN = b.ISBN GROUP BY b.ISBN, b.Title ORDER BY COUNT(*) DESC LIMIT 1
SELECT b.Title FROM Book b JOIN Books_Order bo ON bo.ISBN = b.ISBN GROUP BY b.ISBN, b.Title ORDER BY COUNT(*) DESC LIMIT 1
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN, b.Title, b.PurchasePrice ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT b.Title, b.PurchasePrice FROM Book b JOIN Books_Order bo ON b.ISBN = bo.ISBN GROUP BY b.ISBN, b.Title, b.PurchasePrice ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT Title FROM Book WHERE ISBN IN (SELECT ISBN FROM Books_Order)
SELECT DISTINCT b.Title FROM Book b JOIN Books_Order bo ON bo.ISBN = b.ISBN WHERE bo.IdOrder IS NOT NULL
SELECT Name FROM Client WHERE IdClient IN (SELECT IdClient FROM Orders)
SELECT DISTINCT c.Name AS client_name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient
SELECT c.Name, COUNT(o.IdOrder) AS order_count FROM Client c LEFT JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name
SELECT c.Name, COUNT(o.IdOrder) AS order_count FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name
SELECT c.Name AS client_name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name ORDER BY COUNT(o.IdOrder) DESC LIMIT 1
SELECT c.Name AS client_name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient GROUP BY c.IdClient, c.Name ORDER BY COUNT(o.IdOrder) DESC LIMIT 1
SELECT c.Name, SUM(b.amount) AS total_amount FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order b ON o.IdOrder = b.IdOrder GROUP BY c.Name
SELECT c.Name, SUM(b.amount) AS total_books_ordered FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order b ON o.IdOrder = b.IdOrder GROUP BY c.Name
SELECT c.Name AS client_name, SUM(b.amount) AS total_books_ordered FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order b ON o.IdOrder = b.IdOrder GROUP BY c.Name ORDER BY total_books_ordered DESC LIMIT 1
SELECT c.Name AS client_name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder GROUP BY c.Name ORDER BY SUM(bo.amount) DESC LIMIT 1
SELECT Title FROM Book WHERE ISBN NOT IN (SELECT ISBN FROM Books_Order)
SELECT Title FROM Book WHERE ISBN NOT IN (SELECT ISBN FROM Books_Order)
SELECT Name FROM Client WHERE IdClient NOT IN (SELECT IdClient FROM Orders)
SELECT Name FROM Client WHERE IdClient NOT IN (SELECT IdClient FROM Orders)
SELECT MAX(SalePrice) AS max_sale_price, MIN(SalePrice) AS min_sale_price FROM Book
SELECT MAX(SalePrice) AS max_sale_price, MIN(SalePrice) AS min_sale_price FROM Book
SELECT AVG(PurchasePrice) AS avg_purchase_price, AVG(SalePrice) AS avg_sale_price FROM Book
SELECT AVG(PurchasePrice) AS avg_purchase_price, AVG(SalePrice) AS avg_sale_price FROM Book
SELECT MAX(SalePrice - PurchasePrice) AS max_difference FROM Book
SELECT MAX(SalePrice) - MIN(PurchasePrice) AS max_diff FROM Book
SELECT Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book WHERE SalePrice > (SELECT AVG(SalePrice) FROM Book)
SELECT Title FROM Book ORDER BY SalePrice ASC LIMIT 1
SELECT Title FROM Book WHERE SalePrice = (SELECT MIN(SalePrice) FROM Book)
SELECT Title FROM Book ORDER BY PurchasePrice DESC LIMIT 1
SELECT Title FROM Book ORDER BY PurchasePrice DESC LIMIT 1
SELECT AVG(SalePrice) AS avg_sale_price FROM Book JOIN Author_Book ON Book.ISBN = Author_Book.ISBN JOIN Author ON Author_Book.Author = Author.idAuthor WHERE Author.Name = 'George Orwell'
SELECT AVG(SalePrice) AS avg_sale_price FROM Book JOIN Author_Book ON Book.ISBN = Author_Book.ISBN JOIN Author ON Author_Book.Author = Author.idAuthor WHERE Author.Name = 'George Orwell'
SELECT b.SalePrice FROM Book b JOIN Author_Book ab ON ab.ISBN = b.ISBN JOIN Author a ON a.idAuthor = ab.Author WHERE a.Name = 'Plato'
SELECT b.SalePrice FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name = 'Plato'
SELECT Title FROM Book WHERE Author = 'George Orwell' ORDER BY SalePrice ASC LIMIT 1
SELECT Title FROM Book WHERE Author = 'George Orwell' ORDER BY SalePrice ASC LIMIT 1
SELECT Title FROM Book WHERE Author = 'Plato' AND PurchasePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT b.Title FROM Book b JOIN Author_Book ab ON ab.ISBN = b.ISBN JOIN Author a ON a.idAuthor = ab.Author WHERE a.Name = 'Plato' AND b.SalePrice < (SELECT AVG(SalePrice) FROM Book)
SELECT a.Name AS author_name FROM Author a JOIN Author_Book ab ON ab.Author = a.idAuthor JOIN Book b ON b.ISBN = ab.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT a.Name AS author_name FROM Author a JOIN Author_Book ab ON a.idAuthor = ab.Author JOIN Book b ON ab.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name LIKE '%Plato%'
SELECT b.Title FROM Book b JOIN Author_Book ab ON b.ISBN = ab.ISBN JOIN Author a ON ab.Author = a.idAuthor WHERE a.Name LIKE '%Plato%'
SELECT COUNT(*) AS order_count FROM Books_Order bo JOIN Book b ON b.ISBN = bo.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT COUNT(*) AS order_count FROM Books_Order bo JOIN Book b ON b.ISBN = bo.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT IdOrder FROM Books_Order WHERE ISBN IN ( SELECT ISBN FROM Book WHERE Title IN ('Pride and Prejudice', 'The Little Prince') ) GROUP BY IdOrder HAVING COUNT(DISTINCT ISBN) = 2
SELECT IdOrder FROM Books_Order WHERE ISBN IN ( SELECT ISBN FROM Book WHERE Title IN ('Pride and Prejudice', 'The Little Prince') ) GROUP BY IdOrder HAVING COUNT(DISTINCT ISBN) = 2
SELECT ISBN FROM Books_Order AS bo JOIN Orders AS o ON bo.IdOrder = o.IdOrder JOIN Client AS c ON o.IdClient = c.IdClient WHERE c.Name = 'Peter Doe' INTERSECT SELECT ISBN FROM Books_Order AS bo JOIN Orders AS o ON bo.IdOrder = o.IdOrder JOIN Client AS c ON o.IdClient = c.IdClient WHERE c.Name = 'James Smith'
SELECT ISBN FROM Books_Order WHERE IdOrder IN ( SELECT IdOrder FROM Orders WHERE IdClient = '0000005P' ) AND ISBN IN ( SELECT ISBN FROM Books_Order WHERE IdOrder IN ( SELECT IdOrder FROM Orders WHERE IdClient = '0000002P' ) )
SELECT b.Title FROM Book b JOIN Books_Order bo ON bo.ISBN = b.ISBN JOIN Client c ON c.IdClient = bo.IdOrder WHERE c.Name = 'Peter Doe' AND b.ISBN NOT IN ( SELECT b2.ISBN FROM Book b2 JOIN Books_Order bo2 ON bo2.ISBN = b2.ISBN JOIN Client c2 ON c2.IdClient = bo2.IdOrder WHERE c2.Name = 'James Smith' )
SELECT b.Title FROM Book b JOIN Books_Order bo ON bo.ISBN = b.ISBN JOIN Client c ON c.IdClient = bo.IdOrder WHERE c.Name = 'Peter Doe' AND b.ISBN NOT IN ( SELECT b2.ISBN FROM Book b2 JOIN Books_Order bo2 ON bo2.ISBN = b2.ISBN JOIN Client c2 ON c2.IdClient = bo2.IdOrder WHERE c2.Name = 'James Smith' )
SELECT DISTINCT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT c.Name FROM Client c JOIN Orders o ON c.IdClient = o.IdClient JOIN Books_Order bo ON o.IdOrder = bo.IdOrder JOIN Book b ON bo.ISBN = b.ISBN WHERE b.Title = 'Pride and Prejudice'
SELECT COUNT(*) AS book_count FROM book
SELECT Title FROM book ORDER BY Title ASC
SELECT Title FROM book ORDER BY Pages DESC
SELECT Type, Release FROM book
SELECT Title, MAX(Chapters) AS max_chapters, MIN(Chapters) AS min_chapters FROM book GROUP BY Title
SELECT Title FROM book WHERE Type != 'Poet'
SELECT AVG(Rating) AS average_rating FROM review
SELECT Title, Rating FROM book JOIN review ON book.Book_ID = review.Book_ID
SELECT r.Rating FROM review r JOIN book b ON r.Book_ID = b.Book_ID ORDER BY b.Chapters DESC LIMIT 1
SELECT r.Rank FROM review r JOIN book b ON r.Book_ID = b.Book_ID ORDER BY b.Pages ASC LIMIT 1
SELECT Title FROM book WHERE Book_ID = (SELECT Book_ID FROM review ORDER BY Rank DESC LIMIT 1)
SELECT AVG(Readers_in_Million) AS average_readers FROM review JOIN book ON review.Book_ID = book.Book_ID WHERE book.Type = 'Novel'
SELECT Type, COUNT(*) AS book_count FROM book GROUP BY Type
SELECT Type AS most_common_type FROM book GROUP BY Type ORDER BY COUNT(*) DESC LIMIT 1
SELECT Type FROM book GROUP BY Type HAVING COUNT(*) >= 3
SELECT b.Title FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Rating ASC
SELECT b.Title, b.Audio FROM book b JOIN review r ON b.Book_ID = r.Book_ID ORDER BY r.Readers_in_Million DESC
SELECT COUNT(*) AS book_count FROM book WHERE Book_ID NOT IN (SELECT Book_ID FROM review)
SELECT TYPE FROM book WHERE Chapters > 75 INTERSECT SELECT TYPE FROM book WHERE Chapters < 50
SELECT COUNT(DISTINCT type) AS distinct_types FROM book
SELECT Type, Title FROM book WHERE Book_ID NOT IN (SELECT Book_ID FROM review)
SELECT COUNT(*) AS customer_count FROM customer
SELECT COUNT(*) AS customer_count FROM customer
SELECT Name FROM customer ORDER BY Level_of_Membership ASC
SELECT Name FROM customer ORDER BY Level_of_Membership ASC
SELECT Nationality, Card_Credit FROM customer
SELECT Nationality, Card_Credit FROM customer
SELECT Name FROM customer WHERE Nationality IN ('England', 'Australia')
SELECT Name FROM customer WHERE Nationality IN ('England', 'Australia')
SELECT AVG(Card_Credit) AS average_card_credit FROM customer WHERE Level_of_Membership > 1
SELECT AVG(Card_Credit) AS average_card_credit FROM customer WHERE Level_of_Membership > 1
SELECT Card_Credit FROM customer WHERE Level_of_Membership = (SELECT MAX(Level_of_Membership) FROM customer)
SELECT card_credit FROM customer WHERE level_of_membership = (SELECT MAX(level_of_membership) FROM customer)
SELECT Nationality, COUNT(*) AS customer_count FROM customer GROUP BY Nationality
SELECT Nationality, COUNT(*) AS customer_count FROM customer GROUP BY Nationality
SELECT Nationality AS most_common_nationality FROM customer GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT Nationality AS most_common_nationality FROM customer GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT Nationality FROM customer WHERE Card_Credit < 50 INTERSECT SELECT Nationality FROM customer WHERE Card_Credit > 75
SELECT Nationality FROM customer WHERE Card_Credit > 50 INTERSECT SELECT Nationality FROM customer WHERE Card_Credit < 75
SELECT c.Name AS customer_name, co.Dish_Name AS dish_name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID
SELECT c.Name AS customer_name, co.Dish_Name AS dish_name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID
SELECT c.Name, co.Dish_Name, co.Quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name AS customer_name, co.Dish_Name AS dish_name, co.Quantity AS quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID ORDER BY co.Quantity DESC
SELECT c.Name, SUM(co.Quantity) AS total_quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name
SELECT c.Name, SUM(co.Quantity) AS total_quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name
SELECT c.Customer_ID, c.Name, SUM(co.Quantity) AS total_quantity FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name HAVING total_quantity > 1
SELECT c.Name FROM customer c JOIN customer_order co ON c.Customer_ID = co.Customer_ID GROUP BY c.Customer_ID, c.Name HAVING SUM(co.Quantity) > 1
SELECT DISTINCT Manager FROM branch
SELECT DISTINCT Manager FROM branch
SELECT Name FROM customer WHERE Customer_ID NOT IN (SELECT Customer_ID FROM customer_order)
SELECT Name FROM customer WHERE Customer_ID NOT IN (SELECT Customer_ID FROM customer_order)
SELECT COUNT(*) AS member_count FROM member
SELECT Name FROM member ORDER BY Age ASC
SELECT Name, Nationality FROM member
SELECT Name FROM member WHERE Nationality != 'England'
SELECT Name FROM member WHERE Age IN (19, 20)
SELECT Name FROM member ORDER BY Age DESC LIMIT 1
SELECT Nationality, COUNT(*) AS Member_Count FROM member GROUP BY Nationality
SELECT Nationality AS most_common_nationality FROM member GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT Nationality AS nation FROM member GROUP BY Nationality HAVING COUNT(*) >= 2
SELECT m.Name AS club_leader, c.Club_Name AS club_name FROM club_leader ml JOIN club c ON ml.Club_ID = c.Club_ID JOIN member m ON ml.Member_ID = m.Member_ID
SELECT c.Team_Leader FROM club c JOIN club_leader cl ON c.Club_ID = cl.Club_ID WHERE c.Overall_Ranking > 100
SELECT m.Name AS Club_Leader FROM member m JOIN club_leader cl ON cl.Member_ID = m.Member_ID WHERE cl.Year_Join < '2018'
SELECT c.Team_Leader FROM club c JOIN club_leader cl ON c.Club_ID = cl.Club_ID WHERE c.Club_Name = 'Houston'
SELECT Name FROM member WHERE Member_ID NOT IN (SELECT Member_ID FROM club_leader)
SELECT Nationality FROM member WHERE Age > 22 INTERSECT SELECT Nationality FROM member WHERE Age < 19
SELECT AVG(age) AS average_age FROM member WHERE member_id IN (SELECT member_id FROM club_leader)
SELECT Club_Name FROM club WHERE Club_Name LIKE '%state%'
SELECT Collection_Subset_Name FROM Collection_Subsets
SELECT Collection_Subset_Name FROM Collection_Subsets
SELECT Collecrtion_Subset_Details FROM Collection_Subsets WHERE Collection_Subset_Name = 'Top collection'
SELECT Collecrtion_Subset_Details FROM Collection_Subsets WHERE Collection_Subset_Name = 'Top collection'
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name FROM Document_Subsets ds
SELECT Document_Subset_Name FROM Document_Subsets
SELECT Document_Subset_Details FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000'
SELECT Document_Subset_Details FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000'
SELECT Document_Object_ID FROM Document_Objects
SELECT Document_Object_ID FROM Document_Objects
SELECT Parent_Document_Object_ID AS parent_document_id FROM Document_Objects WHERE Owner = 'Marlin'
SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Marlin'
SELECT Owner FROM Document_Objects WHERE Description = 'Braeden Collection'
SELECT Owner FROM Document_Objects WHERE Description = 'Braeden Collection'
SELECT d.Owner FROM Document_Objects d JOIN Document_Objects p ON p.Document_Object_ID = d.Parent_Document_Object_ID WHERE d.Owner = 'Marlin'
SELECT DISTINCT d.Owner FROM Document_Objects d JOIN Documents_in_Collections dic ON d.Document_Object_ID = dic.Document_Object_ID JOIN Document_Objects parent_d ON d.Parent_Document_Object_ID = parent_d.Document_Object_ID WHERE d.Owner = 'Marlin'
SELECT DISTINCT Description FROM Document_Objects WHERE Document_Object_ID = Parent_Document_Object_ID
SELECT DISTINCT Description FROM Document_Objects WHERE Document_Object_ID = Parent_Document_Object_ID
SELECT COUNT(*) AS document_count FROM Document_Objects WHERE Owner = 'Marlin'
SELECT COUNT(*) AS document_count FROM Document_Objects WHERE Owner = 'Marlin'
SELECT Document_Object_ID FROM Document_Objects WHERE Document_Object_ID NOT IN (SELECT Parent_Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NOT NULL)
SELECT Document_Object_ID FROM Document_Objects WHERE Parent_Document_Object_ID IS NULL
SELECT Parent_Document_Object_ID AS parent_id, COUNT(Document_Object_ID) AS child_count FROM Document_Objects GROUP BY Parent_Document_Object_ID
SELECT Parent_Document_Object_ID AS parent_id, COUNT(Document_Object_ID) AS child_count FROM Document_Objects GROUP BY Parent_Document_Object_ID
SELECT Collection_Name FROM Collections
SELECT Collection_Name FROM Collections
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Description FROM Collections WHERE Collection_Name = 'Best'
SELECT Collection_Description FROM Collections WHERE Collection_ID = (SELECT Parent_Collection_ID FROM Collections WHERE Collection_Name = 'Nice')
SELECT Collection_Name FROM Collections WHERE Collection_ID = (SELECT Parent_Collection_ID FROM Collections WHERE Collection_Name = 'Nice')
SELECT Collection_Name FROM Collections WHERE Collection_ID NOT IN (SELECT Parent_Collection_ID FROM Collections WHERE Parent_Collection_ID IS NOT NULL)
SELECT Collection_Name FROM Collections WHERE Collection_ID NOT IN (SELECT Parent_Collection_ID FROM Collections WHERE Parent_Collection_ID IS NOT NULL)
SELECT Document_Object_ID FROM Document_Subset_Members GROUP BY Document_Object_ID HAVING COUNT(*) > 1
SELECT Document_Object_ID FROM Document_Subset_Members GROUP BY Document_Object_ID HAVING COUNT(*) > 1
SELECT COUNT(*) AS child_collection_count FROM Collections c JOIN Documents_in_Collections dic ON dic.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(*) AS child_collection_count FROM Collections c JOIN Documents_in_Collections dic ON dic.Collection_ID = c.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT Document_Object_ID FROM Document_Subset_Members WHERE Related_Document_Object_ID IN (SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Ransom')
SELECT Document_Object_ID FROM Document_Subset_Members WHERE Related_Document_Object_ID IN (SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Ransom')
SELECT ds.Document_Subset_ID AS collection_subset_id, ds.Document_Subset_Name AS collection_subset_name, COUNT(DISTINCT dc.Collection_ID) AS collection_count FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Documents_in_Collections dc ON dsm.Document_Object_ID = dc.Document_Object_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name
SELECT cs.Document_Subset_ID AS collection_subset_id, cs.Document_Subset_Name AS collection_subset_name, COUNT(DISTINCT dc.Collection_ID) AS collection_count FROM Document_Subsets cs JOIN Documents_in_Collections dc ON dc.Document_Object_ID = cs.Document_Subset_ID GROUP BY cs.Document_Subset_ID, cs.Document_Subset_Name
SELECT Document_Object_ID, COUNT(Related_Document_Object_ID) AS child_count FROM Document_Subset_Members GROUP BY Document_Object_ID ORDER BY child_count DESC LIMIT 1
SELECT Document_Object_ID, COUNT(Parent_Document_Object_ID) AS child_count FROM Document_Objects GROUP BY Document_Object_ID
SELECT Document_Object_ID, COUNT(Related_Document_Object_ID) AS related_count FROM Document_Subset_Members GROUP BY Document_Object_ID ORDER BY related_count ASC LIMIT 1
SELECT Document_Object_ID FROM Document_Subset_Members GROUP BY Document_Object_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT d.Document_Object_ID AS document_id, COUNT(ds.Document_Object_ID) AS related_document_count FROM Document_Objects d JOIN Document_Subset_Members ds ON d.Document_Object_ID = ds.Document_Object_ID GROUP BY d.Document_Object_ID HAVING related_document_count BETWEEN 2 AND 4
SELECT COUNT(*) AS document_count FROM ( SELECT Document_Object_ID FROM Document_Subset_Members GROUP BY Document_Object_ID HAVING COUNT(Related_Document_Object_ID) BETWEEN 2 AND 4 )
SELECT DISTINCT Owner FROM Document_Objects WHERE Document_Object_ID IN ( SELECT Related_Document_Object_ID FROM Document_Subset_Members WHERE Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Braeden' ) )
SELECT DISTINCT Owner FROM Document_Objects WHERE Document_Object_ID IN ( SELECT Related_Document_Object_ID FROM Document_Subset_Members WHERE Document_Object_ID IN ( SELECT Document_Object_ID FROM Document_Objects WHERE Owner = 'Braeden' ) )
SELECT ds.Document_Subset_Name FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Braeden'
SELECT DISTINCT ds.Document_Subset_Name FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Braeden'
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dsd.Document_Object_ID) AS document_count FROM Document_Subsets ds JOIN Document_Subset_Members dsd ON dsd.Document_Subset_ID = ds.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dsdm.Document_Object_ID) AS document_count FROM Document_Subsets ds JOIN Document_Subset_Members dsdm ON dsdm.Document_Subset_ID = ds.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dsd.Document_Object_ID) AS document_count FROM Document_Subsets ds JOIN Document_Subset_Members dsd ON dsd.Document_Subset_ID = ds.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY document_count DESC LIMIT 1
SELECT ds.Document_Subset_ID, ds.Document_Subset_Name, COUNT(DISTINCT dm.Document_Object_ID) AS document_count FROM Document_Subsets ds JOIN Document_Subset_Members dm ON ds.Document_Subset_ID = dm.Document_Subset_ID GROUP BY ds.Document_Subset_ID, ds.Document_Subset_Name ORDER BY document_count DESC LIMIT 1
SELECT Document_Object_ID FROM Document_Subset_Members WHERE Document_Subset_ID = (SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000')
SELECT Document_Object_ID FROM Document_Subset_Members WHERE Document_Subset_ID = (SELECT Document_Subset_ID FROM Document_Subsets WHERE Document_Subset_Name = 'Best for 2000')
SELECT ds.Document_Subset_Name, dm.Document_Object_ID FROM Document_Subsets ds JOIN Document_Subset_Members dm ON ds.Document_Subset_ID = dm.Document_Subset_ID
SELECT ds.Document_Subset_Name, do.Document_Object_ID FROM Document_Subsets ds JOIN Document_Subset_Members dsm ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Document_Objects do ON dsm.Document_Object_ID = do.Document_Object_ID
SELECT c.Collection_Name FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Ransom'
SELECT c.Collection_Name FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID JOIN Document_Objects do ON dic.Document_Object_ID = do.Document_Object_ID WHERE do.Owner = 'Ransom'
SELECT COUNT(*) AS collection_count, Document_Object_ID AS document_id FROM Documents_in_Collections GROUP BY Document_Object_ID
SELECT Document_Object_ID, COUNT(Collection_ID) AS collection_count FROM Documents_in_Collections GROUP BY Document_Object_ID
SELECT COUNT(*) AS document_count FROM Collections c JOIN Documents_in_Collections dic ON c.Collection_ID = dic.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT COUNT(*) AS document_count FROM Documents_in_Collections dc JOIN Collections c ON c.Collection_ID = dc.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT Document_Object_ID FROM Documents_in_Collections WHERE Collection_ID = (SELECT Collection_ID FROM Collections WHERE Collection_Name = 'Best')
SELECT COUNT(*) AS document_object_count FROM Document_Objects d JOIN Documents_in_Collections dic ON dic.Document_Object_ID = d.Document_Object_ID JOIN Collections c ON c.Collection_ID = dic.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT c.Collection_Name, c.Collection_ID, COUNT(d.Document_Object_ID) AS document_count FROM Collections c JOIN Documents_in_Collections d ON c.Collection_ID = d.Collection_ID GROUP BY c.Collection_ID, c.Collection_Name ORDER BY document_count DESC LIMIT 1
SELECT c.Collection_Name, c.Collection_ID, COUNT(d.Document_Object_ID) AS document_count FROM Collections c JOIN Documents_in_Collections d ON c.Collection_ID = d.Collection_ID WHERE c.Collection_Name = 'Best' GROUP BY c.Collection_ID, c.Collection_Name ORDER BY document_count DESC LIMIT 1
SELECT dsm.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Documents_in_Collections dic ON dic.Document_Object_ID = dsm.Document_Object_ID JOIN Collections c ON c.Collection_ID = dic.Collection_ID WHERE ds.Document_Subset_Name = 'Best for 2000' AND c.Collection_Name = 'Best'
SELECT DISTINCT dsm.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Documents_in_Collections dic ON dic.Document_Object_ID = dsm.Document_Object_ID JOIN Collections c ON c.Collection_ID = dic.Collection_ID WHERE ds.Document_Subset_Name = 'Best for 2000' AND c.Collection_Name = 'Best'
SELECT d.Document_Object_ID FROM Documents_in_Collections d JOIN Collections c ON d.Collection_ID = c.Collection_ID JOIN Document_Subset_Members DSM ON d.Document_Object_ID = DSM.Document_Object_ID JOIN Document_Subsets DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID WHERE c.Collection_Name = 'Best' AND DS.Document_Subset_Name != 'Best for 2000'
SELECT d.Document_Object_ID FROM Documents_in_Collections d JOIN Collections c ON d.Collection_ID = c.Collection_ID JOIN Document_Subset_Members DSM ON d.Document_Object_ID = DSM.Document_Object_ID JOIN Document_Subsets DS ON DSM.Document_Subset_ID = DS.Document_Subset_ID WHERE c.Collection_Name = 'Best' AND DS.Document_Subset_Name != 'Best for 2000'
SELECT dsm.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Documents_in_Collections dic ON dic.Document_Object_ID = dsm.Document_Object_ID JOIN Collections c ON c.Collection_ID = dic.Collection_ID WHERE ds.Document_Subset_Name = 'Best for 2000' OR c.Collection_Name = 'Best'
SELECT DISTINCT dsm.Document_Object_ID FROM Document_Subset_Members dsm JOIN Document_Subsets ds ON ds.Document_Subset_ID = dsm.Document_Subset_ID JOIN Documents_in_Collections dic ON dic.Document_Object_ID = dsm.Document_Object_ID WHERE ds.Document_Subset_Name = 'Best for 2000' UNION SELECT DISTINCT dic.Document_Object_ID FROM Documents_in_Collections dic JOIN Collections c ON c.Collection_ID = dic.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members cs ON c.Collection_ID = cs.Collection_ID JOIN Collection_Subsets cs2 ON cs.Collection_Subset_ID = cs2.Collection_Subset_ID WHERE cs2.Collection_Subset_Name = 'Best'
SELECT c.Collection_Name FROM Collections c JOIN Collection_Subset_Members cs ON c.Collection_ID = cs.Collection_ID JOIN Collection_Subsets cs2 ON cs.Collection_Subset_ID = cs2.Collection_Subset_ID WHERE cs2.Collection_Subset_Name = 'Best'
SELECT COUNT(*) AS related_collection_count FROM Collections c JOIN Collection_Subset_Members cs ON c.Collection_ID = cs.Collection_ID JOIN Collection_Subsets cs2 ON cs.Collection_Subset_ID = cs2.Collection_Subset_ID WHERE cs2.Collection_Subset_Name = 'Best'
SELECT 'no query'
SELECT d.Document_Subset_Name FROM Document_Subsets d JOIN Documents_in_Collections dc ON dc.Document_Object_ID = d.Document_Subset_ID JOIN Collections c ON c.Collection_ID = dc.Collection_ID WHERE c.Collection_Name = 'Best'
SELECT 'no query'
SELECT COUNT(*) AS song_count FROM songs WHERE name LIKE '%Love%'
SELECT name FROM songs ORDER BY name ASC
SELECT name, language FROM songs
SELECT MAX(voice_sound_quality) AS max_voice_sound_quality, MIN(voice_sound_quality) AS min_voice_sound_quality FROM performance_score
SELECT ps.voice_sound_quality, ps.rhythm_tempo, ps.stage_presence FROM participants p JOIN performance_score ps ON p.id = ps.participant_id WHERE p.name = 'Freeway'
SELECT id, language, original_artist FROM songs WHERE name != 'Love'
SELECT name, original_artist FROM songs WHERE english_translation = 'All the streets of love'
SELECT DISTINCT ps.stage_presence FROM performance_score ps JOIN songs s ON s.id = ps.songs_id WHERE s.language = 'English'
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id, p.name HAVING COUNT(ps.songs_id) >= 2
SELECT p.id, p.name, p.popularity, COUNT(ps.songs_id) AS song_count FROM participants p LEFT JOIN performance_score ps ON p.id = ps.participant_id GROUP BY p.id, p.name, p.popularity ORDER BY song_count DESC
SELECT p.id, p.name FROM participants p JOIN performance_score ps ON p.id = ps.participant_id WHERE ps.voice_sound_quality = 5 OR ps.rhythm_tempo = 5
SELECT ps.voice_sound_quality FROM performance_score ps JOIN songs s ON s.id = ps.songs_id WHERE s.name = ' The Balkan Girls ' AND s.language = 'English'
SELECT s.id, s.name FROM songs s JOIN performance_score ps ON ps.songs_id = s.id GROUP BY s.id, s.name ORDER BY COUNT(ps.participant_id) DESC LIMIT 1
SELECT COUNT(*) AS performance_count FROM performance_score WHERE stage_presence < 7 OR stage_presence > 9
SELECT COUNT(*) AS unperformed_song_count FROM songs WHERE id NOT IN (SELECT songs_id FROM performance_score)
SELECT s.language, AVG(ps.rhythm_tempo) AS avg_rhythm_score FROM songs s JOIN performance_score ps ON ps.songs_id = s.id GROUP BY s.language
SELECT DISTINCT p.name FROM participants p JOIN performance_score ps ON ps.participant_id = p.id JOIN songs s ON s.id = ps.songs_id WHERE s.language = 'English'
SELECT p.name, p.popularity FROM participants p JOIN performance_score ps ON p.id = ps.participant_id JOIN songs s ON ps.songs_id = s.id WHERE s.language = 'Croatian' INTERSECT SELECT p.name, p.popularity FROM participants p JOIN performance_score ps ON p.id = ps.participant_id JOIN songs s ON ps.songs_id = s.id WHERE s.language = 'English'
SELECT name FROM songs WHERE name LIKE '%Is%'
SELECT s.original_artist, ps.voice_sound_quality FROM songs s JOIN performance_score ps ON ps.songs_id = s.id WHERE ps.rhythm_tempo > 5 ORDER BY ps.voice_sound_quality DESC
SELECT COUNT(*) AS city_count FROM City
SELECT COUNT(*) AS city_count FROM City
SELECT DISTINCT state FROM City
SELECT DISTINCT state FROM City
SELECT COUNT(DISTINCT country) AS country_count FROM City
SELECT COUNT(DISTINCT country) AS country_count FROM City
SELECT city_name, city_code, state, country FROM City
SELECT city_name, city_code, state, country FROM City
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT latitude, longitude FROM City WHERE city_name = 'Baltimore'
SELECT city_name FROM City WHERE state = 'PA'
SELECT city_name FROM City WHERE state = 'PA'
SELECT COUNT(*) AS city_count FROM City WHERE country = 'CANADA'
SELECT COUNT(*) AS city_count FROM City WHERE country = 'CANADA'
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT city_name FROM City WHERE country = 'USA' ORDER BY latitude
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state
SELECT state, COUNT(*) AS city_count FROM City GROUP BY state
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country
SELECT country, COUNT(*) AS city_count FROM City GROUP BY country
SELECT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT state FROM City GROUP BY state HAVING COUNT(*) >= 2
SELECT state FROM City GROUP BY state ORDER BY COUNT(*) DESC LIMIT 1
SELECT state FROM city GROUP BY state ORDER BY COUNT(*) DESC LIMIT 1
SELECT country FROM city GROUP BY country ORDER BY COUNT(*) ASC LIMIT 1
SELECT country FROM city GROUP BY country ORDER BY COUNT(*) ASC LIMIT 1
SELECT T1.Fname, T1.LName FROM Student AS T1 JOIN City AS T2 ON T1.city_code = T2.city_code WHERE T2.state = 'MD'
SELECT Fname, Lname FROM Student WHERE city_code IN (SELECT city_code FROM City WHERE state = 'MD')
SELECT COUNT(*) AS student_count FROM Student S JOIN City C ON S.city_code = C.city_code WHERE C.country = 'CHINA'
SELECT COUNT(*) AS student_count FROM Student S JOIN City C ON S.city_code = C.city_code WHERE C.country = 'CHINA'
SELECT Fname, Major FROM Student WHERE city_code = 'BAL'
SELECT T1.Fname, T1.Major FROM Student AS T1 JOIN City AS T2 ON T1.city_code = T2.city_code WHERE T2.city_name = 'Baltimore'
SELECT c.country, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country ORDER BY student_count DESC
SELECT c.country, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.country ORDER BY student_count DESC
SELECT c.city_name, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.city_name
SELECT c.city_name, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.city_name
SELECT c.state, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON s.city_code = c.city_code GROUP BY c.state ORDER BY student_count DESC LIMIT 1
SELECT T1.state AS state, COUNT(*) AS student_count FROM City AS T1 JOIN Student AS T2 ON T2.city_code = T1.city_code GROUP BY T1.state ORDER BY student_count DESC LIMIT 1
SELECT country AS least_students_country FROM City c JOIN Student s ON s.city_code = c.city_code GROUP BY country ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.country AS country, COUNT(s.StuID) AS student_count FROM Student s JOIN City c ON c.city_code = s.city_code GROUP BY c.country ORDER BY student_count ASC LIMIT 1
SELECT c.city_name FROM city c JOIN student s ON s.city_code = c.city_code GROUP BY c.city_code, c.city_name HAVING COUNT(*) >= 3
SELECT c.city_name FROM City c JOIN Student s ON s.city_code = c.city_code GROUP BY c.city_code, c.city_name HAVING COUNT(*) >= 3
SELECT T1.state FROM city AS T1 JOIN student AS T2 ON T2.city_code = T1.city_code GROUP BY T1.state HAVING COUNT(*) > 5
SELECT c.state FROM student s JOIN city c ON s.city_code = c.city_code GROUP BY c.state HAVING COUNT(*) > 5
SELECT StuID FROM Student WHERE city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code IN (SELECT city_code FROM City WHERE state = 'PA')
SELECT StuID FROM Student WHERE Sex = 'F' AND city_code IN (SELECT city_code FROM City WHERE state = 'PA')
SELECT StuID FROM Student WHERE Sex = 'M' AND city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT StuID FROM Student WHERE Sex = 'M' AND city_code NOT IN (SELECT city_code FROM City WHERE country = 'USA')
SELECT distance FROM Direct_distance WHERE (city1_code = 'BAL' AND city2_code = 'CHI') OR (city1_code = 'CHI' AND city2_code = 'BAL')
SELECT distance FROM Direct_distance WHERE (city1_code = 'BAL' AND city2_code = 'CHI') OR (city1_code = 'CHI' AND city2_code = 'BAL')
SELECT distance FROM Direct_distance WHERE (city1_code = 'BOS' AND city2_code = 'NWE') OR (city1_code = 'NWE' AND city2_code = 'BOS')
SELECT distance FROM Direct_distance WHERE (city1_code = 'BOS' AND city2_code = 'NWE') OR (city1_code = 'NWE' AND city2_code = 'BOS')
SELECT min(distance) AS min_distance, max(distance) AS max_distance, avg(distance) AS avg_distance FROM Direct_distance
SELECT min(distance) AS min_distance, max(distance) AS max_distance, avg(distance) AS avg_distance FROM Direct_distance
SELECT city1_code, city2_code FROM Direct_distance ORDER BY distance DESC LIMIT 1
SELECT city1_code, city2_code FROM Direct_distance WHERE distance = (SELECT MAX(distance) FROM Direct_distance)
SELECT city1_code, city2_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT city1_code, city2_code FROM Direct_distance WHERE distance > (SELECT AVG(distance) FROM Direct_distance)
SELECT city1_code, city2_code FROM Direct_distance WHERE distance < 1000 LIMIT 2
SELECT DISTINCT city1_code, city2_code FROM Direct_distance WHERE distance < 1000
SELECT SUM(distance) AS total_distance FROM Direct_distance WHERE city1_code = 'BAL' OR city2_code = 'BAL'
SELECT SUM(distance) AS total_distance FROM Direct_distance WHERE city1_code = 'BAL'
SELECT AVG(distance) AS avg_distance FROM Direct_distance WHERE city1_code = 'BOS' OR city2_code = 'BOS'
SELECT AVG(distance) AS avg_distance FROM Direct_distance WHERE city1_code = 'BOS' OR city2_code = 'BOS'
SELECT city_name FROM City WHERE city_code = ( SELECT city1_code FROM Direct_distance WHERE city2_code = 'CHI' ORDER BY distance LIMIT 1 )
SELECT city_name FROM City WHERE city_code = ( SELECT city2_code FROM Direct_distance WHERE city1_code = 'CHI' ORDER BY distance LIMIT 1 )
SELECT city_name FROM City WHERE city_code = (SELECT city2_code FROM Direct_distance WHERE city1_code = 'BOS' ORDER BY distance DESC LIMIT 1)
SELECT T2.city_name FROM direct_distance AS T1 JOIN city AS T2 ON T1.city2_code = T2.city_code WHERE T1.city1_code = 'BOS' ORDER BY T1.distance DESC LIMIT 1
SELECT city1_code, SUM(distance) AS total_distance FROM Direct_distance GROUP BY city1_code
SELECT city1_code, SUM(distance) AS total_distance FROM Direct_distance GROUP BY city1_code
SELECT c1.city_name, AVG(dd.distance) AS avg_distance FROM City c1 JOIN Direct_distance dd ON c1.city_code = dd.city1_code GROUP BY c1.city_name
SELECT c.city_name, AVG(dd.distance) AS avg_distance FROM City c JOIN Direct_distance dd ON c.city_code = dd.city1_code GROUP BY c.city_name
SELECT d.distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code JOIN Student s1 ON s1.city_code = c1.city_code AND s1.Fname = 'Linda' AND s1.LName = 'Smith' JOIN Student s2 ON s2.city_code = c2.city_code AND s2.Fname = 'Tracy' AND s2.LName = 'Kim' WHERE (s1.StuID, s2.StuID) IN ((1001, 1002), (1002, 1001))
SELECT d.distance FROM Direct_distance d JOIN City c1 ON d.city1_code = c1.city_code JOIN City c2 ON d.city2_code = c2.city_code JOIN Student s1 ON s1.city_code = c1.city_code AND s1.Fname = 'Linda' AND s1.LName = 'Smith' JOIN Student s2 ON s2.city_code = c2.city_code AND s2.Fname = 'Tracy' AND s2.LName = 'Kim'
SELECT Fname, Lname FROM Student WHERE city_code = ( SELECT city_code FROM Student WHERE Fname = 'Linda' AND Lname = 'Smith' ) ORDER BY ( SELECT distance FROM Direct_distance WHERE city1_code = ( SELECT city_code FROM Student WHERE Fname = 'Linda' AND Lname = 'Smith' ) AND city2_code = Student.city_code ) DESC LIMIT 1
SELECT T2.Fname, T2.LName FROM Direct_distance AS T1 JOIN Student AS T2 ON T2.city_code = T1.city2_code JOIN Student AS T3 ON T3.StuID = 1001 WHERE T1.city1_code = (SELECT city_code FROM Student WHERE Fname = 'Linda' AND LName = 'Smith') ORDER BY T1.distance DESC LIMIT 1
SELECT T1.state FROM City AS T1 JOIN Student AS T2 ON T2.city_code = T1.city_code WHERE T2.Fname = 'Linda'
SELECT T1.state FROM City AS T1 JOIN Student AS T2 ON T2.city_code = T1.city_code WHERE T2.Fname = 'Linda'
SELECT * FROM sailors WHERE age > 30
SELECT name, rating, age FROM sailors WHERE age > 30
SELECT name, age FROM sailors WHERE age < 30
SELECT name, age FROM sailors WHERE age < 30
SELECT B.name AS boat_name FROM Boats B JOIN Reserves R ON B.bid = R.bid WHERE R.sid = 1
SELECT DISTINCT bid FROM Reserves WHERE sid = 1
SELECT s.name AS sailor_name FROM sailors s JOIN reserves r ON s.sid = r.sid WHERE r.bid = 102
SELECT s.name FROM sailors s JOIN reserves r ON s.sid = r.sid WHERE r.bid = 102
SELECT DISTINCT bid FROM Reserves
SELECT DISTINCT bid FROM Reserves
SELECT name FROM sailors WHERE name LIKE '%e%'
SELECT name FROM sailors WHERE name LIKE '%e%'
SELECT sid FROM sailors WHERE age > (SELECT MAX(age) FROM sailors)
SELECT sid FROM sailors WHERE age != (SELECT MIN(age) FROM sailors)
SELECT DISTINCT name FROM sailors WHERE age > (SELECT MAX(age) FROM sailors WHERE rating > 7)
SELECT DISTINCT name FROM sailors WHERE age > (SELECT MIN(age) FROM sailors WHERE rating > 7)
SELECT s.name, s.sid FROM sailors s JOIN reserves r ON s.sid = r.sid
SELECT s.name, s.sid FROM sailors s JOIN reserves r ON s.sid = r.sid
SELECT s.sid, s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(r.bid) > 1
SELECT s.name FROM sailors s JOIN reserves r ON s.sid = r.sid GROUP BY s.sid, s.name HAVING COUNT(r.bid) >= 2
SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON b.bid = r.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM sailors s JOIN reserves r ON s.sid = r.sid JOIN boats b ON b.bid = r.bid WHERE b.color IN ('red', 'blue')
SELECT sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' INTERSECT SELECT sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color = 'blue'
SELECT DISTINCT r.sid FROM Reserves r JOIN Boats b ON r.bid = b.bid WHERE b.color IN ('red', 'blue')
SELECT s.name, s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' AND s.sid IN ( SELECT s.sid FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'blue' )
SELECT s.name, s.sid FROM sailors s JOIN reserves r ON s.sid = r.sid JOIN boats b ON b.bid = r.bid WHERE b.color IN ('red', 'blue')
SELECT sid FROM sailors WHERE sid NOT IN (SELECT sid FROM reserves)
SELECT sid FROM sailors WHERE sid NOT IN (SELECT sid FROM reserves)
SELECT name, sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT name, sid FROM Sailors WHERE sid NOT IN (SELECT sid FROM Reserves)
SELECT sid FROM sailors WHERE sid NOT IN (SELECT sid FROM reserves)
SELECT sid FROM sailors WHERE sid NOT IN (SELECT sid FROM reserves)
SELECT s.name FROM sailors s JOIN reserves r ON s.sid = r.sid WHERE r.bid = 103
SELECT s.name FROM sailors s JOIN reserves r ON s.sid = r.sid WHERE r.bid = 103
SELECT name FROM sailors WHERE rating > (SELECT MAX(rating) FROM sailors WHERE name = 'Luis')
SELECT name FROM sailors WHERE rating > (SELECT MAX(rating) FROM sailors WHERE name = 'Luis')
SELECT name FROM sailors WHERE rating > (SELECT MAX(rating) FROM sailors WHERE name = 'Luis')
SELECT name FROM sailors WHERE rating > (SELECT MAX(rating) FROM sailors WHERE name = 'Luis')
SELECT s.name, s.sid FROM sailors s JOIN reserves r ON s.sid = r.sid WHERE s.rating > 2
SELECT s.name, s.sid FROM sailors s JOIN reserves r ON s.sid = r.sid WHERE s.rating >= 3
SELECT name, age FROM sailors ORDER BY age DESC LIMIT 1
SELECT name, age FROM sailors ORDER BY age DESC LIMIT 1
SELECT COUNT(*) AS sailor_count FROM sailors
SELECT COUNT(*) AS sailor_count FROM sailors
SELECT AVG(age) AS average_age FROM sailors WHERE rating = 7
SELECT AVG(age) AS average_age FROM sailors WHERE rating = 7
SELECT COUNT(*) AS sailor_count FROM sailors WHERE name LIKE 'D%'
SELECT COUNT(*) AS sailor_count FROM sailors WHERE name LIKE 'D%'
SELECT AVG(rating) AS avg_rating, MAX(age) AS max_age FROM sailors
SELECT AVG(rating) AS avg_rating, MAX(age) AS max_age FROM sailors
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE b.bid > 50 GROUP BY b.bid, b.name
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid WHERE b.bid > 50 GROUP BY b.bid, b.name
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name HAVING COUNT(r.sid) > 1
SELECT b.name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid GROUP BY b.bid, b.name HAVING COUNT(r.sid) > 1
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid JOIN Sailors s ON r.sid = s.sid WHERE s.sid > 1 GROUP BY b.name
SELECT b.name AS boat_name, COUNT(r.sid) AS reservation_count FROM Boats b JOIN Reserves r ON b.bid = r.bid JOIN Sailors s ON r.sid = s.sid WHERE s.sid > 1 GROUP BY b.name
SELECT s.rating, AVG(s.age) AS avg_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT s.rating, AVG(s.age) AS avg_age FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.color = 'red' GROUP BY s.rating
SELECT name, rating, age FROM sailors ORDER BY rating, age
SELECT name, rating, age FROM sailors ORDER BY rating, age
SELECT COUNT(*) AS total_boats FROM Boats
SELECT COUNT(*) AS boat_count FROM Boats
SELECT COUNT(*) AS red_boat_count FROM Boats WHERE color = 'red'
SELECT COUNT(*) AS red_boat_count FROM Boats WHERE color = 'red'
SELECT DISTINCT B.name FROM Boats B JOIN Reserves R ON B.bid = R.bid JOIN Sailors S ON R.sid = S.sid WHERE S.age BETWEEN 20 AND 30
SELECT DISTINCT B.name FROM Boats B JOIN Reserves R ON B.bid = R.bid JOIN Sailors S ON R.sid = S.sid WHERE S.age BETWEEN 20 AND 30
SELECT name FROM sailors WHERE rating > (SELECT MAX(rating) FROM sailors WHERE sid IN (SELECT sid FROM reserves WHERE bid IN (SELECT bid FROM boats WHERE color = 'red')))
SELECT s.name FROM sailors s WHERE s.rating > ( SELECT MAX(r.rating) FROM sailors r JOIN reserves v ON v.sid = r.sid JOIN boats b ON b.bid = v.bid WHERE b.color = 'red' )
SELECT MAX(rating) AS highest_rating FROM sailors
SELECT MAX(rating) AS max_rating FROM sailors
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT s.name FROM Sailors s JOIN Reserves r ON s.sid = r.sid JOIN Boats b ON r.bid = b.bid WHERE b.name = 'Melon'
SELECT name, age FROM sailors ORDER BY rating DESC
SELECT name, age FROM sailors ORDER BY rating DESC
SELECT Model FROM headphone ORDER BY Price DESC LIMIT 1
SELECT Model FROM headphone ORDER BY Price DESC LIMIT 1
SELECT DISTINCT Model FROM headphone ORDER BY Model
SELECT DISTINCT Model FROM headphone ORDER BY Model
SELECT Class AS most_common_class FROM headphone GROUP BY Class ORDER BY COUNT(*) DESC LIMIT 1
SELECT Class AS headphone_class, COUNT(*) AS headphone_count FROM headphone GROUP BY Class ORDER BY headphone_count DESC LIMIT 1
SELECT Class FROM headphone GROUP BY Class HAVING COUNT(*) > 2
SELECT Class FROM headphone GROUP BY Class HAVING COUNT(*) <= 2
SELECT Class, COUNT(*) AS headphone_count FROM headphone WHERE Price > 200 GROUP BY Class
SELECT Class, COUNT(*) AS headphone_count FROM headphone WHERE Price > 200 GROUP BY Class
SELECT COUNT(DISTINCT Earpads) AS earpad_count FROM headphone
SELECT COUNT(DISTINCT Earpads) AS earpad_count FROM headphone
SELECT Earpads, COUNT(*) AS usage_count FROM headphone GROUP BY Earpads ORDER BY usage_count DESC LIMIT 2
SELECT Earpads, COUNT(*) AS Headphone_Count FROM headphone GROUP BY Earpads ORDER BY Headphone_Count DESC LIMIT 2
SELECT model, class, construction FROM headphone ORDER BY price ASC LIMIT 1
SELECT model, class, construction FROM headphone ORDER BY price ASC LIMIT 1
SELECT Construction, AVG(Price) AS average_price FROM headphone GROUP BY Construction
SELECT Construction, AVG(Price) AS average_price FROM headphone GROUP BY Construction
SELECT Class FROM headphone WHERE Earpads = 'Bowls' INTERSECT SELECT Class FROM headphone WHERE Earpads = 'Comfort Pads'
SELECT Class FROM headphone WHERE Earpads = 'Bowls' INTERSECT SELECT Class FROM headphone WHERE Earpads = 'Comfort Pads'
SELECT Earpads FROM headphone WHERE Construction != 'Plastic'
SELECT DISTINCT Earpads FROM headphone WHERE Construction NOT LIKE '%Plastic%'
SELECT Model FROM headphone WHERE Price < (SELECT AVG(Price) FROM headphone)
SELECT Model FROM headphone WHERE Price < (SELECT AVG(Price) FROM headphone)
SELECT name FROM store ORDER BY date_opened
SELECT name FROM store ORDER BY date_opened
SELECT name, parking FROM store WHERE neighborhood = 'Tarzana'
SELECT Name, Parking FROM store WHERE Neighborhood = 'Tarzana'
SELECT COUNT(DISTINCT Neighborhood) AS neighborhood_count FROM store
SELECT COUNT(DISTINCT Neighborhood) AS neighborhood_count FROM store
SELECT Neighborhood, COUNT(*) AS store_count FROM store GROUP BY Neighborhood
SELECT Neighborhood, COUNT(*) AS store_count FROM store GROUP BY Neighborhood
SELECT s.Name AS store_name, SUM(st.Quantity) AS total_headphones FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Store_ID, s.Name ORDER BY total_headphones DESC LIMIT 1
SELECT s.Name AS store_name, SUM(st.Quantity) AS total_quantity FROM store s JOIN stock st ON s.Store_ID = st.Store_ID GROUP BY s.Store_ID, s.Name
SELECT name FROM store WHERE store_id NOT IN (SELECT store_id FROM stock)
SELECT name FROM store WHERE store_id NOT IN (SELECT store_id FROM stock)
SELECT Model FROM headphone WHERE Headphone_ID NOT IN (SELECT Headphone_ID FROM stock)
SELECT Model FROM headphone WHERE Headphone_ID NOT IN (SELECT Headphone_ID FROM stock)
SELECT h.Model, SUM(s.Quantity) AS Total_Quantity FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Model ORDER BY Total_Quantity DESC LIMIT 1
SELECT h.Model, SUM(s.Quantity) AS total_quantity FROM headphone h JOIN stock s ON h.Headphone_ID = s.Headphone_ID GROUP BY h.Model ORDER BY total_quantity DESC LIMIT 1
SELECT SUM(stock.Quantity) AS total_headphones FROM stock JOIN store ON stock.Store_ID = store.Store_ID WHERE store.Name = 'Woodman'
SELECT SUM(stock.Quantity) AS total_quantity FROM stock JOIN store ON stock.Store_ID = store.Store_ID WHERE store.Name = 'Woodman'
SELECT Neighborhood FROM store WHERE Store_ID NOT IN (SELECT Store_ID FROM stock)
SELECT Neighborhood FROM store WHERE Store_ID NOT IN (SELECT Store_ID FROM stock)
SELECT COUNT(*) AS author_count FROM Author
SELECT COUNT(*) AS author_count FROM Author
SELECT COUNT(*) AS paper_count FROM Paper
SELECT COUNT(*) AS paper_count FROM Paper
SELECT COUNT(*) AS affiliation_count FROM affiliation
SELECT COUNT(*) AS affiliation_count FROM Affiliation
SELECT COUNT(*) AS paper_count FROM Paper WHERE venue = 'NAACL' AND year = 2000
SELECT COUNT(*) AS paper_count FROM Paper WHERE venue = 'NAACL' AND year = 2000
SELECT COUNT(*) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id JOIN Affiliation af ON al.affiliation_id = af.affiliation_id WHERE p.year = 2009 AND af.name = 'Columbia University'
SELECT COUNT(*) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id JOIN Affiliation af ON al.affiliation_id = af.affiliation_id WHERE af.name = 'Columbia University' AND p.year = 2009
SELECT name, address FROM Affiliation
SELECT name, address FROM Affiliation
SELECT venue, year FROM Paper ORDER BY year
SELECT DISTINCT venue FROM paper ORDER BY year
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Affiliation a ON al.affiliation_id = a.affiliation_id WHERE a.name = 'Harvard University'
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Affiliation a ON al.affiliation_id = a.affiliation_id WHERE a.name = 'Harvard University'
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name = 'Mckeown'
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name = 'Mckeown'
SELECT DISTINCT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id JOIN Affiliation af ON al.affiliation_id = af.affiliation_id WHERE af.name IN ('Stanford University', 'Columbia University')
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Affiliation a ON al.affiliation_id = a.affiliation_id WHERE a.name IN ('Stanford University', 'Columbia University') GROUP BY p.title, p.paper_id HAVING COUNT(DISTINCT a.name) = 2
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name IN ('Mckeown, Kathleen', 'Rambow, Owen') GROUP BY p.title, p.paper_id HAVING COUNT(DISTINCT a.author_id) = 2
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name IN ('Mckeown, Kathleen', 'Rambow, Owen') GROUP BY p.title, p.paper_id HAVING COUNT(DISTINCT a.author_id) = 2
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name = 'Mckeown' AND p.paper_id NOT IN ( SELECT p2.paper_id FROM Paper p2 JOIN Author_list al2 ON p2.paper_id = al2.paper_id JOIN Author a2 ON al2.author_id = a2.author_id WHERE a2.name = 'Rambow' )
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name = 'Mckeown' AND p.paper_id NOT IN ( SELECT p2.paper_id FROM Paper p2 JOIN Author_list al2 ON p2.paper_id = al2.paper_id JOIN Author a2 ON al2.author_id = a2.author_id WHERE a2.name = 'Rambow' )
SELECT DISTINCT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name IN ('Mckeown, Kathleen', 'Rambow, Owen')
SELECT p.title, p.paper_id FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name IN ('Mckeown, Kathleen', 'Rambow, Owen')
SELECT a.name, COUNT(DISTINCT p.paper_id) AS paper_count FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Paper p ON al.paper_id = p.paper_id GROUP BY a.author_id, a.name ORDER BY paper_count DESC
SELECT a.name AS author, COUNT(al.paper_id) AS paper_count FROM Author a JOIN Author_list al ON a.author_id = al.author_id GROUP BY a.author_id, a.name ORDER BY paper_count DESC
SELECT a.name AS affiliation, COUNT(p.paper_id) AS paper_count FROM Affiliation a JOIN Author_list al ON a.affiliation_id = al.affiliation_id JOIN Paper p ON al.paper_id = p.paper_id GROUP BY a.affiliation_id, a.name ORDER BY paper_count ASC
SELECT a.name, COUNT(DISTINCT p.paper_id) AS paper_count FROM Affiliation a JOIN Author_list al ON a.affiliation_id = al.affiliation_id JOIN Paper p ON al.paper_id = p.paper_id GROUP BY a.affiliation_id, a.name ORDER BY paper_count DESC
SELECT a.name FROM Author a JOIN Author_list al ON a.author_id = al.author_id GROUP BY a.author_id, a.name HAVING COUNT(al.paper_id) > 50
SELECT a.name FROM Author a JOIN Author_list al ON a.author_id = al.author_id GROUP BY a.author_id, a.name HAVING COUNT(al.paper_id) > 50
SELECT a.name FROM Author a JOIN Author_list al ON a.author_id = al.author_id GROUP BY a.author_id, a.name HAVING COUNT(al.paper_id) = 1
SELECT a.name FROM Author a JOIN Author_list al ON a.author_id = al.author_id GROUP BY a.author_id, a.name HAVING COUNT(al.paper_id) = 1
SELECT venue, year, COUNT(*) AS publication_count FROM Paper GROUP BY venue, year ORDER BY publication_count DESC LIMIT 1
SELECT venue, year, COUNT(*) AS publication_count FROM Paper GROUP BY venue, year ORDER BY publication_count DESC LIMIT 1
SELECT venue AS least_publications FROM Paper GROUP BY venue ORDER BY COUNT(*) ASC LIMIT 1
SELECT venue FROM Paper GROUP BY venue ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) AS citation_count FROM Citation WHERE cited_paper_id = 'A00-1002'
SELECT COUNT(*) AS cited_count FROM Citation WHERE cited_paper_id = 'A00-1002'
SELECT COUNT(*) AS reference_count FROM Citation WHERE cited_paper_id = 'D12-1027'
SELECT COUNT(*) AS reference_count FROM Citation WHERE cited_paper_id = 'D12-1027'
SELECT paper_id, COUNT(cited_paper_id) AS citation_count FROM Citation GROUP BY paper_id ORDER BY citation_count DESC LIMIT 1
SELECT paper_id, COUNT(cited_paper_id) AS citation_count FROM Citation GROUP BY paper_id ORDER BY citation_count DESC LIMIT 1
SELECT p.title FROM Paper p JOIN Citation c ON p.paper_id = c.paper_id GROUP BY p.paper_id, p.title ORDER BY COUNT(c.cited_paper_id) DESC LIMIT 1
SELECT p.title FROM Paper p JOIN Citation c ON p.paper_id = c.paper_id GROUP BY p.paper_id, p.title ORDER BY COUNT(c.cited_paper_id) DESC LIMIT 1
SELECT p.title, COUNT(c.cited_paper_id) AS citation_count FROM Paper p JOIN Citation c ON p.paper_id = c.paper_id GROUP BY p.paper_id, p.title ORDER BY citation_count DESC LIMIT 10
SELECT p.title, COUNT(c.cited_paper_id) AS citation_count FROM Paper p JOIN Citation c ON p.paper_id = c.paper_id GROUP BY p.paper_id, p.title ORDER BY citation_count DESC LIMIT 10
SELECT COUNT(*) AS citation_count FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Citation c ON al.paper_id = c.paper_id WHERE a.name = 'Mckeown, Kathleen'
SELECT COUNT(*) AS citation_count FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Citation c ON al.paper_id = c.paper_id WHERE a.name = 'Mckeown, Kathleen'
SELECT COUNT(*) AS citation_count FROM Citation c JOIN Paper p ON p.paper_id = c.cited_paper_id JOIN Author_list al ON al.paper_id = p.paper_id JOIN Author a ON a.author_id = al.author_id WHERE a.name = 'Mckeown, Kathleen'
SELECT COUNT(*) AS cited_papers_count FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Citation c ON al.paper_id = c.paper_id WHERE a.name = 'Mckeown, Kathleen'
SELECT a.name, COUNT(c.cited_paper_id) AS citation_count FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Citation c ON al.paper_id = c.paper_id GROUP BY a.author_id, a.name ORDER BY citation_count DESC LIMIT 1
SELECT a.name, COUNT(c.cited_paper_id) AS citation_count FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Citation c ON al.paper_id = c.paper_id GROUP BY a.author_id, a.name ORDER BY citation_count DESC LIMIT 1
SELECT DISTINCT venue, year FROM Paper JOIN Author_list ON Paper.paper_id = Author_list.paper_id JOIN Author ON Author_list.author_id = Author.author_id WHERE Author.name = 'Mckeown, Kathleen'
SELECT DISTINCT p.venue, p.year FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name = 'McKeown, Kathleen'
SELECT DISTINCT p.venue, p.year FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id WHERE a.name = 'Columbia University'
SELECT DISTINCT venue, year FROM Paper WHERE paper_id IN ( SELECT paper_id FROM Author_list JOIN Author ON Author.author_id = Author_list.author_id WHERE name = 'Columbia University' )
SELECT a.name AS author_name FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Paper p ON al.paper_id = p.paper_id WHERE p.year = 2009 GROUP BY a.author_id, a.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.name AS author_name FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Paper p ON al.paper_id = p.paper_id WHERE p.year = 2009 GROUP BY a.author_id, a.name ORDER BY COUNT(p.paper_id) DESC LIMIT 1
SELECT a.name AS affiliation_name, COUNT(p.paper_id) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Affiliation a ON al.affiliation_id = a.affiliation_id WHERE p.year = 2009 GROUP BY a.affiliation_id, a.name ORDER BY paper_count DESC LIMIT 3
SELECT a.name AS affiliation, COUNT(p.paper_id) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Affiliation a ON al.affiliation_id = a.affiliation_id WHERE p.year = 2009 GROUP BY a.affiliation_id, a.name ORDER BY paper_count DESC LIMIT 3
SELECT COUNT(*) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id JOIN Affiliation af ON al.affiliation_id = af.affiliation_id WHERE af.name = 'Columbia University' AND p.year <= 2009
SELECT COUNT(*) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Author a ON al.author_id = a.author_id JOIN Affiliation af ON al.affiliation_id = af.affiliation_id WHERE af.name = 'Columbia University' AND p.year <= 2009
SELECT COUNT(*) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Affiliation a ON al.affiliation_id = a.affiliation_id WHERE a.name = 'Stanford University' AND p.year BETWEEN 2000 AND 2009
SELECT COUNT(*) AS paper_count FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id JOIN Affiliation a ON al.affiliation_id = a.affiliation_id WHERE a.name = 'Stanford University' AND p.year BETWEEN 2000 AND 2009
SELECT p.title FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id GROUP BY p.paper_id, p.title ORDER BY COUNT(al.author_id) DESC LIMIT 1
SELECT p.title FROM Paper p JOIN Author_list al ON p.paper_id = al.paper_id GROUP BY p.paper_id, p.title ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(DISTINCT a2.name) AS collaborator_count FROM Author_list al1 JOIN Author a1 ON a1.author_id = al1.author_id JOIN Author_list al2 ON al2.paper_id = al1.paper_id AND al2.author_id != al1.author_id JOIN Author a2 ON a2.author_id = al2.author_id WHERE a1.name = 'Mckeown, Kathleen'
SELECT COUNT(DISTINCT a2.name) AS collaborator_count FROM author_list al1 JOIN author a1 ON a1.author_id = al1.author_id JOIN author_list al2 ON al2.paper_id = al1.paper_id AND al2.author_id != al1.author_id JOIN author a2 ON a2.author_id = al2.author_id WHERE a1.name = 'Mckeown, Kathleen'
SELECT a.name AS author_name FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Paper p ON al.paper_id = p.paper_id JOIN Author_list al2 ON p.paper_id = al2.paper_id JOIN Author a2 ON al2.author_id = a2.author_id WHERE a2.name = 'Mckeown, Kathleen' GROUP BY a.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.name AS author_name FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Paper p ON al.paper_id = p.paper_id JOIN Author_list al2 ON p.paper_id = al2.paper_id JOIN Author a2 ON al2.author_id = a2.author_id WHERE a2.name = 'Mckeown, Kathleen' GROUP BY a.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT paper_id FROM Paper WHERE title LIKE '%translation%'
SELECT paper_id FROM Paper WHERE title LIKE '%translation%'
SELECT paper_id, title FROM Paper WHERE paper_id NOT IN (SELECT cited_paper_id FROM Citation)
SELECT paper_id, title FROM Paper WHERE paper_id NOT IN (SELECT cited_paper_id FROM Citation)
SELECT a.name AS affiliation_name FROM Affiliation a JOIN Author_list al ON a.affiliation_id = al.affiliation_id JOIN Paper p ON al.paper_id = p.paper_id WHERE a.address LIKE '%China%' GROUP BY a.affiliation_id, a.name ORDER BY COUNT(p.paper_id) DESC LIMIT 1
SELECT a.name AS affiliation_name FROM Affiliation a JOIN Author_list al ON a.affiliation_id = al.affiliation_id JOIN Paper p ON al.paper_id = p.paper_id WHERE a.address LIKE '%China%' GROUP BY a.affiliation_id, a.name ORDER BY COUNT(p.paper_id) DESC LIMIT 1
SELECT venue, year, COUNT(*) AS paper_count FROM Paper GROUP BY venue, year ORDER BY venue, year
SELECT venue, year, COUNT(*) AS paper_count FROM Paper GROUP BY venue, year ORDER BY venue, year
SELECT a.name AS affiliation, COUNT(DISTINCT al.paper_id) AS paper_count FROM Author_list al JOIN Affiliation a ON a.affiliation_id = al.affiliation_id GROUP BY a.affiliation_id, a.name
SELECT a.name AS affiliation, COUNT(DISTINCT pl.paper_id) AS paper_count FROM Author_list pl JOIN Affiliation a ON a.affiliation_id = pl.affiliation_id GROUP BY a.affiliation_id, a.name
SELECT p.title FROM Paper p JOIN Citation c ON p.paper_id = c.paper_id GROUP BY p.paper_id, p.title HAVING COUNT(c.cited_paper_id) > 50
SELECT p.title FROM Paper p JOIN Citation c ON p.paper_id = c.paper_id GROUP BY p.paper_id, p.title HAVING COUNT(c.cited_paper_id) > 50
SELECT COUNT(*) AS author_count FROM Author WHERE author_id NOT IN ( SELECT DISTINCT author_id FROM Author_list JOIN Paper ON Paper.paper_id = Author_list.paper_id JOIN Citation ON Citation.paper_id = Paper.paper_id GROUP BY author_id HAVING COUNT(cited_paper_id) > 50 )
SELECT COUNT(*) AS author_count FROM Author WHERE author_id NOT IN ( SELECT author_id FROM Author_list JOIN Paper ON Paper.paper_id = Author_list.paper_id JOIN Citation ON Citation.paper_id = Paper.paper_id GROUP BY author_id HAVING COUNT(cited_paper_id) > 50 )
SELECT DISTINCT a.name FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Paper p ON al.paper_id = p.paper_id WHERE p.venue IN ('NAACL', 'ACL') AND p.year = 2009
SELECT DISTINCT a.name FROM Author a JOIN Author_list al ON a.author_id = al.author_id JOIN Paper p ON al.paper_id = p.paper_id WHERE p.venue IN ('NAACL', 'ACL') AND p.year = 2009 GROUP BY a.author_id, a.name HAVING COUNT(DISTINCT p.venue) = 2
SELECT name FROM Author WHERE author_id NOT IN (SELECT author_id FROM Author_list WHERE paper_id IN (SELECT paper_id FROM Paper WHERE venue = 'ACL'))
SELECT name FROM Author WHERE author_id NOT IN (SELECT author_id FROM Author_list WHERE paper_id IN (SELECT paper_id FROM Paper WHERE venue = 'ACL'))
SELECT COUNT(*) AS conference_count FROM conference
SELECT COUNT(*) AS total_conferences FROM conference
SELECT DISTINCT Conference_Name FROM conference
SELECT DISTINCT Conference_Name FROM conference
SELECT Conference_Name, Year, Location FROM conference
SELECT Conference_Name, Year, Location FROM conference
SELECT Conference_Name, COUNT(*) AS conference_count FROM conference GROUP BY Conference_Name
SELECT Conference_Name, COUNT(*) AS occurrence_count FROM conference GROUP BY Conference_Name
SELECT year, COUNT(*) AS conference_count FROM conference GROUP BY year
SELECT COUNT(*) AS conference_count FROM conference GROUP BY YEAR HAVING COUNT(*) = 2
SELECT Year FROM conference GROUP BY Year ORDER BY COUNT(*) ASC LIMIT 1
SELECT year FROM conference GROUP BY year ORDER BY count(*) ASC LIMIT 1
SELECT location FROM conference GROUP BY location HAVING COUNT(*) >= 2
SELECT location FROM conference GROUP BY location HAVING COUNT(*) >= 2
SELECT institution_name, location, founded FROM institution
SELECT institution_name, location, founded FROM institution
SELECT COUNT(*) AS institution_count FROM institution WHERE founded BETWEEN 1850 AND 1900
SELECT COUNT(*) AS institution_count FROM institution WHERE founded BETWEEN 1850 AND 1900
SELECT institution_name, location FROM institution ORDER BY founded DESC LIMIT 1
SELECT institution_name, location FROM institution ORDER BY founded DESC LIMIT 1
SELECT i.Institution_Name, COUNT(s.staff_ID) AS staff_count FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800 GROUP BY i.Institution_ID, i.Institution_Name
SELECT i.Institution_ID, i.Institution_Name, COUNT(s.staff_ID) AS staff_count, GROUP_CONCAT(s.name) AS staff_names FROM institution i JOIN staff s ON i.Institution_ID = s.Institution_ID WHERE i.Founded > 1800 GROUP BY i.Institution_ID, i.Institution_Name
SELECT institution_name FROM institution WHERE institution_id NOT IN (SELECT institution_id FROM staff)
SELECT institution_name FROM institution WHERE institution_id NOT IN (SELECT institution_id FROM staff)
SELECT name FROM staff WHERE age > (SELECT AVG(age) FROM staff)
SELECT name FROM staff WHERE age > (SELECT AVG(age) FROM staff)
SELECT MAX(age) AS max_age, MIN(age) AS min_age FROM staff WHERE Nationality = 'United States'
SELECT MAX(age) AS max_age, MIN(age) AS min_age FROM staff
SELECT DISTINCT c.Conference_Name FROM conference c JOIN conference_participation cp ON cp.Conference_ID = c.Conference_ID JOIN staff s ON s.staff_ID = cp.staff_ID WHERE s.Nationality = 'Canada'
SELECT DISTINCT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID JOIN staff s ON cp.staff_ID = s.staff_ID WHERE s.Nationality = 'Canada'
SELECT s.name FROM staff s JOIN conference_participation cp ON cp.staff_ID = s.staff_ID WHERE cp.role = 'Speaker' AND EXISTS ( SELECT 1 FROM conference_participation cp2 WHERE cp2.staff_ID = s.staff_ID AND cp2.role = 'Sponsor' )
SELECT s.name FROM staff s JOIN conference_participation cp ON cp.staff_ID = s.staff_ID WHERE cp.role = 'Speaker' INTERSECT SELECT s.name FROM staff s JOIN conference_participation cp ON cp.staff_ID = s.staff_ID WHERE cp.role = 'Sponsor'
SELECT s.name FROM staff s JOIN conference_participation cp ON cp.staff_ID = s.staff_ID JOIN conference c ON c.Conference_ID = cp.Conference_ID WHERE c.Conference_Name IN ('ACL', 'Naccl') GROUP BY s.name HAVING COUNT(DISTINCT c.Conference_Name) = 2
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON cp.staff_ID = s.staff_ID JOIN conference c ON c.Conference_ID = cp.Conference_ID WHERE c.Conference_Name IN ('ACL', 'Naccl') GROUP BY s.staff_ID, s.name HAVING COUNT(DISTINCT c.Conference_Name) = 2
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON cp.staff_ID = s.staff_ID JOIN conference c ON c.Conference_ID = cp.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT DISTINCT s.name FROM staff s JOIN conference_participation cp ON cp.staff_ID = s.staff_ID JOIN conference c ON c.Conference_ID = cp.Conference_ID WHERE c.Year IN (2003, 2004)
SELECT c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS participant_count FROM conference c JOIN conference_participation cp ON cp.Conference_ID = c.Conference_ID WHERE cp.role = 'Participant' GROUP BY c.Conference_ID, c.Conference_Name, c.Year
SELECT c.Conference_ID, c.Conference_Name, c.Year, COUNT(cp.staff_ID) AS participant_count FROM conference c LEFT JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name, c.Year
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(cp.staff_ID) DESC LIMIT 2
SELECT c.Conference_Name FROM conference c JOIN conference_participation cp ON c.Conference_ID = cp.Conference_ID GROUP BY c.Conference_ID, c.Conference_Name ORDER BY COUNT(cp.staff_ID) DESC LIMIT 2
SELECT name, nationality FROM staff WHERE staff_id NOT IN (SELECT staff_id FROM conference_participation WHERE conference_id = 1)
SELECT name, nationality FROM staff WHERE staff_id NOT IN (SELECT staff_id FROM conference_participation WHERE conference_id = 1)
SELECT i.Institution_Name, i.Location FROM institution i WHERE i.Institution_ID NOT IN ( SELECT s.Institution_ID FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID WHERE cp.Conference_ID IN ( SELECT Conference_ID FROM conference WHERE Year = 2004 ) )
SELECT i.Institution_Name, i.Location FROM institution i WHERE i.Institution_ID NOT IN ( SELECT s.Institution_ID FROM staff s JOIN conference_participation cp ON s.staff_ID = cp.staff_ID WHERE cp.Conference_ID IN ( SELECT Conference_ID FROM conference WHERE Year = 2004 ) )
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT pilot_name FROM PilotSkills ORDER BY age DESC LIMIT 1
SELECT pilot_name FROM PilotSkills WHERE age < (SELECT AVG(age) FROM PilotSkills) ORDER BY age
SELECT pilot_name FROM PilotSkills WHERE age < (SELECT AVG(age) FROM PilotSkills) ORDER BY age ASC
SELECT * FROM PilotSkills WHERE age < 30
SELECT * FROM PilotSkills WHERE age < 30
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND age < 35
SELECT pilot_name FROM PilotSkills WHERE age < 35 AND plane_name = 'Piper Cub'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT location FROM Hangar WHERE plane_name = 'F-14 Fighter'
SELECT COUNT(DISTINCT location) AS place_count FROM Hangar
SELECT COUNT(DISTINCT location) AS location_count FROM Hangar
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Jones' AND age = 32
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Jones' AND age = 32
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age > 40
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age > 40
SELECT COUNT(*) AS plane_count FROM PilotSkills WHERE plane_name = 'B-52 Bomber' AND age < 35
SELECT COUNT(*) AS b52_count FROM PilotSkills WHERE plane_name = 'B-52 Bomber' AND age < 35
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' ORDER BY age ASC LIMIT 1
SELECT plane_name AS most_popular_plane FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT plane_name AS most_frequent_plane FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT plane_name FROM Hangar GROUP BY plane_name ORDER BY COUNT(*) ASC LIMIT 1
SELECT plane_name FROM PilotSkills GROUP BY plane_name ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) AS pilot_count FROM Hangar h JOIN PilotSkills ps ON ps.plane_name = h.plane_name WHERE h.location = 'Chicago'
SELECT COUNT(*) AS pilot_count FROM Hangar h JOIN PilotSkills ps ON ps.plane_name = h.plane_name WHERE h.location = 'Chicago'
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Smith' AND age = 41
SELECT plane_name FROM PilotSkills WHERE pilot_name = 'Smith' AND age = 41
SELECT COUNT(DISTINCT plane_name) AS distinct_plane_count FROM PilotSkills
SELECT COUNT(DISTINCT plane_name) AS distinct_plane_count FROM PilotSkills
SELECT COUNT(*) AS plane_count FROM PilotSkills WHERE pilot_name = 'Smith'
SELECT COUNT(*) AS plane_count FROM PilotSkills WHERE pilot_name = 'Smith'
SELECT COUNT(*) AS plane_count FROM PilotSkills WHERE age > 40
SELECT COUNT(*) AS plane_count FROM PilotSkills WHERE age > 40
SELECT pilot_name FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills WHERE age BETWEEN 30 AND 40 ORDER BY age ASC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT pilot_name FROM PilotSkills ORDER BY age DESC
SELECT DISTINCT location FROM Hangar ORDER BY plane_name
SELECT DISTINCT location FROM Hangar ORDER BY plane_name
SELECT DISTINCT plane_name FROM PilotSkills ORDER BY plane_name
SELECT DISTINCT plane_name FROM Hangar ORDER BY plane_name
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age > 40 OR age < 30
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age > 40 OR age < 30
SELECT pilot_name, age FROM PilotSkills WHERE (plane_name = 'Piper Cub' AND age > 35) OR (plane_name = 'F-14 Fighter' AND age < 30)
SELECT pilot_name, age FROM PilotSkills WHERE (plane_name = 'Piper Cub' AND age > 35) OR (plane_name = 'F-14 Fighter' AND age < 30)
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND pilot_name NOT IN (SELECT pilot_name FROM PilotSkills WHERE plane_name = 'B-52 Bomber')
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' AND pilot_name NOT IN (SELECT pilot_name FROM PilotSkills WHERE plane_name = 'B-52 Bomber')
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'B-52 Bomber') GROUP BY pilot_name HAVING COUNT(*) = 2
SELECT pilot_name FROM PilotSkills WHERE plane_name = 'Piper Cub' INTERSECT SELECT pilot_name FROM PilotSkills WHERE plane_name = 'B-52 Bomber'
SELECT MIN(age) AS min_age, AVG(age) AS avg_age FROM PilotSkills
SELECT AVG(age) AS average_age, MIN(age) AS minimum_age FROM PilotSkills
SELECT pilot_name FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE location = 'Austin') INTERSECT SELECT pilot_name FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE location = 'Boston')
SELECT pilot_name FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE location = 'Austin') INTERSECT SELECT pilot_name FROM PilotSkills WHERE plane_name IN (SELECT plane_name FROM Hangar WHERE location = 'Boston')
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT pilot_name FROM PilotSkills WHERE plane_name IN ('Piper Cub', 'F-14 Fighter')
SELECT COUNT(*) AS total_pilots FROM ( SELECT plane_name, AVG(age) AS average_age FROM PilotSkills GROUP BY plane_name )
SELECT plane_name, AVG(age) AS average_age FROM PilotSkills GROUP BY plane_name
SELECT plane_name, COUNT(*) AS plane_count FROM Hangar GROUP BY plane_name
SELECT plane_name, COUNT(*) AS entry_count FROM Hangar GROUP BY plane_name
SELECT plane_name, MAX(age) AS max_age, pilot_name FROM PilotSkills GROUP BY plane_name ORDER BY plane_name
SELECT plane_name, MAX(age) AS oldest_pilot_age FROM PilotSkills GROUP BY plane_name ORDER BY plane_name
SELECT plane_name, MAX(age) AS max_age, pilot_name FROM PilotSkills GROUP BY plane_name HAVING max_age = (SELECT MAX(age) FROM PilotSkills WHERE plane_name = PilotSkills.plane_name)
SELECT plane_name, MAX(age) AS oldest_pilot_age, pilot_name FROM PilotSkills GROUP BY plane_name
SELECT pilot_name, MAX(age) AS max_age FROM PilotSkills GROUP BY pilot_name
SELECT pilot_name, MAX(age) AS max_age FROM PilotSkills GROUP BY pilot_name
SELECT h.location AS city, COUNT(ps.pilot_name) AS pilot_count, AVG(ps.age) AS average_age FROM Hangar h JOIN PilotSkills ps ON ps.plane_name = h.plane_name GROUP BY h.location
SELECT h.location AS hangar_location, COUNT(ps.pilot_name) AS pilot_count, AVG(ps.age) AS average_age FROM Hangar h JOIN PilotSkills ps ON ps.plane_name = h.plane_name GROUP BY h.location
SELECT plane_name, COUNT(*) AS pilot_count FROM PilotSkills GROUP BY plane_name HAVING AVG(age) < 35
SELECT plane_name, COUNT(*) AS pilot_count FROM PilotSkills GROUP BY plane_name HAVING AVG(age) < 35
SELECT location FROM Hangar WHERE plane_name = (SELECT plane_name FROM PilotSkills ORDER BY age ASC LIMIT 1)
SELECT location FROM Hangar WHERE plane_name = (SELECT plane_name FROM PilotSkills ORDER BY age ASC LIMIT 1)
SELECT p.pilot_name, p.age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Austin'
SELECT p.pilot_name, p.age FROM PilotSkills p JOIN Hangar h ON p.plane_name = h.plane_name WHERE h.location = 'Austin'
SELECT pilot_name FROM PilotSkills WHERE age > (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub') ORDER BY pilot_name
SELECT pilot_name FROM PilotSkills WHERE age > (SELECT MAX(age) FROM PilotSkills WHERE plane_name = 'Piper Cub') ORDER BY pilot_name
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age < (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age < (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'F-14 Fighter')
SELECT DISTINCT plane_name FROM Hangar WHERE plane_name LIKE '%Bomber%'
SELECT DISTINCT plane_name FROM Hangar WHERE plane_name LIKE '%Bomber%'
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age > (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT COUNT(*) AS pilot_count FROM PilotSkills WHERE age > (SELECT MIN(age) FROM PilotSkills WHERE plane_name = 'Piper Cub')
SELECT Name FROM district ORDER BY Area_km DESC LIMIT 1
SELECT area_km, government_website FROM district ORDER BY population ASC LIMIT 1
SELECT name, population FROM district WHERE area_km > (SELECT AVG(area_km) FROM district)
SELECT MAX(Area_km) AS biggest_area, AVG(Area_km) AS average_area FROM district
SELECT SUM(Population) AS total_population FROM district ORDER BY Area_km DESC LIMIT 3
SELECT District_ID, Name, Government_website FROM district ORDER BY Population
SELECT Name FROM district WHERE Government_website LIKE '%.gov'
SELECT District_ID, Name FROM district WHERE Population > 4000 OR Area_km > 3000
SELECT Name, Speach_title FROM spokesman
SELECT AVG(Points) AS avg_points, AVG(Age) AS avg_age FROM spokesman WHERE Rank_position = 1
SELECT Name, Points FROM spokesman WHERE Age < 40
SELECT name FROM spokesman ORDER BY age DESC LIMIT 1
SELECT name FROM spokesman WHERE points < (SELECT AVG(points) FROM spokesman)
SELECT d.Name AS district_name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name ORDER BY COUNT(sd.Spokesman_ID) DESC LIMIT 1
SELECT Name FROM spokesman WHERE Spokesman_ID IN (SELECT Spokesman_ID FROM spokesman_district WHERE Start_year < '2004')
SELECT d.Name AS district_name, COUNT(sd.Spokesman_ID) AS spokesman_count FROM district d LEFT JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID JOIN spokesman s ON sd.Spokesman_ID = s.Spokesman_ID WHERE s.Rank_position = 1 INTERSECT SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID JOIN spokesman s ON sd.Spokesman_ID = s.Spokesman_ID WHERE s.Rank_position = 2
SELECT d.Name FROM district d JOIN spokesman_district sd ON d.District_ID = sd.District_ID GROUP BY d.District_ID, d.Name HAVING COUNT(sd.Spokesman_ID) > 1
SELECT COUNT(*) AS district_count FROM district WHERE District_ID NOT IN (SELECT District_ID FROM spokesman_district)
SELECT Name FROM spokesman WHERE Spokesman_ID NOT IN (SELECT Spokesman_ID FROM spokesman_district)
SELECT SUM(Population) AS total_population, AVG(Population) AS average_population FROM district WHERE District_ID IN (SELECT District_ID FROM spokesman_district)
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title FROM Sculptures ORDER BY year DESC LIMIT 1
SELECT title, location FROM Paintings ORDER BY year ASC LIMIT 1
SELECT p.title, p.location FROM Paintings p JOIN Artists a ON p.painterID = a.artistID ORDER BY a.birthYear ASC LIMIT 1
SELECT title FROM Sculptures WHERE location = 'Gallery 226'
SELECT title FROM Sculptures WHERE location = 'Gallery 226'
SELECT title, location FROM paintings
SELECT title, location FROM Paintings
SELECT title, location FROM Sculptures
SELECT title, location FROM Sculptures
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT medium FROM Paintings WHERE paintingID = 80
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT fname, lname FROM Artists WHERE birthYear > 1850
SELECT title, year FROM Sculptures WHERE location IS NOT NULL AND location != 'Gallery 226'
SELECT title, year FROM Sculptures WHERE location IS NULL OR location != 'Gallery 226'
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year < 1900
SELECT DISTINCT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920
SELECT DISTINCT a.birthYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.year > 1920
SELECT fname, lname FROM Artists ORDER BY deathYear - birthYear DESC LIMIT 1
SELECT fname, lname FROM Artists ORDER BY deathYear - birthYear DESC LIMIT 1
SELECT (deathYear - birthYear) AS age FROM Artists ORDER BY age ASC LIMIT 1
SELECT (deathYear - birthYear) AS age FROM Artists ORDER BY age ASC LIMIT 1
SELECT fname, (deathYear - birthYear) AS age FROM Artists ORDER BY age DESC LIMIT 1
SELECT fname, (deathYear - birthYear) AS age FROM Artists ORDER BY age DESC LIMIT 1
SELECT COUNT(*) AS painting_count FROM Paintings WHERE location = 'Gallery 240'
SELECT COUNT(*) AS total_paintings FROM Paintings WHERE location = 'Gallery 240'
SELECT COUNT(*) AS painting_count FROM Artists a JOIN Paintings p ON p.painterID = a.artistID WHERE a.deathYear - a.birthYear = (SELECT MAX(deathYear - birthYear) FROM Artists)
SELECT COUNT(*) AS painting_count FROM Artists a JOIN Paintings p ON p.painterID = a.artistID WHERE a.deathYear - a.birthYear = (SELECT MAX(deathYear - birthYear) FROM Artists)
SELECT p.title, p.year FROM Paintings p JOIN Artists a ON a.artistID = p.painterID WHERE a.fname = 'Mary'
SELECT p.title, p.year FROM Paintings p JOIN Artists a ON a.artistID = p.painterID WHERE a.fname = 'Mary'
SELECT p.width_mm FROM Paintings p JOIN Artists a ON a.artistID = p.painterID WHERE a.birthYear < 1850
SELECT p.width_mm FROM Paintings p JOIN Artists a ON a.artistID = p.painterID WHERE a.birthYear < 1850
SELECT p.location, p.medium FROM Paintings p JOIN Artists a ON a.artistID = p.painterID WHERE a.fname = 'Pablo'
SELECT p.location, p.medium FROM Paintings p JOIN Artists a ON a.artistID = p.painterID WHERE a.fname = 'Pablo'
SELECT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID, a.fname, a.lname
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Paintings p ON p.painterID = a.artistID JOIN Sculptures s ON s.sculptorID = a.artistID
SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' INTERSECT SELECT DISTINCT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'lithograph'
SELECT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' INTERSECT SELECT a.fname, a.lname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'lithograph'
SELECT a.birthYear FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year = 1884 AND p.mediumOn = 'canvas'
SELECT birthYear FROM Artists WHERE artistID = (SELECT painterID FROM Paintings WHERE year = 1884)
SELECT DISTINCT a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = 'Gallery 241'
SELECT DISTINCT a.fname FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' AND p.location = 'Gallery 241'
SELECT medium, COUNT(*) AS work_count FROM Paintings GROUP BY medium
SELECT medium, COUNT(*) AS work_count FROM Paintings GROUP BY medium UNION ALL SELECT medium, COUNT(*) AS work_count FROM Sculptures GROUP BY medium
SELECT medium, AVG(height_mm) AS avg_height FROM Paintings GROUP BY medium
SELECT COUNT(*) AS total_medium_types FROM (SELECT DISTINCT medium FROM Paintings)
SELECT location, COUNT(*) AS painting_count FROM Paintings WHERE year < 1900 GROUP BY location ORDER BY painting_count DESC
SELECT COUNT(*) AS total_paintings FROM ( SELECT location, COUNT(*) AS painting_count FROM Paintings WHERE year < 1900 GROUP BY location HAVING COUNT(*) > 0 )
SELECT title FROM paintings WHERE year > 1910 AND medium = 'oil'
SELECT title FROM Paintings WHERE medium = 'oil' AND year > 1910
SELECT DISTINCT painterID FROM Paintings WHERE medium = 'oil' AND location = 'Gallery 240'
SELECT DISTINCT painterID FROM Paintings WHERE medium = 'oil' AND location = 'Gallery 240'
SELECT DISTINCT title FROM Paintings WHERE height_mm > (SELECT MIN(height_mm) FROM Paintings WHERE mediumOn = 'canvas')
SELECT DISTINCT title FROM Paintings WHERE height_mm > (SELECT MIN(height_mm) FROM Paintings WHERE mediumOn = 'canvas')
SELECT DISTINCT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = 'Gallery 240')
SELECT DISTINCT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = 'Gallery 240')
SELECT p.paintingID FROM paintings p JOIN artists a ON p.painterID = a.artistID ORDER BY a.birthYear ASC LIMIT 1
SELECT p.paintingID FROM paintings p JOIN artists a ON p.painterID = a.artistID ORDER BY a.birthYear ASC LIMIT 1
SELECT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.title LIKE '%female%'
SELECT a.fname, a.lname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID WHERE s.title LIKE '%female%'
SELECT DISTINCT title FROM paintings ORDER BY title
SELECT DISTINCT title FROM paintings ORDER BY title
SELECT DISTINCT title FROM paintings ORDER BY height_mm * width_mm DESC
SELECT DISTINCT title FROM paintings ORDER BY height_mm ASC
SELECT title FROM paintings WHERE year BETWEEN '1900' AND '1950' UNION SELECT title FROM sculptures WHERE year BETWEEN '1900' AND '1950'
SELECT title FROM paintings WHERE year BETWEEN '1900' AND '1950' UNION SELECT title FROM sculptures WHERE year BETWEEN '1900' AND '1950'
SELECT p.title AS painting_title, s.title AS sculpture_title FROM Paintings p JOIN Artists a ON a.artistID = p.painterID LEFT JOIN Sculptures s ON s.sculptorID = a.artistID WHERE a.artistID = 222
SELECT title FROM Paintings WHERE painterID = 222 UNION SELECT title FROM Sculptures WHERE sculptorID = 222
SELECT artistID FROM Artists WHERE artistID IN (SELECT painterID FROM Paintings WHERE year < 1900 GROUP BY painterID ORDER BY COUNT(*) DESC LIMIT 1)
SELECT artistID FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.year < 1900 GROUP BY a.artistID ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.fname FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID, a.fname ORDER BY COUNT(*) DESC LIMIT 1
SELECT s.fname FROM Artists s JOIN Sculptures sc ON s.artistID = sc.sculptorID GROUP BY s.artistID, s.fname ORDER BY COUNT(*) DESC LIMIT 1
SELECT title FROM paintings WHERE width_mm < 600 OR height_mm > 800
SELECT title FROM paintings WHERE width_mm < 600 OR height_mm > 800
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT DISTINCT location FROM Paintings WHERE year < 1885 OR year > 1930
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT paintingID FROM Paintings WHERE height_mm > 500 AND height_mm < 2000
SELECT DISTINCT location FROM Paintings WHERE mediumOn IN ('panel', 'canvas')
SELECT DISTINCT location FROM Paintings WHERE mediumOn IN ('panel', 'canvas')
SELECT location FROM paintings WHERE year < 1885 OR year > 1930
SELECT location FROM Paintings WHERE year < 1885 INTERSECT SELECT location FROM Paintings WHERE year > 1930
SELECT AVG(height_mm) AS avg_height, AVG(width_mm) AS avg_width FROM Paintings WHERE medium = 'oil' AND location = 'Gallery 241'
SELECT AVG(height_mm) AS avg_height, AVG(width_mm) AS avg_width FROM Paintings WHERE medium = 'oil' AND location = 'Gallery 241'
SELECT MAX(height_mm) AS max_height, paintingID AS max_id FROM paintings WHERE year < 1900
SELECT height_mm, paintingID FROM Paintings WHERE year < 1900 ORDER BY height_mm DESC LIMIT 1
SELECT year, MAX(height_mm) AS max_height, MAX(width_mm) AS max_width FROM Paintings GROUP BY year ORDER BY year
SELECT year, MAX(height_mm) AS max_height, MAX(width_mm) AS max_width FROM Paintings GROUP BY year ORDER BY year
SELECT a.fname, a.lname, AVG(p.height_mm) AS avg_height, AVG(p.width_mm) AS avg_width FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname, a.lname ORDER BY a.fname, a.lname
SELECT a.fname, a.lname, AVG(p.height_mm) AS avg_height, AVG(p.width_mm) AS avg_width FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname, a.lname ORDER BY a.fname, a.lname
SELECT a.fname, COUNT(*) AS work_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname HAVING COUNT(*) >= 2
SELECT a.fname, COUNT(p.paintingID) AS work_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID GROUP BY a.artistID, a.fname HAVING COUNT(p.paintingID) >= 2
SELECT a.deathYear FROM Artists a WHERE a.artistID IN ( SELECT p.painterID FROM Paintings p GROUP BY p.painterID HAVING COUNT(*) <= 3 )
SELECT a.fname, a.lname, a.deathYear FROM Artists a WHERE a.artistID NOT IN ( SELECT p.painterID FROM Paintings p GROUP BY p.painterID HAVING COUNT(*) >= 4 )
SELECT a.deathYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID, a.deathYear ORDER BY COUNT(s.sculptureID) ASC LIMIT 1
SELECT a.deathYear FROM Artists a JOIN Sculptures s ON a.artistID = s.sculptorID GROUP BY a.artistID, a.deathYear ORDER BY COUNT(s.sculptureID) ASC LIMIT 1
SELECT paintingID, height_mm FROM Paintings WHERE location = 'Gallery 240' ORDER BY width_mm DESC LIMIT 1
SELECT height_mm, paintingID FROM Paintings WHERE location = 'Gallery 240' ORDER BY width_mm DESC LIMIT 1
SELECT paintingID FROM paintings WHERE year < (SELECT MIN(year) FROM paintings WHERE location = 'Gallery 240')
SELECT paintingID FROM Paintings WHERE year < (SELECT MIN(year) FROM Paintings WHERE location = 'Gallery 240')
SELECT paintingID FROM paintings WHERE height_mm > (SELECT MIN(height_mm) FROM paintings WHERE year > 1900)
SELECT paintingID FROM paintings WHERE height_mm > (SELECT MAX(height_mm) FROM paintings WHERE year > 1900)
SELECT a.fname, a.lname, COUNT(*) AS painting_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' GROUP BY a.artistID, a.fname, a.lname ORDER BY painting_count DESC LIMIT 3
SELECT a.fname, a.lname, COUNT(*) AS painting_count FROM Artists a JOIN Paintings p ON a.artistID = p.painterID WHERE p.medium = 'oil' GROUP BY a.artistID, a.fname, a.lname ORDER BY painting_count DESC LIMIT 1
SELECT paintingID, location, title FROM Paintings WHERE medium = 'oil' ORDER BY year
SELECT paintingID, location, title FROM Paintings WHERE medium = 'oil' ORDER BY year
SELECT year, location, title FROM paintings WHERE height_mm > 1000 ORDER BY title
SELECT p.year, p.location, a.fname || ' ' || a.lname AS artist_name FROM paintings p JOIN artists a ON a.artistID = p.painterID WHERE p.height_mm > 1000 ORDER BY p.title
SELECT fname, lname FROM Artists WHERE artistID IN (SELECT painterID FROM Paintings) AND artistID NOT IN (SELECT sculptorID FROM Sculptures)
SELECT fname, lname FROM Artists WHERE artistID IN (SELECT painterID FROM Paintings) AND artistID NOT IN (SELECT sculptorID FROM Sculptures)
SELECT location FROM Paintings WHERE year < 1885 AND location NOT IN ( SELECT location FROM Paintings WHERE mediumOn = 'canvas' )
SELECT location FROM paintings WHERE year < 1885 AND mediumOn != 'canvas'
SELECT COUNT(*) AS race_count FROM race
SELECT COUNT(*) AS race_count FROM race
SELECT Winning_driver, Winning_team FROM race ORDER BY Winning_team ASC
SELECT Winning_driver, Winning_team FROM race ORDER BY Winning_team
SELECT Winning_driver FROM race WHERE Pole_Position != 'Junior Strous'
SELECT Winning_driver FROM race WHERE Winning_driver != 'Junior Strous'
SELECT Constructor FROM driver ORDER BY Age ASC
SELECT DISTINCT Constructor FROM driver ORDER BY Age ASC
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT DISTINCT Entrant FROM driver WHERE Age >= 20
SELECT MAX(Age) AS max_age, MIN(Age) AS min_age FROM driver
SELECT MAX(age) AS max_age, MIN(age) AS min_age FROM driver
SELECT COUNT(DISTINCT Engine) AS engine_count FROM driver WHERE Age > 30 OR Age < 20
SELECT COUNT(DISTINCT Engine) AS engine_count FROM driver WHERE Age > 30 OR Age < 20
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT Driver_Name FROM driver ORDER BY Driver_Name DESC
SELECT d.Driver_Name, r.Race_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID
SELECT d.Driver_Name, r.Race_Name FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID
SELECT d.Driver_Name, COUNT(r.Driver_ID) AS race_count FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name
SELECT d.Driver_Name, COUNT(r.Driver_ID) AS race_count FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name
SELECT d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Age ORDER BY COUNT(r.Race_Name) DESC LIMIT 1
SELECT d.Age AS driver_age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Age ORDER BY COUNT(r.Race_Name) DESC LIMIT 1
SELECT d.Driver_Name, d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name, d.Age HAVING COUNT(r.Race_Name) >= 2
SELECT d.Driver_Name, d.Age FROM driver d JOIN race r ON d.Driver_ID = r.Driver_ID GROUP BY d.Driver_ID, d.Driver_Name, d.Age HAVING COUNT(r.Race_Name) >= 2
SELECT DISTINCT r.Race_Name FROM race r JOIN driver d ON d.Driver_ID = r.Driver_ID WHERE d.Age >= 26
SELECT r.Race_Name FROM race r JOIN driver d ON d.Driver_ID = r.Driver_ID WHERE d.Age >= 26
SELECT Driver_Name FROM driver WHERE Constructor != 'Bugatti'
SELECT Driver_Name FROM driver WHERE Constructor != 'Bugatti'
SELECT Constructor, COUNT(*) AS driver_count FROM driver GROUP BY Constructor
SELECT Constructor, COUNT(*) AS driver_count FROM driver GROUP BY Constructor
SELECT Engine AS engine_type, COUNT(*) AS engine_count FROM driver GROUP BY Engine ORDER BY engine_count DESC LIMIT 1
SELECT Engine AS engine_type, COUNT(*) AS engine_count FROM driver GROUP BY Engine ORDER BY engine_count DESC LIMIT 1
SELECT Engine AS engine_type FROM driver GROUP BY Engine HAVING COUNT(*) >= 2
SELECT Engine AS engine_type FROM driver GROUP BY Engine HAVING COUNT(*) >= 2
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race)
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race)
SELECT Constructor FROM driver WHERE Age < 20 INTERSECT SELECT Constructor FROM driver WHERE Age > 30
SELECT Constructor FROM driver WHERE Age < 20 INTERSECT SELECT Constructor FROM driver WHERE Age > 30
SELECT Winning_team AS team_name, COUNT(*) AS win_count FROM race GROUP BY Winning_team HAVING win_count > 1
SELECT Winning_team AS team, COUNT(*) AS race_count FROM race GROUP BY Winning_team HAVING race_count > 1
SELECT d.Driver_Name FROM driver d WHERE d.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'James Hinchcliffe' ) AND d.Driver_ID IN ( SELECT r.Driver_ID FROM race r WHERE r.Pole_Position = 'Carl Skerlong' )
SELECT Driver_Name FROM driver WHERE Driver_ID IN ( SELECT Driver_ID FROM race WHERE Pole_Position = 'James Hinchcliffe' ) AND Driver_ID IN ( SELECT Driver_ID FROM race WHERE Pole_Position = 'Carl Skerlong' )
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race WHERE Pole_Position = 'James Hinchcliffe')
SELECT Driver_Name FROM driver WHERE Driver_ID NOT IN (SELECT Driver_ID FROM race WHERE Pole_Position = 'James Hinchcliffe')
SELECT COUNT(*) AS language_count FROM languages
SELECT COUNT(*) AS language_count FROM languages
SELECT name FROM languages ORDER BY name ASC
SELECT name FROM languages ORDER BY name
SELECT name FROM languages WHERE name LIKE '%ish%'
SELECT name FROM languages WHERE name LIKE '%ish%'
SELECT name FROM countries ORDER BY overall_score DESC
SELECT name FROM countries ORDER BY overall_score DESC
SELECT AVG(justice_score) AS average_justice_score FROM countries
SELECT AVG(justice_score) AS average_justice_score FROM countries
SELECT MAX(health_score) AS max_health_score, MIN(health_score) AS min_health_score FROM countries WHERE name != 'Norway'
SELECT MAX(health_score) AS max_health_score, MIN(health_score) AS min_health_score FROM countries WHERE name != 'Norway'
SELECT COUNT(DISTINCT language_id) AS language_count FROM official_languages
SELECT COUNT(DISTINCT language_id) AS language_count FROM official_languages
SELECT name FROM countries ORDER BY education_score DESC
SELECT name FROM countries ORDER BY education_score DESC
SELECT name FROM countries ORDER BY politics_score DESC LIMIT 1
SELECT name FROM countries ORDER BY politics_score DESC LIMIT 1
SELECT c.name AS country, l.name AS language FROM countries c JOIN official_languages ol ON ol.country_id = c.id JOIN languages l ON l.id = ol.language_id
SELECT c.name AS country, l.name AS language FROM countries c JOIN official_languages ol ON ol.country_id = c.id JOIN languages l ON l.id = ol.language_id
SELECT l.name AS language, COUNT(ol.country_id) AS country_count FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name
SELECT l.name AS language, COUNT(ol.country_id) AS country_count FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name
SELECT l.name AS language FROM languages l JOIN official_languages ol ON ol.language_id = l.id GROUP BY l.id, l.name ORDER BY COUNT(ol.country_id) DESC LIMIT 1
SELECT l.name AS language FROM languages l JOIN official_languages ol ON ol.language_id = l.id GROUP BY l.id, l.name ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.name AS language FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name HAVING COUNT(ol.country_id) >= 2
SELECT l.name AS language FROM languages l JOIN official_languages ol ON l.id = ol.language_id GROUP BY l.id, l.name HAVING COUNT(ol.country_id) >= 2
SELECT AVG(c.overall_score) AS average_overall_score FROM countries c JOIN official_languages ol ON ol.country_id = c.id JOIN languages l ON l.id = ol.language_id WHERE l.name = 'English'
SELECT AVG(c.overall_score) AS average_overall_score FROM countries c JOIN official_languages ol ON ol.country_id = c.id JOIN languages l ON l.id = ol.language_id WHERE l.name = 'English'
SELECT l.name AS language FROM languages l JOIN official_languages ol ON ol.language_id = l.id GROUP BY l.id, l.name ORDER BY COUNT(*) DESC LIMIT 3
SELECT l.name AS language_name FROM languages l JOIN official_languages ol ON ol.language_id = l.id GROUP BY l.id, l.name ORDER BY COUNT(ol.country_id) DESC LIMIT 3
SELECT l.name AS language, AVG(c.overall_score) AS avg_overall_score FROM languages l JOIN official_languages ol ON ol.language_id = l.id JOIN countries c ON c.id = ol.country_id GROUP BY l.id, l.name ORDER BY avg_overall_score DESC
SELECT l.name AS language_name, AVG(c.overall_score) AS avg_overall_score FROM languages l JOIN official_languages ol ON ol.language_id = l.id JOIN countries c ON c.id = ol.country_id GROUP BY l.id, l.name ORDER BY avg_overall_score DESC
SELECT c.name AS country_name FROM countries c JOIN official_languages ol ON ol.country_id = c.id GROUP BY c.id, c.name ORDER BY COUNT(ol.language_id) DESC LIMIT 1
SELECT c.name AS country_name, COUNT(ol.language_id) AS language_count FROM countries c JOIN official_languages ol ON ol.country_id = c.id GROUP BY c.id, c.name ORDER BY language_count DESC LIMIT 1
SELECT name FROM languages WHERE id NOT IN (SELECT language_id FROM official_languages)
SELECT name FROM languages WHERE id NOT IN (SELECT language_id FROM official_languages)
SELECT name FROM countries WHERE id NOT IN (SELECT country_id FROM official_languages)
SELECT name FROM countries WHERE id NOT IN (SELECT country_id FROM official_languages)
SELECT l.name FROM languages l JOIN official_languages ol ON ol.language_id = l.id JOIN countries c ON c.id = ol.country_id WHERE c.overall_score > 95 INTERSECT SELECT l.name FROM languages l JOIN official_languages ol ON ol.language_id = l.id JOIN countries c ON c.id = ol.country_id WHERE c.overall_score < 90
SELECT l.name FROM languages l JOIN official_languages ol ON ol.language_id = l.id JOIN countries c ON c.id = ol.country_id WHERE c.overall_score > 95 INTERSECT SELECT l.name FROM languages l JOIN official_languages ol ON ol.language_id = l.id JOIN countries c ON c.id = ol.country_id WHERE c.overall_score < 90
SELECT DISTINCT country, town_city FROM Addresses
SELECT line_1_number_building, line_2_number_street, line_3_area_locality, town_city, zip_postcode, county_state_province, country FROM Addresses
SELECT DISTINCT a.county_state_province AS state FROM addresses a JOIN properties p ON a.address_id = p.property_address_id
SELECT DISTINCT a.county_state_province AS state_province FROM properties p JOIN addresses a ON p.property_address_id = a.address_id
SELECT feature_description FROM Features WHERE feature_name = 'rooftop'
SELECT feature_description FROM Features WHERE feature_name = 'rooftop'
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id, f.feature_name, f.feature_description ORDER BY COUNT(*) DESC LIMIT 1
SELECT f.feature_name, f.feature_description FROM Features f JOIN Property_Features pf ON f.feature_id = pf.feature_id GROUP BY f.feature_id, f.feature_name, f.feature_description ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(room_count) AS min_room_count FROM Properties
SELECT MIN(room_count) AS lowest_room_count FROM Rooms r JOIN Properties p ON r.property_id = p.property_id
SELECT COUNT(*) AS property_count FROM Properties WHERE parking_lots = '1' OR garage_yn = '1'
SELECT COUNT(*) AS property_count FROM Properties WHERE parking_lots = '1' OR garage_yn = '1'
SELECT DISTINCT age_category_code FROM users WHERE other_user_details LIKE '%Mother%'
SELECT DISTINCT u.age_category_code FROM users u JOIN Ref_User_Categories ruc ON u.user_category_code = ruc.user_category_code WHERE ruc.user_category_description LIKE '%Mother%'
SELECT u.first_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id, u.first_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT u.first_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id GROUP BY u.user_id, u.first_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(room_count) AS avg_room_count FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'garden'
SELECT AVG(room_count) AS avg_room_count FROM Properties p JOIN Property_Features pf ON p.property_id = pf.property_id JOIN Features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'garden'
SELECT DISTINCT a.town_city FROM addresses a JOIN properties p ON a.address_id = p.property_address_id JOIN property_features pf ON p.property_id = pf.property_id JOIN features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'swimming pool'
SELECT DISTINCT a.town_city FROM addresses a JOIN properties p ON a.address_id = p.property_address_id JOIN property_features pf ON p.property_id = pf.property_id JOIN features f ON pf.feature_id = f.feature_id WHERE f.feature_name = 'swimming pool'
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT property_id, vendor_requested_price FROM Properties ORDER BY vendor_requested_price ASC LIMIT 1
SELECT AVG(room_count) AS average_room_count FROM Properties
SELECT AVG(room_count) AS average_room_count FROM Properties
SELECT COUNT(DISTINCT room_size) AS room_size_count FROM Rooms
SELECT COUNT(DISTINCT room_size) AS room_size_count FROM Rooms
SELECT u.user_id, u.first_name, u.last_name, s.search_string FROM Users u JOIN User_Searches s ON u.user_id = s.user_id GROUP BY u.user_id, u.first_name, u.last_name, s.search_string HAVING COUNT(s.search_seq) >= 2
SELECT user_id, GROUP_CONCAT(search_seq) AS search_sequences FROM User_Searches GROUP BY user_id HAVING COUNT(*) >= 2
SELECT MAX(search_datetime) AS latest_search_time FROM User_Searches
SELECT MAX(search_datetime) AS most_recent_search FROM User_Searches
SELECT search_datetime AS time, search_string AS content FROM User_Searches ORDER BY content DESC
SELECT search_string, search_datetime FROM User_Searches ORDER BY search_string DESC
SELECT DISTINCT a.zip_postcode FROM Addresses a JOIN Properties p ON a.address_id = p.property_address_id WHERE p.owner_user_id NOT IN ( SELECT owner_user_id FROM Properties GROUP BY owner_user_id HAVING COUNT(*) <= 2 )
SELECT DISTINCT a.zip_postcode FROM Addresses a JOIN Properties p ON a.address_id = p.property_address_id WHERE p.owner_user_id NOT IN ( SELECT owner_user_id FROM Properties GROUP BY owner_user_id HAVING COUNT(*) <= 2 )
SELECT u.user_category_code, u.user_id FROM Users u JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id, u.user_category_code HAVING COUNT(us.search_seq) = 1
SELECT user_id, age_category_code, user_category_code FROM Users WHERE user_id IN ( SELECT user_id FROM User_Searches GROUP BY user_id HAVING COUNT(*) = 1 )
SELECT u.age_category_code FROM Users u JOIN User_Searches us ON u.user_id = us.user_id ORDER BY us.search_datetime ASC LIMIT 1
SELECT u.age_category_code FROM Users u JOIN User_Searches us ON u.user_id = us.user_id ORDER BY us.search_datetime ASC LIMIT 1
SELECT login_name FROM users WHERE user_category_code = 'Senior Citizen' ORDER BY first_name
SELECT login_name FROM users WHERE user_category_code = 'Senior Citizen' ORDER BY first_name
SELECT COUNT(*) AS total_searches FROM User_Searches WHERE user_id IN (SELECT user_id FROM Users WHERE is_buyer = '1')
SELECT COUNT(*) AS search_count FROM User_Searches us JOIN Users u ON u.user_id = us.user_id WHERE u.is_buyer = '1'
SELECT date_registered AS registration_date FROM users WHERE login_name = 'ratione'
SELECT date_registered FROM users WHERE login_name = 'ratione'
SELECT first_name, middle_name, last_name, login_name FROM Users WHERE is_seller = '1'
SELECT first_name, middle_name, last_name, login_name FROM Users WHERE is_seller = '1'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Addresses a JOIN Users u ON u.user_address_id = a.address_id WHERE u.age_category_code = '18-25'
SELECT a.line_1_number_building, a.line_2_number_street, a.town_city FROM Addresses a JOIN Users u ON u.user_address_id = a.address_id WHERE u.age_category_code = '18-25'
SELECT COUNT(*) AS property_count FROM (SELECT property_id FROM Property_Features GROUP BY property_id HAVING COUNT(*) >= 2)
SELECT COUNT(*) AS property_count FROM Property_Features GROUP BY property_id HAVING COUNT(*) >= 2
SELECT property_id, COUNT(*) AS photo_count FROM Property_Photos GROUP BY property_id
SELECT property_id, COUNT(*) AS photo_count FROM Property_Photos GROUP BY property_id
SELECT u.user_id, COUNT(DISTINCT p.property_id) AS photo_count FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY u.user_id
SELECT p.owner_user_id, COUNT(pp.property_id) AS photo_count FROM Properties p JOIN Property_Photos pp ON p.property_id = pp.property_id GROUP BY p.owner_user_id
SELECT SUM(p.price_max) AS total_max_price FROM Properties p JOIN User_Property_History uph ON p.property_id = uph.property_id JOIN Users u ON uph.user_id = u.user_id WHERE u.user_category_code IN ('Single Mother', 'Student')
SELECT SUM(p.vendor_requested_price) AS total_max_price FROM Properties p JOIN User_Property_History uph ON p.property_id = uph.property_id JOIN Users u ON uph.user_id = u.user_id WHERE u.user_category_code IN ('Single Mother', 'Student')
SELECT u.datestamp, p.property_name FROM User_Property_History u JOIN Properties p ON u.property_id = p.property_id ORDER BY u.datestamp
SELECT uh.datestamp, p.property_name FROM User_Property_History uh JOIN Properties p ON uh.property_id = p.property_id ORDER BY uh.datestamp
SELECT property_type_description, property_type_code FROM Ref_Property_Types WHERE property_type_code = ( SELECT property_type_code FROM Properties GROUP BY property_type_code ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT pt.property_type_description, COUNT(*) AS property_count FROM Properties p JOIN Ref_Property_Types pt ON pt.property_type_code = p.property_type_code GROUP BY pt.property_type_description ORDER BY property_count DESC LIMIT 1
SELECT age_category_description FROM Ref_Age_Categories WHERE age_category_code = 'Over 60'
SELECT age_category_description FROM Ref_Age_Categories WHERE age_category_code = 'Over 60'
SELECT room_size, COUNT(*) AS room_count FROM Rooms GROUP BY room_size
SELECT room_size, COUNT(*) AS room_count FROM Rooms GROUP BY room_size
SELECT a.country FROM Addresses a JOIN Users u ON u.user_address_id = a.address_id WHERE u.first_name = 'Robbie'
SELECT a.country FROM Addresses a JOIN Users u ON u.user_address_id = a.address_id WHERE u.first_name = 'Robbie'
SELECT u.first_name, u.middle_name, u.last_name FROM Users u JOIN Addresses a ON u.user_address_id = a.address_id JOIN Properties p ON a.address_id = p.property_address_id WHERE u.user_id = p.owner_user_id
SELECT u.first_name, u.middle_name, u.last_name FROM Users u JOIN Properties p ON u.user_id = p.owner_user_id
SELECT DISTINCT us.search_string FROM Users u JOIN User_Searches us ON u.user_id = us.user_id LEFT JOIN User_Property_History uph ON u.user_id = uph.user_id WHERE uph.property_id IS NULL
SELECT DISTINCT u.search_string FROM User_Searches u LEFT JOIN User_Property_History uph ON u.user_id = uph.user_id WHERE uph.user_id IS NULL
SELECT u.last_name, u.user_id FROM Users u JOIN User_Property_History uph ON u.user_id = uph.user_id JOIN User_Searches us ON u.user_id = us.user_id GROUP BY u.user_id, u.last_name HAVING COUNT(uph.property_id) >= 2 AND COUNT(us.search_seq) <= 2
SELECT u.last_name, u.user_id FROM Users u JOIN User_Searches us ON u.user_id = us.user_id JOIN User_Property_History uph ON u.user_id = uph.user_id GROUP BY u.user_id, u.last_name HAVING COUNT(us.search_seq) <= 2 AND COUNT(uph.property_id) >= 2
SELECT COUNT(*) AS bike_count FROM bike WHERE weight > 780
SELECT product_name, weight FROM bike ORDER BY price ASC
SELECT heat, name, nation FROM cyclist
SELECT MAX(weight) AS max_weight, MIN(weight) AS min_weight FROM bike
SELECT AVG(price) AS average_price FROM bike WHERE material = 'Carbon CC'
SELECT name, result FROM cyclist WHERE nation != 'Russia'
SELECT DISTINCT b.id, b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id WHERE cob.purchase_year > 2015
SELECT b.id, b.product_name FROM bike b JOIN cyclists_own_bikes cob ON b.id = cob.bike_id GROUP BY b.id, b.product_name HAVING COUNT(cob.cyclist_id) >= 4
SELECT c.id, c.name FROM cyclist c JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id, c.name ORDER BY COUNT(cob.bike_id) DESC LIMIT 1
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON cob.bike_id = b.id JOIN cyclist c ON c.id = cob.cyclist_id WHERE c.nation IN ('Russia', 'Great Britain')
SELECT COUNT(DISTINCT heat) AS heat_levels FROM cyclist
SELECT COUNT(*) AS cyclist_count FROM cyclist WHERE id NOT IN (SELECT cyclist_id FROM cyclists_own_bikes WHERE purchase_year > 2015)
SELECT DISTINCT b.product_name FROM bike b JOIN cyclists_own_bikes cob ON cob.bike_id = b.id JOIN cyclist c ON c.id = cob.cyclist_id WHERE c.result < '4:21.558'
SELECT b.product_name, b.price FROM bike b JOIN cyclists_own_bikes cob ON cob.bike_id = b.id JOIN cyclist c ON c.id = cob.cyclist_id WHERE c.name = 'Bradley Wiggins' INTERSECT SELECT b.product_name, b.price FROM bike b JOIN cyclists_own_bikes cob ON cob.bike_id = b.id JOIN cyclist c ON c.id = cob.cyclist_id WHERE c.name = 'Antonio Tauler'
SELECT name, nation, result FROM cyclist WHERE id NOT IN (SELECT cyclist_id FROM cyclists_own_bikes WHERE bike_id = 6)
SELECT product_name FROM bike WHERE material LIKE '%fiber%'
SELECT c.id AS cyclist_id, COUNT(cob.bike_id) AS bike_count FROM cyclist c LEFT JOIN cyclists_own_bikes cob ON c.id = cob.cyclist_id GROUP BY c.id ORDER BY c.id
SELECT Food, Flavor FROM goods WHERE Food = 'Cake' ORDER BY Price DESC LIMIT 1
SELECT Id, Flavor FROM goods WHERE Food = 'Cake' ORDER BY Price DESC LIMIT 1
SELECT Food, Flavor FROM goods WHERE Food = 'Cookie' ORDER BY Price ASC LIMIT 1
SELECT Id, Flavor FROM goods WHERE Food = 'Cookie' ORDER BY Price ASC LIMIT 1
SELECT Id FROM goods WHERE Flavor = 'Apple'
SELECT Id FROM goods WHERE Flavor = 'Apple'
SELECT Id FROM goods WHERE Price < 3
SELECT Id FROM goods WHERE Price < 3
SELECT DISTINCT r.CustomerId FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'Lemon' AND g.Food = 'Cake'
SELECT DISTINCT r.CustomerId FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'Lemon' AND g.Food = 'Cake'
SELECT g.Food, COUNT(DISTINCT r.CustomerId) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber GROUP BY g.Food
SELECT g.Food, COUNT(DISTINCT r.CustomerId) AS customer_count FROM goods g JOIN items i ON g.Id = i.Item JOIN receipts r ON i.Receipt = r.ReceiptNumber GROUP BY g.Food
SELECT c.Id AS customer_id FROM customers c JOIN receipts r ON c.Id = r.CustomerId WHERE r.Date LIKE '%2007' GROUP BY c.Id HAVING COUNT(r.ReceiptNumber) >= 15
SELECT CustomerId FROM receipts GROUP BY CustomerId HAVING COUNT(*) >= 15
SELECT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.LastName HAVING COUNT(r.ReceiptNumber) > 10
SELECT c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.LastName HAVING COUNT(r.ReceiptNumber) > 10
SELECT COUNT(*) AS cake_count FROM goods WHERE Food = 'Cake'
SELECT COUNT(*) AS cake_count FROM goods WHERE Food = 'Cake'
SELECT DISTINCT Flavor FROM goods WHERE Food = 'Croissant'
SELECT DISTINCT Flavor FROM goods WHERE Food = 'Croissant'
SELECT DISTINCT Item FROM items WHERE Receipt = (SELECT ReceiptNumber FROM receipts WHERE CustomerId = 15)
SELECT DISTINCT Item FROM items WHERE Receipt = (SELECT ReceiptNumber FROM receipts WHERE CustomerId = 15)
SELECT Food, AVG(Price) AS avg_price, MAX(Price) AS max_price, MIN(Price) AS min_price FROM goods GROUP BY Food
SELECT Food, AVG(Price) AS avg_price, MIN(Price) AS min_price, MAX(Price) AS max_price FROM goods GROUP BY Food
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'Cake' INTERSECT SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'Cookie'
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'Cake' INTERSECT SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Food = 'Cookie'
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id JOIN customers c ON r.CustomerId = c.Id WHERE c.LastName = 'LOGAN' AND g.Food = 'Croissant'
SELECT r.ReceiptNumber FROM receipts r JOIN customers c ON c.Id = r.CustomerId JOIN items i ON i.Receipt = r.ReceiptNumber JOIN goods g ON g.Id = i.Item WHERE c.LastName = 'LOGAN' AND g.Food = 'Croissant'
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price = (SELECT MAX(Price) FROM goods)
SELECT r.ReceiptNumber, r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price = (SELECT MAX(Price) FROM goods)
SELECT Item FROM items GROUP BY Item ORDER BY COUNT(*) ASC LIMIT 1
SELECT Item FROM items GROUP BY Item ORDER BY COUNT(*) ASC LIMIT 1
SELECT Food, COUNT(*) AS count FROM goods GROUP BY Food
SELECT Food, COUNT(*) AS FoodCount FROM goods GROUP BY Food
SELECT Food, AVG(Price) AS average_price FROM goods GROUP BY Food
SELECT Food, AVG(Price) AS average_price FROM goods GROUP BY Food
SELECT Id FROM goods WHERE Flavor = 'Apricot' AND Price < 5
SELECT Id FROM goods WHERE Flavor = 'Apricot' AND Price < 5
SELECT Flavor FROM goods WHERE Food = 'Cake' AND Price > 10.00
SELECT Flavor FROM goods WHERE Food = 'Cake' AND Price > 10
SELECT DISTINCT Id, Price FROM goods WHERE Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT Id, Price FROM goods WHERE Price < (SELECT AVG(Price) FROM goods)
SELECT DISTINCT Id FROM goods WHERE Price < (SELECT MIN(Price) FROM goods WHERE Food = 'Tart')
SELECT DISTINCT Id FROM goods WHERE Price < (SELECT MIN(Price) FROM goods WHERE Food = 'Tart')
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 13
SELECT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 15
SELECT r.Date FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 15
SELECT Id FROM goods WHERE Id LIKE '%APP%'
SELECT Id FROM goods WHERE Id LIKE '%APP%'
SELECT Food, Price FROM goods WHERE Id LIKE '%70%'
SELECT Id, Price FROM goods WHERE Id LIKE '%70%'
SELECT LastName FROM customers ORDER BY LastName
SELECT LastName FROM customers ORDER BY LastName
SELECT Id FROM goods ORDER BY Id
SELECT DISTINCT Id FROM goods ORDER BY Id
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE (g.Flavor = 'Apple' AND g.Food = 'Pie') OR r.CustomerId = 12
SELECT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE (g.Flavor = 'Apple' AND g.Food = 'Pie') OR r.CustomerId = 12
SELECT ReceiptNumber, Date AS latest_date FROM receipts ORDER BY Date DESC LIMIT 1
SELECT ReceiptNumber, Date FROM receipts ORDER BY Date DESC LIMIT 1
SELECT r.ReceiptNumber, r.Date, g.Flavor, g.Price FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE r.Date = (SELECT MIN(Date) FROM receipts) OR g.Price > 10
SELECT DISTINCT r.ReceiptNumber FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Price > 10 OR r.Date = (SELECT MIN(Date) FROM receipts)
SELECT Id FROM goods WHERE Food IN ('Cookie', 'Cake') AND Price BETWEEN 3 AND 7
SELECT Id FROM goods WHERE Food IN ('Cookie', 'Cake') AND Price BETWEEN 3 AND 7
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId ORDER BY r.Date ASC LIMIT 1
SELECT AVG(Price) AS average_price FROM goods WHERE Flavor IN ('Blackberry', 'Blueberry')
SELECT AVG(Price) AS average_price FROM goods WHERE Flavor IN ('Blackberry', 'Blueberry')
SELECT MIN(Price) AS cheapest_price FROM goods WHERE Flavor = 'Cheese'
SELECT Food, Price FROM goods WHERE Flavor = 'Cheese' ORDER BY Price ASC LIMIT 1
SELECT flavor, MIN(price) AS min_price, MAX(price) AS max_price, AVG(price) AS avg_price FROM goods GROUP BY flavor ORDER BY flavor
SELECT Flavor, MAX(Price) AS max_price, MIN(Price) AS min_price, AVG(Price) AS avg_price FROM goods GROUP BY Flavor ORDER BY Flavor
SELECT Food, MIN(Price) AS min_price, MAX(Price) AS max_price FROM goods GROUP BY Food ORDER BY Food
SELECT MIN(price) AS min_price, MAX(price) AS max_price, food FROM goods ORDER BY food
SELECT Date AS receipt_date, COUNT(*) AS receipt_count FROM receipts GROUP BY Date ORDER BY receipt_count DESC LIMIT 3
SELECT Date AS receipt_date, COUNT(*) AS receipt_count FROM receipts GROUP BY Date ORDER BY receipt_count DESC LIMIT 3
SELECT c.FirstName, c.LastName, COUNT(r.ReceiptNumber) AS shopping_count FROM customers c JOIN receipts r ON c.Id = r.CustomerId GROUP BY c.Id, c.FirstName, c.LastName ORDER BY shopping_count DESC LIMIT 1
SELECT r.CustomerId, COUNT(*) AS purchase_count FROM receipts r GROUP BY r.CustomerId ORDER BY purchase_count DESC LIMIT 1
SELECT Date, COUNT(DISTINCT CustomerId) AS customer_count FROM receipts GROUP BY Date ORDER BY Date
SELECT Date, COUNT(CustomerId) AS customer_count FROM receipts GROUP BY Date
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'Apple' AND g.Food = 'Tart'
SELECT c.FirstName, c.LastName FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id WHERE g.Flavor = 'Apple' AND g.Food = 'Tart'
SELECT Id FROM goods WHERE Food = 'Cookie' AND Price < (SELECT MIN(Price) FROM goods WHERE Food = 'Croissant')
SELECT Id FROM goods WHERE Price < (SELECT MIN(Price) FROM goods WHERE Food = 'Croissant')
SELECT Id FROM goods WHERE Food = 'Cake' AND Price >= (SELECT AVG(Price) FROM goods WHERE Food = 'Tart')
SELECT Id FROM goods WHERE Food = 'Cake' AND Price >= (SELECT AVG(Price) FROM goods WHERE Food = 'Tart')
SELECT Id FROM goods WHERE Price > 2 * (SELECT AVG(Price) FROM goods)
SELECT Id FROM goods WHERE Price > 2 * (SELECT AVG(Price) FROM goods)
SELECT Id, Flavor, Food FROM goods ORDER BY Price
SELECT Id, Flavor, Food FROM goods ORDER BY Price
SELECT g.Id, g.Flavor FROM goods g JOIN items i ON g.Id = i.Item WHERE g.Food = 'Cake' ORDER BY g.Flavor
SELECT Id, Flavor FROM goods WHERE Food = 'Cake' ORDER BY Flavor
SELECT i.Item FROM items i JOIN goods g ON g.Id = i.Item WHERE g.Flavor = 'Chocolate' AND i.Item NOT IN ( SELECT i2.Item FROM items i2 JOIN goods g2 ON g2.Id = i2.Item WHERE g2.Flavor = 'Chocolate' GROUP BY i2.Item HAVING COUNT(*) > 10 )
SELECT 'no query'
SELECT Flavor FROM goods WHERE Food = 'Cake' AND Flavor NOT IN (SELECT Flavor FROM goods WHERE Food = 'Tart')
SELECT Flavor FROM goods WHERE Food = 'Cake' AND Id NOT IN (SELECT Id FROM goods WHERE Food = 'Tart')
SELECT g.Flavor, g.Food, COUNT(*) AS TotalSold FROM goods g JOIN items i ON g.Id = i.Item GROUP BY g.Flavor, g.Food ORDER BY TotalSold DESC LIMIT 3
SELECT i.Item, COUNT(*) AS purchase_count FROM items i GROUP BY i.Item ORDER BY purchase_count DESC LIMIT 3
SELECT c.Id AS customer_id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY c.Id HAVING SUM(g.Price) > 150
SELECT r.CustomerId AS customer_id FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY r.CustomerId HAVING SUM(g.Price) > 150
SELECT c.Id, g.Id AS good_id FROM customers c JOIN receipts r ON c.Id = r.CustomerId JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY c.Id, g.Id HAVING AVG(g.Price) > 5
SELECT 'no query'
SELECT r.Date, SUM(i.Ordinal * g.Price) AS total_revenue FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY r.Date HAVING total_revenue > 100
SELECT r.Date, SUM(g.Price * i.Ordinal) AS total_revenue FROM receipts r JOIN items i ON r.ReceiptNumber = i.Receipt JOIN goods g ON i.Item = g.Id GROUP BY r.Date HAVING total_revenue > 100
SELECT COUNT(*) AS driver_count FROM driver
SELECT COUNT(*) AS driver_count FROM driver
SELECT Make, COUNT(*) AS driver_count FROM driver WHERE Points > '150' GROUP BY Make
SELECT Make, COUNT(*) AS driver_count FROM driver WHERE Points > '150' GROUP BY Make
SELECT Make, AVG(Age) AS average_age FROM driver GROUP BY Make
SELECT AVG(Age) AS avg_age, Make FROM driver GROUP BY Make
SELECT AVG(Laps) AS average_laps FROM driver WHERE Age < 20
SELECT AVG(Laps) AS average_laps FROM driver WHERE Age < 20
SELECT Manager, Sponsor, Car_Owner FROM team ORDER BY Car_Owner
SELECT Team, Manager, Sponsor, Car_Owner FROM team ORDER BY Car_Owner
SELECT Make FROM team GROUP BY Make HAVING COUNT(*) > 1
SELECT Make FROM team GROUP BY Make HAVING COUNT(*) > 1
SELECT Make FROM team WHERE Car_Owner = 'Buddy Arrington'
SELECT Make FROM team WHERE Car_Owner = 'Buddy Arrington'
SELECT MAX(Points) AS max_points, MIN(Points) AS min_points FROM driver
SELECT MAX(Points) AS highest_points, MIN(Points) AS lowest_points FROM driver
SELECT COUNT(*) AS driver_count FROM driver WHERE Points < '150'
SELECT COUNT(*) AS driver_count FROM driver WHERE Points < '150'
SELECT Driver FROM driver ORDER BY Age ASC
SELECT Driver FROM driver ORDER BY Age ASC
SELECT Driver FROM driver ORDER BY Points DESC
SELECT Driver FROM driver ORDER BY Points DESC
SELECT d.Driver, c.Country FROM driver d JOIN country c ON d.Country = c.Country_Id
SELECT d.Driver, c.Country FROM driver d JOIN country c ON d.Country = c.Country_Id
SELECT MAX(d.Points) AS max_points FROM driver d JOIN country c ON c.Country_Id = d.Country WHERE c.Capital = 'Dublin'
SELECT MAX(d.Points) AS max_points FROM driver d JOIN country c ON c.Country_Id = d.Country WHERE c.Capital = 'Dublin'
SELECT AVG(d.Age) AS average_age FROM driver d JOIN country c ON c.Country_Id = d.Country WHERE c.Official_native_language = 'English'
SELECT AVG(d.Age) AS average_age FROM driver d JOIN country c ON c.Country_Id = d.Country WHERE c.Official_native_language = 'English'
SELECT DISTINCT c.Country FROM driver d JOIN country c ON c.Country_Id = d.Country WHERE d.Points > '150'
SELECT DISTINCT T2.Country FROM team_driver AS T1 JOIN driver AS T2 ON T1.Driver_ID = T2.Driver_ID WHERE T2.Points > '150'
SELECT c.Capital FROM country c JOIN driver d ON c.Country_Id = d.Country ORDER BY d.Points DESC LIMIT 1
SELECT c.Capital FROM driver d JOIN country c ON d.Country = c.Country_Id ORDER BY d.Points DESC LIMIT 1
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make
SELECT Make FROM driver GROUP BY Make ORDER BY COUNT(*) DESC LIMIT 1
SELECT Make, COUNT(*) AS driver_count FROM driver GROUP BY Make ORDER BY driver_count DESC LIMIT 1
SELECT Make FROM driver GROUP BY Make HAVING COUNT(*) >= 3
SELECT Make FROM driver GROUP BY Make HAVING COUNT(*) >= 3
SELECT Team FROM team WHERE Team_ID NOT IN (SELECT Team_ID FROM team_driver)
SELECT Team FROM team WHERE Team_ID NOT IN (SELECT Team_ID FROM team_driver)
SELECT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Make = 'Dodge' INTERSECT SELECT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Make = 'Chevrolet'
SELECT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Make = 'Dodge' INTERSECT SELECT c.Country FROM country c JOIN driver d ON c.Country_Id = d.Country WHERE d.Make = 'Chevrolet'
SELECT SUM(Points) AS total_points, AVG(Points) AS average_points FROM driver
SELECT SUM(Points) AS total_points, AVG(Points) AS average_points FROM driver
SELECT Country FROM country WHERE Country_Id NOT IN (SELECT Country FROM driver)
SELECT Country FROM country WHERE Country_Id NOT IN (SELECT Country FROM driver)
SELECT Manager, Sponsor FROM team WHERE Team_ID = (SELECT Team_ID FROM team_driver GROUP BY Team_ID ORDER BY COUNT(*) DESC LIMIT 1)
SELECT Manager, Sponsor FROM team WHERE Team_ID = (SELECT Team_ID FROM team_driver GROUP BY Team_ID ORDER BY COUNT(*) DESC LIMIT 1)
SELECT T.Manager, T.Car_Owner FROM team AS T JOIN team_driver AS TD ON T.Team_ID = TD.Team_ID GROUP BY T.Team_ID, T.Manager, T.Car_Owner HAVING COUNT(TD.Driver_ID) >= 2
SELECT t.Manager, t.Car_Owner FROM team t JOIN team_driver td ON t.Team_ID = td.Team_ID GROUP BY t.Team_ID, t.Manager, t.Car_Owner HAVING COUNT(td.Driver_ID) >= 2
SELECT COUNT(*) AS institution_count FROM institution
SELECT COUNT(*) AS institution_count FROM institution
SELECT Name FROM institution ORDER BY Name ASC
SELECT name FROM institution ORDER BY name
SELECT Name FROM institution ORDER BY Founded ASC
SELECT name FROM institution ORDER BY founded
SELECT city, province FROM institution
SELECT city, province FROM institution
SELECT MAX(enrollment) AS max_enrollment, MIN(enrollment) AS min_enrollment FROM institution
SELECT MAX(enrollment) AS max_enrollment, MIN(enrollment) AS min_enrollment FROM institution
SELECT DISTINCT affiliation FROM institution WHERE city != 'Vancouver'
SELECT DISTINCT affiliation FROM institution WHERE city != 'Vancouver'
SELECT stadium FROM institution ORDER BY capacity DESC
SELECT stadium FROM institution ORDER BY capacity DESC
SELECT stadium FROM institution ORDER BY enrollment DESC LIMIT 1
SELECT stadium FROM institution ORDER BY enrollment DESC LIMIT 1
SELECT institution.Name, Championship.Nickname FROM institution JOIN Championship ON institution.Institution_ID = Championship.Institution_ID
SELECT i.Name, c.Nickname FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT Nickname FROM institution AS i JOIN Championship AS c ON i.Institution_ID = c.Institution_ID ORDER BY Enrollment ASC LIMIT 1
SELECT Nickname FROM institution AS i JOIN Championship AS c ON i.Institution_ID = c.Institution_ID ORDER BY Enrollment ASC LIMIT 1
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID ORDER BY c.Number_of_Championships DESC
SELECT T2.Name FROM Championship AS T1 JOIN institution AS T2 ON T1.Institution_ID = T2.Institution_ID ORDER BY T1.Number_of_Championships DESC
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID
SELECT i.Name FROM institution i JOIN Championship c ON i.Institution_ID = c.Institution_ID WHERE c.Number_of_Championships > 0
SELECT SUM(c.Number_of_Championships) AS total_championships FROM Championship c JOIN institution i ON i.Institution_ID = c.Institution_ID WHERE i.Affiliation = 'Public'
SELECT SUM(Number_of_Championships) AS total_championships FROM Championship JOIN institution ON Championship.Institution_ID = institution.Institution_ID WHERE institution.Affiliation = 'Public'
SELECT affiliation, COUNT(*) AS institution_count FROM institution GROUP BY affiliation
SELECT affiliation, COUNT(*) AS institution_count FROM institution GROUP BY affiliation
SELECT affiliation FROM institution GROUP BY affiliation ORDER BY COUNT(*) DESC LIMIT 1
SELECT affiliation AS most_common_affiliation FROM institution GROUP BY affiliation ORDER BY COUNT(*) DESC LIMIT 1
SELECT founded AS year FROM institution GROUP BY founded HAVING COUNT(*) > 1
SELECT strftime('%Y', founded) AS year, COUNT(*) AS institution_count FROM institution GROUP BY year HAVING COUNT(*) > 1
SELECT Nickname FROM institution JOIN Championship ON institution.Institution_ID = Championship.Institution_ID ORDER BY Capacity DESC
SELECT Nickname FROM institution JOIN Championship ON institution.Institution_ID = Championship.Institution_ID ORDER BY Capacity DESC
SELECT SUM(enrollment) AS total_enrollment FROM institution WHERE city IN ('Vancouver', 'Calgary')
SELECT enrollment FROM institution WHERE city IN ('Vancouver', 'Calgary')
SELECT Province FROM institution WHERE Founded < 1920 INTERSECT SELECT Province FROM institution WHERE Founded > 1950
SELECT Province FROM institution WHERE Founded < 1920 INTERSECT SELECT Province FROM institution WHERE Founded > 1950
SELECT COUNT(DISTINCT Province) AS distinct_provinces FROM institution
SELECT COUNT(DISTINCT Province) AS province_count FROM institution
SELECT * FROM Warehouses
SELECT * FROM Warehouses
SELECT DISTINCT b.contents FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'New York'
SELECT DISTINCT b.contents FROM Boxes b JOIN Warehouses w ON w.code = b.warehouse WHERE w.location = 'New York'
SELECT Contents FROM Boxes WHERE Value > 150
SELECT Contents FROM Boxes WHERE Value > 150
SELECT w.code AS warehouse_code, AVG(b.value) AS average_value FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.code
SELECT w.location, AVG(b.value) AS average_value FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.location
SELECT AVG(value) AS average_value, SUM(value) AS total_value FROM boxes
SELECT AVG(value) AS average_value, SUM(value) AS total_value FROM boxes
SELECT AVG(capacity) AS avg_capacity, SUM(capacity) AS total_capacity FROM Warehouses
SELECT AVG(capacity) AS avg_capacity, SUM(capacity) AS total_capacity FROM Warehouses
SELECT Contents, AVG(Value) AS avg_value, MAX(Value) AS max_value FROM Boxes GROUP BY Contents
SELECT Contents, AVG(Value) AS avg_value, MAX(Value) AS max_value FROM Boxes GROUP BY Contents
SELECT Contents AS content, SUM(Value) AS total_value FROM Boxes GROUP BY Contents ORDER BY total_value DESC LIMIT 1
SELECT Contents FROM Boxes ORDER BY Value DESC LIMIT 1
SELECT AVG(Value) AS average_value FROM Boxes
SELECT AVG(Value) AS average_value FROM Boxes
SELECT DISTINCT Contents FROM Boxes
SELECT DISTINCT Contents AS different_contents FROM Boxes
SELECT COUNT(DISTINCT contents) AS distinct_contents_count FROM Boxes
SELECT COUNT(DISTINCT contents) AS content_count FROM Boxes
SELECT DISTINCT location FROM warehouses
SELECT DISTINCT location FROM warehouses
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT SUM(b.value) AS total_value FROM boxes b JOIN warehouses w ON b.warehouse = w.code WHERE w.location IN ('Chicago', 'New York')
SELECT SUM(b.Value) AS total_value FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location IN ('Chicago', 'New York')
SELECT DISTINCT Contents FROM Boxes WHERE Warehouse IN (SELECT Code FROM Warehouses WHERE Location IN ('Chicago', 'New York'))
SELECT b.Contents FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'Chicago' INTERSECT SELECT b.Contents FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'New York'
SELECT DISTINCT b.Contents FROM Boxes b WHERE b.Code NOT IN ( SELECT w.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'New York' )
SELECT Contents FROM Boxes WHERE Code NOT IN (SELECT B.Code FROM Boxes B JOIN Warehouses W ON B.Warehouse = W.Code WHERE W.Location = 'New York')
SELECT w.location FROM Warehouses w JOIN Boxes b ON w.code = b.Warehouse WHERE b.Contents = 'Rocks' AND w.code NOT IN ( SELECT Warehouse FROM Boxes WHERE Contents = 'Scissors' )
SELECT W.Location FROM Warehouses W JOIN Boxes B ON W.Code = B.Warehouse WHERE B.Contents = 'Rocks' AND B.Code NOT IN (SELECT Code FROM Boxes WHERE Contents = 'Scissors')
SELECT w.location FROM warehouses w JOIN boxes b ON w.code = b.warehouse WHERE b.contents IN ('Rocks', 'Scissors')
SELECT DISTINCT Warehouse FROM Boxes WHERE Contents IN ('Rocks', 'Scissors')
SELECT DISTINCT w.location FROM warehouses w JOIN boxes b ON w.code = b.warehouse WHERE b.contents IN ('Rocks', 'Scissors')
SELECT DISTINCT w.Location FROM Warehouses w JOIN Boxes b ON w.Code = b.Warehouse WHERE b.Contents IN ('Rocks', 'Scissors')
SELECT Code, Contents FROM Boxes ORDER BY Value
SELECT Code, Contents FROM Boxes ORDER BY Value
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT Code, Contents FROM Boxes ORDER BY Value ASC LIMIT 1
SELECT DISTINCT Contents FROM Boxes WHERE Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT Contents FROM Boxes WHERE Value > (SELECT AVG(Value) FROM Boxes)
SELECT DISTINCT contents AS type FROM boxes ORDER BY contents
SELECT DISTINCT Contents AS box_contents FROM Boxes ORDER BY box_contents
SELECT Code FROM Boxes WHERE Value > (SELECT MAX(Value) FROM Boxes WHERE Contents = 'Rocks')
SELECT Code FROM Boxes WHERE Value > (SELECT MAX(Value) FROM Boxes WHERE Contents = 'Rocks')
SELECT Code, Contents FROM Boxes WHERE Value > (SELECT MAX(Value) FROM Boxes WHERE Contents = 'Scissors')
SELECT Code, Contents FROM Boxes WHERE Value > (SELECT MIN(Value) FROM Boxes WHERE Contents = 'Scissors')
SELECT SUM(b.value) AS total_value FROM Boxes b JOIN Warehouses w ON b.warehouse = w.code WHERE w.capacity = (SELECT MAX(capacity) FROM Warehouses)
SELECT SUM(b.value) AS total_value FROM boxes b JOIN warehouses w ON b.warehouse = w.code WHERE w.capacity = (SELECT MAX(capacity) FROM warehouses)
SELECT w.code, AVG(b.value) AS avg_value FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.code HAVING AVG(b.value) > 150
SELECT w.location, AVG(b.value) AS avg_value FROM warehouses w JOIN boxes b ON w.code = b.warehouse GROUP BY w.code, w.location HAVING AVG(b.value) > 150
SELECT Contents, COUNT(*) AS box_count, SUM(Value) AS total_value FROM Boxes GROUP BY Contents
SELECT Contents, COUNT(*) AS box_count, SUM(Value) AS total_value FROM Boxes GROUP BY Contents
SELECT location, SUM(capacity) AS total_capacity, AVG(capacity) AS average_capacity, MAX(capacity) AS max_capacity FROM warehouses GROUP BY location
SELECT w.location, SUM(w.capacity) AS total_capacity, AVG(w.capacity) AS average_capacity, MAX(w.capacity) AS max_capacity FROM Warehouses w GROUP BY w.location
SELECT SUM(capacity) AS total_capacity FROM warehouses
SELECT SUM(capacity) AS total_capacity FROM warehouses
SELECT w.location, MAX(b.value) AS max_value FROM Boxes b JOIN Warehouses w ON b.warehouse = w.code GROUP BY w.location
SELECT w.location, MAX(b.value) AS max_value FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.location
SELECT w.code AS warehouse_code, COUNT(b.code) AS box_count FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.code
SELECT w.location AS warehouse, COUNT(b.code) AS box_count FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.code, w.location
SELECT COUNT(DISTINCT w.location) AS location_count FROM warehouses w JOIN boxes b ON b.warehouse = w.code WHERE b.contents = 'Rocks'
SELECT COUNT(DISTINCT Warehouse) AS warehouse_count FROM Boxes WHERE Contents = 'Rocks'
SELECT b.Code, w.Location FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code
SELECT b.Code, w.Location FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'Chicago'
SELECT b.Code FROM Boxes b JOIN Warehouses w ON b.Warehouse = w.Code WHERE w.Location = 'Chicago'
SELECT w.location AS warehouse_location, COUNT(b.code) AS box_count FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.code, w.location
SELECT w.location AS warehouse_location, COUNT(b.code) AS box_count FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.code, w.location
SELECT w.location, COUNT(DISTINCT b.contents) AS distinct_contents_count FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.location
SELECT w.location, COUNT(DISTINCT b.contents) AS content_types FROM Warehouses w JOIN Boxes b ON w.code = b.warehouse GROUP BY w.location
SELECT code FROM warehouses WHERE capacity < (SELECT SUM(value) FROM boxes WHERE warehouse = warehouses.code)
SELECT w.code FROM Warehouses w JOIN Boxes b ON w.code = b.Warehouse GROUP BY w.code HAVING COUNT(b.Code) > w.Capacity
SELECT SUM(Value) AS total_value FROM Boxes WHERE Warehouse NOT IN (SELECT Code FROM Warehouses WHERE Location = 'Chicago')
SELECT SUM(b.value) AS total_value FROM boxes b JOIN warehouses w ON b.warehouse = w.code WHERE w.location != 'Chicago'
SELECT University_Name, City, State FROM university ORDER BY University_Name
SELECT University_Name, City, State FROM university ORDER BY University_Name
SELECT COUNT(*) AS university_count FROM university WHERE state IN ('Illinois', 'Ohio')
SELECT COUNT(*) AS university_count FROM university WHERE state IN ('Illinois', 'Ohio')
SELECT max(enrollment) AS max_enrollment, avg(enrollment) AS avg_enrollment, min(enrollment) AS min_enrollment FROM university
SELECT max(enrollment) AS max_enrollment, avg(enrollment) AS avg_enrollment, min(enrollment) AS min_enrollment FROM university
SELECT Team_Name FROM university WHERE Enrollment > (SELECT AVG(Enrollment) FROM university)
SELECT Team_Name FROM university WHERE Enrollment > (SELECT AVG(Enrollment) FROM university)
SELECT DISTINCT Home_Conference FROM university
SELECT DISTINCT Home_Conference FROM university
SELECT Home_Conference, COUNT(*) AS university_count FROM university GROUP BY Home_Conference
SELECT Home_Conference, COUNT(*) AS university_count FROM university GROUP BY Home_Conference
SELECT State AS state, COUNT(*) AS university_count FROM university GROUP BY State ORDER BY university_count DESC LIMIT 1
SELECT State AS state, COUNT(*) AS university_count FROM university GROUP BY State ORDER BY university_count DESC LIMIT 1
SELECT Home_Conference, AVG(Enrollment) AS avg_enrollment FROM university GROUP BY Home_Conference HAVING avg_enrollment > 2000
SELECT Home_Conference, AVG(Enrollment) AS avg_enrollment FROM university GROUP BY Home_Conference HAVING avg_enrollment > 2000
SELECT Home_Conference, SUM(Enrollment) AS total_enrollment FROM university GROUP BY Home_Conference ORDER BY total_enrollment ASC LIMIT 1
SELECT Home_Conference, MIN(Enrollment) AS min_enrollment FROM university GROUP BY Home_Conference ORDER BY min_enrollment ASC LIMIT 1
SELECT Major_Name, Major_Code FROM major ORDER BY Major_Code
SELECT Major_Name, Major_Code FROM major ORDER BY Major_Code
SELECT m.Major_Name, mr.Rank FROM major m JOIN major_ranking mr ON mr.Major_ID = m.Major_ID JOIN university u ON u.University_ID = mr.University_ID WHERE u.University_Name = 'Augustana College'
SELECT m.Major_Name, o.Rank FROM major m JOIN major_ranking mr ON m.Major_ID = mr.Major_ID JOIN overall_ranking o ON mr.University_ID = o.University_ID JOIN university u ON o.University_ID = u.University_ID WHERE u.University_Name = 'Augustana College'
SELECT u.University_Name, u.City, u.State FROM university u JOIN major_ranking mr ON mr.University_ID = u.University_ID JOIN major m ON m.Major_ID = mr.Major_ID WHERE mr.Rank = 1 AND m.Major_Name = 'Accounting'
SELECT u.University_Name, u.City, u.State FROM university u JOIN major_ranking mr ON mr.University_ID = u.University_ID JOIN major m ON m.Major_ID = mr.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank = 1
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID WHERE mr.Rank = 1 GROUP BY u.University_ID, u.University_Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID WHERE mr.Rank = 1 GROUP BY u.University_ID, u.University_Name HAVING COUNT(*) = (SELECT COUNT(*) FROM major_ranking WHERE Rank = 1)
SELECT University_Name FROM university WHERE University_ID NOT IN (SELECT University_ID FROM major_ranking WHERE Rank = 1)
SELECT University_Name FROM university WHERE University_ID NOT IN (SELECT University_ID FROM major_ranking WHERE Rank = 1)
SELECT u.University_Name FROM university u JOIN major_ranking mr ON mr.University_ID = u.University_ID JOIN major m ON m.Major_ID = mr.Major_ID WHERE m.Major_Name = 'Accounting' INTERSECT SELECT u.University_Name FROM university u JOIN major_ranking mr ON mr.University_ID = u.University_ID JOIN major m ON m.Major_ID = mr.Major_ID WHERE m.Major_Name = 'Urban Education'
SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Accounting' INTERSECT SELECT u.University_Name FROM university u JOIN major_ranking mr ON u.University_ID = mr.University_ID JOIN major m ON mr.Major_ID = m.Major_ID WHERE m.Major_Name = 'Urban Education'
SELECT u.University_Name, o.Rank FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE u.State = 'Wisconsin'
SELECT u.University_Name, o.Rank FROM university u JOIN overall_ranking o ON o.University_ID = u.University_ID WHERE u.State = 'Wisconsin'
SELECT University_Name FROM university WHERE University_ID = (SELECT University_ID FROM overall_ranking ORDER BY Research_point DESC LIMIT 1)
SELECT University_Name FROM university WHERE University_ID = (SELECT University_ID FROM overall_ranking ORDER BY Research_point DESC LIMIT 1)
SELECT u.University_Name FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID ORDER BY o.Reputation_point ASC
SELECT University_Name FROM university JOIN overall_ranking ON university.University_ID = overall_ranking.University_ID ORDER BY Reputation_point ASC
SELECT u.University_Name FROM university u JOIN major_ranking mr ON mr.University_ID = u.University_ID JOIN major m ON m.Major_ID = mr.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank >= 3
SELECT u.University_Name FROM university u JOIN major_ranking mr ON mr.University_ID = u.University_ID JOIN major m ON m.Major_ID = mr.Major_ID WHERE m.Major_Name = 'Accounting' AND mr.Rank >= 3
SELECT SUM(enrollment) AS total_enrollment FROM university WHERE university_id IN (SELECT university_id FROM overall_ranking WHERE rank <= 5)
SELECT SUM(u.Enrollment) AS total_enrollment FROM university u JOIN overall_ranking o ON o.University_ID = u.University_ID WHERE o.Rank <= 5
SELECT u.University_Name, o.Citation_point FROM university u JOIN overall_ranking o ON u.University_ID = o.University_ID WHERE o.Reputation_point IN (1, 4, 5) ORDER BY o.Reputation_point DESC, o.Citation_point DESC
SELECT u.University_Name, o.Citation_point FROM university u JOIN overall_ranking o ON o.University_ID = u.University_ID WHERE o.Reputation_point = (SELECT MAX(Reputation_point) FROM overall_ranking) ORDER BY o.Citation_point DESC LIMIT 3
SELECT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT State FROM university WHERE Enrollment < 3000 GROUP BY State HAVING COUNT(*) > 2
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT Title FROM Movies WHERE Rating = 'G'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON mt.Movie = m.Code WHERE mt.Name = 'Odeon'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt ON mt.Movie = m.Code WHERE mt.Name = 'Odeon'
SELECT m.Title, t.Name FROM Movies m JOIN MovieTheaters t ON m.Code = t.Movie
SELECT m.Title, t.Name FROM Movies m JOIN MovieTheaters t ON m.Code = t.Movie
SELECT COUNT(*) AS movie_count FROM Movies WHERE Rating = 'G'
SELECT COUNT(*) AS movie_count FROM Movies WHERE Rating = 'G'
SELECT COUNT(DISTINCT Movie) AS movie_count FROM MovieTheaters
SELECT COUNT(*) AS movie_count FROM MovieTheaters WHERE Movie IS NOT NULL
SELECT COUNT(DISTINCT Movie) AS movie_count FROM MovieTheaters
SELECT COUNT(DISTINCT Movie) AS movie_count FROM MovieTheaters
SELECT COUNT(DISTINCT name) AS theater_count FROM MovieTheaters
SELECT COUNT(*) AS theater_count FROM MovieTheaters
SELECT Rating FROM Movies WHERE Title LIKE '%Citizen%'
SELECT Rating FROM Movies WHERE Title LIKE '%Citizen%'
SELECT DISTINCT mt.Name FROM MovieTheaters mt JOIN Movies mo ON mt.Movie = mo.Code WHERE mo.Rating IN ('G', 'PG')
SELECT mt.Name FROM MovieTheaters mt JOIN Movies mo ON mt.Movie = mo.Code WHERE mo.Rating IN ('G', 'PG')
SELECT DISTINCT m.Title FROM Movies m JOIN MovieTheaters mt ON mt.Movie = m.Code WHERE mt.Name IN ('Odeon', 'Imperial')
SELECT DISTINCT m.Title FROM Movies m JOIN MovieTheaters mt ON mt.Movie = m.Code WHERE mt.Name IN ('Odeon', 'Imperial')
SELECT m.Title FROM Movies m JOIN MovieTheaters mt1 ON mt1.Movie = m.Code AND mt1.Name = 'Odeon' JOIN MovieTheaters mt2 ON mt2.Movie = m.Code AND mt2.Name = 'Imperial'
SELECT m.Title FROM Movies m JOIN MovieTheaters mt1 ON mt1.Movie = m.Code AND mt1.Name = 'Odeon' JOIN MovieTheaters mt2 ON mt2.Movie = m.Code AND mt2.Name = 'Imperial'
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters WHERE Name = 'Odeon')
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters WHERE Name = 'Odeon')
SELECT Title FROM Movies ORDER BY Title
SELECT Title FROM Movies ORDER BY Title
SELECT Title FROM Movies ORDER BY Rating
SELECT Title FROM Movies ORDER BY Rating
SELECT Name FROM MovieTheaters WHERE Movie = (SELECT Movie FROM MovieTheaters GROUP BY Movie ORDER BY COUNT(*) DESC LIMIT 1)
SELECT Name FROM MovieTheaters WHERE Movie IN (SELECT Movie FROM MovieTheaters GROUP BY Movie HAVING COUNT(*) = (SELECT MAX(c) FROM (SELECT COUNT(*) AS c FROM MovieTheaters GROUP BY Movie)))
SELECT m.Title AS movie_title FROM Movies m JOIN MovieTheaters mt ON mt.Movie = m.Code GROUP BY m.Code, m.Title ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.Title AS film_title FROM Movies m JOIN MovieTheaters mt ON mt.Movie = m.Code GROUP BY m.Title ORDER BY COUNT(*) DESC LIMIT 1
SELECT Rating, COUNT(*) AS movie_count FROM Movies GROUP BY Rating
SELECT Rating, COUNT(*) AS movie_count FROM Movies GROUP BY Rating
SELECT COUNT(*) AS movie_count FROM Movies WHERE Rating IS NOT NULL
SELECT COUNT(*) AS movie_count FROM Movies WHERE Rating IS NOT NULL
SELECT name FROM MovieTheaters WHERE movie IS NOT NULL
SELECT name FROM MovieTheaters WHERE movie IS NOT NULL
SELECT name FROM MovieTheaters WHERE Movie IS NULL
SELECT name FROM MovieTheaters WHERE movie IS NULL
SELECT mt.Name FROM MovieTheaters mt JOIN Movies mo ON mt.Movie = mo.Code WHERE mo.Rating = 'G'
SELECT T1.Name FROM MovieTheaters AS T1 JOIN Movies AS T2 ON T1.Movie = T2.Code WHERE T2.Rating = 'G'
SELECT Title FROM Movies
SELECT Title FROM Movies
SELECT DISTINCT rating FROM movies
SELECT DISTINCT rating AS movie_rating FROM movies
SELECT * FROM Movies WHERE Rating IS NULL
SELECT * FROM Movies WHERE Rating IS NULL
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters WHERE Movie IS NOT NULL)
SELECT Title FROM Movies WHERE Code NOT IN (SELECT Movie FROM MovieTheaters)
SELECT e.Name AS recipient_name FROM Employee e JOIN Package p ON e.EmployeeID = p.Recipient ORDER BY p.Weight DESC LIMIT 1
SELECT c.Name FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient ORDER BY p.Weight DESC LIMIT 1
SELECT SUM(Package.Weight) AS total_weight FROM Package JOIN Employee ON Package.Sender = Employee.EmployeeID WHERE Employee.Name = 'Leo Wong'
SELECT SUM(Package.Weight) AS total_weight FROM Package JOIN Employee ON Package.Sender = Employee.EmployeeID WHERE Employee.Name = 'Leo Wong'
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT Position FROM Employee WHERE Name = 'Amy Wong'
SELECT Salary, Position FROM Employee WHERE Name = 'Turanga Leela'
SELECT Salary, Position FROM Employee WHERE Name = 'Turanga Leela'
SELECT AVG(salary) AS average_salary FROM Employee WHERE Position = 'Intern'
SELECT AVG(Salary) AS average_salary FROM Employee WHERE Position = 'Intern'
SELECT Level FROM Has_Clearance WHERE Employee = (SELECT EmployeeID FROM Employee WHERE Position = 'Physician')
SELECT Level FROM Has_Clearance WHERE Employee = (SELECT EmployeeID FROM Employee WHERE Position = 'Physician')
SELECT p.PackageNumber FROM Package p JOIN Employee e ON e.EmployeeID = p.Sender WHERE e.Name = 'Leo Wong'
SELECT COUNT(*) AS package_count FROM Package WHERE Sender = (SELECT EmployeeID FROM Employee WHERE Name = 'Leo Wong')
SELECT p.PackageNumber FROM Package p JOIN Employee e ON e.EmployeeID = p.Recipient WHERE e.Name = 'Leo Wong'
SELECT p.PackageNumber FROM Package p JOIN Employee e ON e.EmployeeID = p.Recipient WHERE e.Name = 'Leo Wong'
SELECT p.PackageNumber, p.Contents, p.Weight, p.Sender, p.Recipient FROM Package p JOIN Employee e ON e.EmployeeID = p.Sender OR e.EmployeeID = p.Recipient WHERE e.Name = 'Leo Wong'
SELECT DISTINCT p.PackageNumber FROM Package p JOIN Employee e ON p.Sender = e.EmployeeID OR p.Recipient = e.EmployeeID WHERE e.Name = 'Leo Wong'
SELECT COUNT(*) AS package_count FROM Package p JOIN Employee s ON s.EmployeeID = p.Sender JOIN Employee r ON r.EmployeeID = p.Recipient WHERE s.Name = 'Ogden Wernstrom' AND r.Name = 'Leo Wong'
SELECT COUNT(*) AS package_count FROM Package p JOIN Employee s ON s.EmployeeID = p.Sender JOIN Employee r ON r.EmployeeID = p.Recipient WHERE s.Name = 'Ogden Wernstrom' AND r.Name = 'Leo Wong'
SELECT p.Contents FROM Package p JOIN Employee e ON e.EmployeeID = p.Sender WHERE e.Name = 'John Zoidfarb'
SELECT p.Contents FROM Package p JOIN Employee e ON e.EmployeeID = p.Sender WHERE e.Name = 'John Zoidfarb'
SELECT p.PackageNumber, p.Weight FROM Package p JOIN Client c ON c.AccountNumber = p.Sender WHERE c.Name LIKE '%John%' ORDER BY p.Weight DESC LIMIT 1
SELECT PackageNumber, Weight FROM Package JOIN Client ON Client.AccountNumber = Package.Sender WHERE Client.Name LIKE 'John%' ORDER BY Weight DESC LIMIT 1
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT PackageNumber, Weight FROM Package ORDER BY Weight ASC LIMIT 3
SELECT c.Name AS client_name, COUNT(p.Shipment) AS package_count FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.Name ORDER BY package_count DESC LIMIT 1
SELECT c.Name, COUNT(p.PackageNumber) AS package_count FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.Name ORDER BY package_count DESC LIMIT 1
SELECT c.Name, COUNT(p.PackageNumber) AS package_count FROM Client c JOIN Package p ON c.AccountNumber = p.Recipient GROUP BY c.Name ORDER BY package_count ASC LIMIT 1
SELECT Recipient, COUNT(*) AS package_count FROM Package GROUP BY Recipient ORDER BY package_count ASC LIMIT 1
SELECT c.Name FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.Name HAVING COUNT(p.PackageNumber) > 1
SELECT c.Name FROM Client c JOIN Package p ON c.AccountNumber = p.Sender GROUP BY c.Name HAVING COUNT(p.PackageNumber) > 1
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Coordinates FROM Planet WHERE Name = 'Mars'
SELECT Name, Coordinates FROM Planet ORDER BY Name
SELECT Name, Coordinates FROM Planet ORDER BY Name
SELECT ShipmentID FROM Shipment WHERE Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Phillip J. Fry')
SELECT ShipmentID FROM Shipment WHERE Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Phillip J. Fry')
SELECT Date FROM Shipment
SELECT Date FROM Shipment
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars')
SELECT s.ShipmentID FROM Shipment s JOIN Planet p ON p.PlanetID = s.Planet JOIN Employee e ON e.EmployeeID = s.Manager WHERE p.Name = 'Mars' AND e.Name = 'Turanga Leela'
SELECT s.ShipmentID FROM Shipment s JOIN Planet p ON p.PlanetID = s.Planet JOIN Employee e ON e.EmployeeID = s.Manager WHERE p.Name = 'Mars' AND e.Name = 'Turanga Leela'
SELECT ShipmentID FROM Shipment WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars') OR Manager = (SELECT EmployeeID FROM Employee WHERE Name = 'Turanga Leela')
SELECT s.ShipmentID FROM Shipment s JOIN Employee e ON e.EmployeeID = s.Manager JOIN Planet p ON p.PlanetID = s.Planet WHERE p.Name = 'Mars' AND e.Name = 'Turanga Leela'
SELECT p.Name AS planet_name, COUNT(s.ShipmentID) AS total_shipments FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name
SELECT p.Name AS PlanetName, COUNT(s.ShipmentID) AS ShipmentCount FROM Shipment s JOIN Planet p ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name
SELECT p.Name AS planet_name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.Name AS planet_name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet GROUP BY p.PlanetID, p.Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT e.Name AS ManagerName, COUNT(s.ShipmentID) AS ShipmentCount FROM Employee e JOIN Shipment s ON e.EmployeeID = s.Manager GROUP BY e.EmployeeID, e.Name
SELECT e.Name AS manager_name, COUNT(s.ShipmentID) AS shipment_count FROM Employee e JOIN Shipment s ON e.EmployeeID = s.Manager GROUP BY e.EmployeeID, e.Name
SELECT SUM(Weight) AS total_weight FROM Package JOIN Shipment ON Package.Shipment = Shipment.ShipmentID JOIN Planet ON Shipment.Planet = Planet.PlanetID WHERE Planet.Name = 'Mars'
SELECT SUM(Package.Weight) AS total_weight FROM Package JOIN Shipment ON Package.Shipment = Shipment.ShipmentID JOIN Planet ON Shipment.Planet = Planet.PlanetID WHERE Planet.Name = 'Mars'
SELECT p.Name AS PlanetName, SUM(pa.Weight) AS TotalWeight FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pa ON s.ShipmentID = pa.Shipment GROUP BY p.PlanetID, p.Name
SELECT p.Name AS planet_name, SUM(pa.Weight) AS total_weight FROM Planet p JOIN Package pa ON p.PlanetID = pa.Recipient GROUP BY p.PlanetID, p.Name
SELECT p.Name AS planet_name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pkg ON s.ShipmentID = pkg.Shipment GROUP BY p.PlanetID, p.Name HAVING SUM(pkg.Weight) > 30
SELECT p.Name FROM Planet p JOIN Shipment s ON p.PlanetID = s.Planet JOIN Package pkg ON s.ShipmentID = pkg.Shipment GROUP BY p.PlanetID, p.Name HAVING SUM(pkg.Weight) > 30
SELECT p.PackageNumber FROM Package p JOIN Shipment s ON p.Shipment = s.ShipmentID JOIN Client c ON p.Sender = c.AccountNumber JOIN Planet pl ON s.Planet = pl.PlanetID WHERE pl.Name = 'Omicron Persei 8' AND c.Name = 'Zapp Brannigan'
SELECT COUNT(*) AS package_count FROM Package p JOIN Employee e ON e.EmployeeID = p.Sender JOIN Planet pl ON pl.PlanetID = p.Recipient WHERE e.Name = 'Zapp Brannigan' AND pl.Name = 'Omicron Persei 8'
SELECT PackageNumber FROM Package JOIN Shipment ON Package.Shipment = Shipment.ShipmentID JOIN Planet ON Shipment.Planet = Planet.PlanetID JOIN Client ON Package.Sender = Client.AccountNumber WHERE Planet.Name = 'Omicron Persei 8' OR Client.Name = 'Zapp Brannigan'
SELECT COUNT(*) AS package_count FROM Package p JOIN Shipment s ON s.ShipmentID = p.Shipment JOIN Planet pl ON pl.PlanetID = s.Planet JOIN Client c ON c.AccountNumber = p.Sender WHERE pl.Name = 'Omicron Persei 8' OR c.Name = 'Zapp Brannigan'
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT PackageNumber, Weight FROM Package WHERE Weight BETWEEN 10 AND 30
SELECT Name FROM Employee WHERE EmployeeID NOT IN (SELECT Employee FROM Has_Clearance WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars'))
SELECT Name FROM Employee WHERE EmployeeID NOT IN (SELECT Employee FROM Has_Clearance WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars'))
SELECT e.Name FROM Employee e JOIN Has_Clearance hc ON hc.Employee = e.EmployeeID JOIN Planet p ON p.PlanetID = hc.Planet WHERE p.Name = 'Omega III'
SELECT e.Name FROM Employee e JOIN Has_Clearance hc ON hc.Employee = e.EmployeeID JOIN Planet p ON p.PlanetID = hc.Planet WHERE p.Name = 'Omega III'
SELECT p.Name FROM Planet p JOIN Has_Clearance hc ON p.PlanetID = hc.Planet GROUP BY p.PlanetID, p.Name HAVING COUNT(hc.Employee) = 1
SELECT p.Name FROM Planet p JOIN Has_Clearance hc ON p.PlanetID = hc.Planet GROUP BY p.PlanetID, p.Name HAVING COUNT(hc.Employee) = 1
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary BETWEEN 5000 AND 10000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT Name FROM Employee WHERE Salary > (SELECT AVG(Salary) FROM Employee) OR Salary > 5000
SELECT COUNT(*) AS employee_count FROM Employee e WHERE e.EmployeeID NOT IN (SELECT Employee FROM Has_Clearance WHERE Planet = (SELECT PlanetID FROM Planet WHERE Name = 'Mars'))
SELECT COUNT(*) AS employee_count FROM Employee WHERE EmployeeID NOT IN (SELECT Employee FROM Has_Clearance WHERE Planet = 5)
SELECT COUNT(*) AS game_count FROM game
SELECT COUNT(*) AS game_count FROM game
SELECT Title, Developers FROM game ORDER BY Units_sold_Millions DESC
SELECT Title, Developers FROM game ORDER BY Units_sold_Millions DESC
SELECT AVG(Units_sold_Millions) AS average_units_sold FROM game WHERE Developers != 'Nintendo'
SELECT AVG(units_sold_millions) AS avg_units_sold FROM game WHERE developers != 'Nintendo'
SELECT Platform_name, Market_district FROM platform
SELECT Platform_name, Market_district FROM platform
SELECT Platform_name, Platform_ID FROM platform WHERE Download_rank = 1
SELECT Platform_name, Platform_ID FROM platform WHERE Download_rank = 1
SELECT MAX(Rank_of_the_year) AS max_rank, MIN(Rank_of_the_year) AS min_rank FROM player
SELECT MAX(Rank_of_the_year) AS max_rank, MIN(Rank_of_the_year) AS min_rank FROM player
SELECT COUNT(*) AS player_count FROM player WHERE Rank_of_the_year < 3
SELECT COUNT(*) AS player_count FROM player WHERE Rank_of_the_year <= 3
SELECT Player_name FROM player ORDER BY Player_name ASC
SELECT Player_name FROM player ORDER BY Player_name
SELECT Player_name, College FROM player ORDER BY Rank_of_the_year DESC
SELECT Player_name, College FROM player ORDER BY Rank_of_the_year DESC
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT p.Player_name, p.Rank_of_the_year FROM player p JOIN game_player gp ON p.Player_ID = gp.Player_ID JOIN game g ON gp.Game_ID = g.Game_ID WHERE g.Title = 'Super Mario World'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT DISTINCT g.Developers FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT AVG(g.Units_sold_Millions) AS avg_units_sold FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT AVG(g.Units_sold_Millions) AS avg_units_sold FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.Position = 'Guard'
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title, p.Platform_name FROM game g JOIN platform p ON g.Platform_ID = p.Platform_ID
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT DISTINCT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN platform p ON g.Platform_ID = p.Platform_ID WHERE p.Market_district IN ('Asia', 'USA')
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise
SELECT Franchise, COUNT(*) AS game_count FROM game GROUP BY Franchise
SELECT Franchise FROM game GROUP BY Franchise ORDER BY COUNT(*) DESC LIMIT 1
SELECT Franchise FROM game GROUP BY Franchise ORDER BY COUNT(*) DESC LIMIT 1
SELECT Franchise FROM game GROUP BY Franchise HAVING COUNT(*) >= 2
SELECT Franchise FROM game GROUP BY Franchise HAVING COUNT(*) >= 2
SELECT Player_name FROM player WHERE Player_ID NOT IN (SELECT Player_ID FROM game_player)
SELECT Player_name FROM player WHERE Player_ID NOT IN (SELECT Player_ID FROM game_player)
SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Oklahoma' INTERSECT SELECT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College = 'Auburn'
SELECT DISTINCT g.Title FROM game g JOIN game_player gp ON g.Game_ID = gp.Game_ID JOIN player p ON gp.Player_ID = p.Player_ID WHERE p.College IN ('Oklahoma', 'Auburn')
SELECT DISTINCT Franchise FROM game
SELECT DISTINCT Franchise FROM game
SELECT Title FROM game WHERE Game_ID NOT IN (SELECT Game_ID FROM game_player WHERE Player_ID IN (SELECT Player_ID FROM player WHERE Position = 'Guard'))
SELECT Title FROM game WHERE Game_ID NOT IN (SELECT Game_ID FROM game_player WHERE Player_ID IN (SELECT Player_ID FROM player WHERE Position = 'Guard'))
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT Name FROM press ORDER BY Year_Profits_billion DESC
SELECT p.Name FROM press p WHERE p.Year_Profits_billion > 15 OR p.Month_Profits_billion > 1
SELECT Name FROM press WHERE Year_Profits_billion > 15 OR Month_Profits_billion > 1
SELECT AVG(Year_Profits_billion) AS avg_profit, MAX(Year_Profits_billion) AS max_profit FROM press
SELECT p.Name AS press_name, AVG(p.Year_Profits_billion) AS avg_yearly_profit, MAX(p.Year_Profits_billion) AS max_yearly_profit FROM press p GROUP BY p.Press_ID, p.Name
SELECT name FROM press ORDER BY month_profits_billion DESC LIMIT 1
SELECT name FROM press ORDER BY month_profits_billion DESC LIMIT 1
SELECT name FROM press WHERE month_profits_billion = (SELECT MAX(month_profits_billion) FROM press) OR month_profits_billion = (SELECT MIN(month_profits_billion) FROM press)
SELECT 'no query'
SELECT COUNT(*) AS author_count FROM author WHERE age < 30
SELECT COUNT(*) AS author_count FROM author WHERE age < 30
SELECT Gender, AVG(Age) AS average_age FROM author GROUP BY Gender
SELECT Gender, AVG(Age) AS average_age FROM author GROUP BY Gender
SELECT Gender, COUNT(*) AS author_count FROM author WHERE Age > 30 GROUP BY Gender
SELECT gender, COUNT(*) AS author_count FROM author WHERE age > 30 GROUP BY gender
SELECT Title FROM book ORDER BY Release_date DESC
SELECT Title FROM book ORDER BY Release_date DESC
SELECT Book_Series, COUNT(*) AS book_count FROM book GROUP BY Book_Series
SELECT Book_Series, COUNT(*) AS book_count FROM book GROUP BY Book_Series
SELECT Title, Release_date FROM book ORDER BY CAST(Sale_Amount AS INTEGER) DESC LIMIT 5
SELECT Title, Release_date FROM book ORDER BY CAST(Sale_Amount AS REAL) DESC LIMIT 5
SELECT Book_Series FROM book GROUP BY Book_Series HAVING SUM(CAST(Sale_Amount AS INTEGER)) > 1000 AND SUM(CAST(Sale_Amount AS INTEGER)) < 500
SELECT Book_Series FROM book WHERE Sale_Amount > 1000 INTERSECT SELECT Book_Series FROM book WHERE Sale_Amount < 500
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_Series = 'MM' INTERSECT SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_Series = 'LT'
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_Series = 'MM' INTERSECT SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID WHERE b.Book_Series = 'LT'
SELECT Name, Age FROM author WHERE Author_ID NOT IN (SELECT Author_ID FROM book)
SELECT Name FROM author WHERE Author_ID NOT IN (SELECT Author_ID FROM book)
SELECT a.Name FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID HAVING COUNT(b.Book_ID) > 1
SELECT a.Name AS author_name FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name HAVING COUNT(b.Book_ID) > 1
SELECT b.Title, a.Name AS Author, p.Name AS Publisher FROM book b JOIN author a ON a.Author_ID = b.Author_ID JOIN press p ON p.Press_ID = b.Press_ID ORDER BY CAST(REPLACE(b.Sale_Amount, ',', '') AS REAL) DESC LIMIT 3
SELECT b.Title, a.Name AS Author, p.Name AS Press FROM book b JOIN author a ON a.Author_ID = b.Author_ID JOIN press p ON p.Press_ID = b.Press_ID ORDER BY CAST(REPLACE(b.Sale_Amount, ',', '') AS REAL) DESC LIMIT 3
SELECT p.Name, SUM(b.Sale_Amount) AS total_sale_amount FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name
SELECT p.Name, SUM(b.Sale_Amount) AS total_sale_amount FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name
SELECT p.Name AS press_name, COUNT(b.Book_ID) AS book_count FROM book b JOIN press p ON b.Press_ID = p.Press_ID WHERE b.Sale_Amount > '1000' GROUP BY p.Name
SELECT p.Name, COUNT(b.Book_ID) AS book_count FROM press p JOIN book b ON p.Press_ID = b.Press_ID WHERE b.Sale_Amount > '1000' GROUP BY p.Press_ID, p.Name
SELECT a.Name AS author_name FROM author a JOIN book b ON a.Author_ID = b.Author_ID ORDER BY CAST(REPLACE(b.Sale_Amount, ',', '') AS REAL) DESC LIMIT 1
SELECT a.Name AS author_name FROM author a JOIN book b ON a.Author_ID = b.Author_ID ORDER BY CAST(REPLACE(b.Sale_Amount, ',', '') AS REAL) DESC LIMIT 1
SELECT a.Name, a.Gender FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name, a.Gender ORDER BY COUNT(b.Book_ID) DESC LIMIT 1
SELECT a.Name, a.Gender, COUNT(b.Book_ID) AS book_count FROM author a JOIN book b ON a.Author_ID = b.Author_ID GROUP BY a.Author_ID, a.Name, a.Gender ORDER BY book_count DESC LIMIT 1
SELECT Name FROM author WHERE Author_ID NOT IN (SELECT Author_ID FROM book JOIN press ON book.Press_ID = press.Press_ID WHERE press.Name = 'Accor')
SELECT Name FROM author WHERE Author_ID NOT IN (SELECT Author_ID FROM book JOIN press ON book.Press_ID = press.Press_ID WHERE press.Name = 'Accor')
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name, p.Year_Profits_billion HAVING COUNT(b.Book_ID) > 2
SELECT p.Name, p.Year_Profits_billion FROM press p JOIN book b ON p.Press_ID = b.Press_ID GROUP BY p.Press_ID, p.Name, p.Year_Profits_billion HAVING COUNT(b.Book_ID) > 2
SELECT COUNT(*) AS author_count FROM authors
SELECT author_name FROM authors
SELECT author_name, other_details FROM authors
SELECT other_details FROM Authors WHERE author_name = 'Addison Denesik'
SELECT COUNT(*) AS document_count FROM Documents
SELECT author_name FROM Documents WHERE document_id = 4
SELECT author_name FROM Documents WHERE document_name = 'Travel to Brazil'
SELECT COUNT(*) AS document_count FROM Documents WHERE author_name = 'Era Kerluke'
SELECT document_name, document_description FROM Documents
SELECT document_id, document_name FROM Documents WHERE author_name = 'Bianka Cummings'
SELECT author_name, other_details FROM Documents WHERE document_name = 'Travel to China'
SELECT author_name, COUNT(*) AS document_count FROM Documents GROUP BY author_name
SELECT author_name AS author FROM documents GROUP BY author_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT author_name FROM Documents GROUP BY author_name HAVING COUNT(*) >= 2
SELECT COUNT(*) AS process_count FROM Business_Processes
SELECT next_process_id, process_name, process_description FROM Business_Processes WHERE process_id = 9
SELECT process_name FROM Business_Processes WHERE process_id = (SELECT next_process_id FROM Business_Processes WHERE process_id = 9)
SELECT COUNT(*) AS process_outcome_count FROM process_outcomes
SELECT process_outcome_code, process_outcome_description FROM process_outcomes
SELECT process_outcome_description FROM process_outcomes WHERE process_outcome_code = 'working'
SELECT COUNT(*) AS process_status_count FROM process_status
SELECT process_status_code, process_status_description FROM process_status
SELECT process_status_description FROM process_status WHERE process_status_code = 'ct'
SELECT COUNT(*) AS staff_count FROM staff
SELECT staff_id, staff_details FROM staff
SELECT staff_details FROM staff WHERE staff_id = 100
SELECT COUNT(*) AS staff_role_count FROM Ref_Staff_Roles
SELECT staff_role_code, staff_role_description FROM Ref_Staff_Roles
SELECT staff_role_description FROM Ref_Staff_Roles WHERE staff_role_code = 'HR'
SELECT COUNT(DISTINCT document_id) AS document_count FROM Documents_Processes
SELECT DISTINCT process_id FROM Documents_Processes
SELECT document_id FROM Documents WHERE document_id NOT IN (SELECT document_id FROM Documents_Processes)
SELECT process_id FROM Business_Processes WHERE process_id NOT IN (SELECT process_id FROM Documents_Processes)
SELECT p.process_outcome_description, ps.process_status_description FROM Documents_Processes dp JOIN Process_Outcomes p ON dp.process_outcome_code = p.process_outcome_code JOIN Process_Status ps ON dp.process_status_code = ps.process_status_code WHERE dp.document_id = 0
SELECT p.process_name FROM documents d JOIN documents_processes dp ON d.document_id = dp.document_id JOIN business_processes p ON dp.process_id = p.process_id WHERE d.document_name = 'Travel to Brazil'
SELECT process_id, COUNT(document_id) AS document_count FROM Documents_Processes GROUP BY process_id
SELECT COUNT(*) AS staff_count FROM staff_in_processes WHERE document_id = 0 AND process_id = 9
SELECT staff_id, COUNT(*) AS document_process_count FROM Staff_in_Processes GROUP BY staff_id
SELECT sp.staff_role_code, COUNT(dp.document_id) AS document_process_count FROM Staff_in_Processes sp JOIN Documents_Processes dp ON dp.document_id = sp.document_id GROUP BY sp.staff_role_code
SELECT COUNT(DISTINCT staff_role_code) AS role_count FROM staff_in_processes WHERE staff_id = 3
SELECT COUNT(*) AS agency_count FROM agencies
SELECT COUNT(*) AS agency_count FROM agencies
SELECT agency_id, agency_details FROM Agencies
SELECT agency_id, agency_details FROM Agencies
SELECT COUNT(*) AS client_count FROM clients
SELECT COUNT(*) AS client_count FROM clients
SELECT client_id, client_details FROM clients
SELECT client_id, client_details FROM Clients
SELECT agency_id, COUNT(client_id) AS client_count FROM Clients GROUP BY agency_id
SELECT a.agency_details AS agency, COUNT(c.client_id) AS client_count FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details
SELECT a.agency_id, a.agency_details, COUNT(c.client_id) AS client_count FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details ORDER BY client_count DESC LIMIT 1
SELECT agency_id, agency_details FROM Agencies WHERE agency_id = (SELECT agency_id FROM Clients GROUP BY agency_id ORDER BY COUNT(*) DESC LIMIT 1)
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(c.client_id) >= 2
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id GROUP BY a.agency_id, a.agency_details HAVING COUNT(c.client_id) >= 2
SELECT a.agency_details FROM agencies a JOIN clients c ON a.agency_id = c.agency_id WHERE c.client_details = 'Mac'
SELECT a.agency_details FROM agencies a JOIN clients c ON a.agency_id = c.agency_id WHERE c.client_details = 'Mac'
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT c.client_details, a.agency_details FROM Clients c JOIN Agencies a ON c.agency_id = a.agency_id
SELECT sic_code, COUNT(*) AS client_count FROM Clients GROUP BY sic_code
SELECT sic_code, COUNT(*) AS client_count FROM Clients GROUP BY sic_code
SELECT client_id, client_details FROM Clients WHERE sic_code = 'Bad'
SELECT client_details, sic_code FROM Clients WHERE sic_code = 'Bad'
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id
SELECT DISTINCT a.agency_id, a.agency_details FROM Agencies a JOIN Clients c ON a.agency_id = c.agency_id
SELECT agency_id FROM agencies WHERE agency_id NOT IN (SELECT agency_id FROM clients)
SELECT agency_id FROM agencies WHERE agency_id NOT IN (SELECT agency_id FROM clients)
SELECT COUNT(*) AS invoice_count FROM invoices
SELECT COUNT(*) AS invoice_count FROM invoices
SELECT invoice_id, invoice_status, invoice_details FROM Invoices
SELECT invoice_id, invoice_status, invoice_details FROM Invoices
SELECT client_id, COUNT(*) AS invoice_count FROM Invoices GROUP BY client_id
SELECT client_id, COUNT(*) AS invoice_count FROM Invoices GROUP BY client_id
SELECT c.client_id, c.client_details, COUNT(*) AS invoice_count FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id, c.client_details ORDER BY invoice_count DESC LIMIT 1
SELECT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id, c.client_details ORDER BY COUNT(i.invoice_id) DESC LIMIT 1
SELECT client_id FROM invoices GROUP BY client_id HAVING COUNT(*) >= 2
SELECT client_id FROM invoices GROUP BY client_id HAVING COUNT(*) >= 2
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status
SELECT invoice_status, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status
SELECT invoice_status AS status_code, COUNT(*) AS invoice_count FROM Invoices GROUP BY invoice_status ORDER BY invoice_count DESC LIMIT 1
SELECT invoice_status AS status FROM invoices GROUP BY invoice_status ORDER BY COUNT(*) DESC LIMIT 1
SELECT i.invoice_status, i.invoice_details, c.client_id, c.client_details, a.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON c.client_id = i.client_id JOIN Agencies a ON a.agency_id = c.agency_id
SELECT i.invoice_status, i.invoice_details, c.client_id, c.client_details, a.agency_id, a.agency_details FROM Invoices i JOIN Clients c ON c.client_id = i.client_id JOIN Agencies a ON a.agency_id = c.agency_id
SELECT meeting_type, purpose_of_meeting AS details FROM Meetings
SELECT DISTINCT meeting_type, other_details FROM Meetings
SELECT DISTINCT meeting_outcome, purpose_of_meeting FROM Meetings
SELECT DISTINCT meeting_outcome, purpose_of_meeting FROM Meetings
SELECT p.payment_id, p.payment_details FROM payments p JOIN invoices i ON i.invoice_id = p.invoice_id WHERE i.invoice_status = 'Working'
SELECT p.payment_id, p.payment_details FROM payments p JOIN invoices i ON i.invoice_id = p.invoice_id WHERE i.invoice_status = 'Working'
SELECT invoice_id, invoice_status FROM Invoices WHERE invoice_id NOT IN (SELECT invoice_id FROM Payments)
SELECT invoice_id, invoice_status FROM Invoices WHERE invoice_id NOT IN (SELECT invoice_id FROM Payments)
SELECT COUNT(*) AS payment_count FROM payments
SELECT COUNT(*) AS payment_count FROM payments
SELECT payment_id, invoice_id, payment_details FROM Payments
SELECT payment_id, invoice_id, payment_details FROM Payments
SELECT DISTINCT Payments.invoice_id, Invoices.invoice_status FROM Payments JOIN Invoices ON Payments.invoice_id = Invoices.invoice_id
SELECT DISTINCT Payments.invoice_id, Invoices.invoice_status FROM Payments JOIN Invoices ON Payments.invoice_id = Invoices.invoice_id
SELECT invoice_id, COUNT(*) AS payment_count FROM Payments GROUP BY invoice_id
SELECT invoice_id, COUNT(*) AS payment_count FROM Payments GROUP BY invoice_id
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id, i.invoice_status, i.invoice_details ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT i.invoice_id, i.invoice_status, i.invoice_details FROM Invoices i JOIN Payments p ON i.invoice_id = p.invoice_id GROUP BY i.invoice_id, i.invoice_status, i.invoice_details ORDER BY COUNT(p.payment_id) DESC LIMIT 1
SELECT COUNT(*) AS staff_count FROM staff
SELECT COUNT(*) AS staff_count FROM staff
SELECT agency_id, COUNT(staff_id) AS staff_count FROM Staff GROUP BY agency_id
SELECT agency_id, COUNT(staff_id) AS staff_count FROM Staff GROUP BY agency_id
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id, a.agency_details ORDER BY COUNT(s.staff_id) DESC LIMIT 1
SELECT a.agency_id, a.agency_details FROM Agencies a JOIN Staff s ON a.agency_id = s.agency_id GROUP BY a.agency_id, a.agency_details ORDER BY COUNT(s.staff_id) DESC LIMIT 1
SELECT meeting_outcome, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_outcome
SELECT meeting_outcome, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_outcome
SELECT client_id, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id
SELECT client_id, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id
SELECT client_id, meeting_type, COUNT(*) AS meeting_count FROM Meetings GROUP BY client_id, meeting_type
SELECT meeting_type, COUNT(*) AS meeting_count FROM Meetings GROUP BY meeting_type
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT m.meeting_id, m.meeting_outcome, m.meeting_type, c.client_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id
SELECT meeting_id, COUNT(staff_id) AS staff_count FROM Staff_in_Meetings GROUP BY meeting_id
SELECT meeting_id, COUNT(staff_id) AS staff_count FROM Staff_in_Meetings GROUP BY meeting_id
SELECT staff_id, COUNT(*) AS meeting_count FROM Staff_in_Meetings GROUP BY staff_id HAVING COUNT(*) = (SELECT MIN(meeting_count) FROM (SELECT COUNT(*) AS meeting_count FROM Staff_in_Meetings GROUP BY staff_id))
SELECT staff_id FROM staff_in_meetings GROUP BY staff_id HAVING COUNT(*) = (SELECT MIN(c) FROM (SELECT COUNT(*) AS c FROM staff_in_meetings GROUP BY staff_id))
SELECT COUNT(DISTINCT staff_id) AS staff_count FROM staff_in_meetings
SELECT COUNT(DISTINCT staff_id) AS distinct_staff_count FROM staff_in_meetings
SELECT COUNT(*) AS staff_count FROM staff WHERE staff_id NOT IN (SELECT staff_id FROM staff_in_meetings)
SELECT COUNT(*) AS staff_count FROM staff WHERE staff_id NOT IN (SELECT staff_id FROM staff_in_meetings)
SELECT DISTINCT c.client_id, c.client_details FROM Clients c JOIN Meetings m ON c.client_id = m.client_id UNION SELECT DISTINCT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id
SELECT DISTINCT c.client_id, c.client_details FROM Clients c JOIN Meetings m ON c.client_id = m.client_id UNION SELECT DISTINCT c.client_id, c.client_details FROM Clients c JOIN Invoices i ON c.client_id = i.client_id
SELECT s.staff_id, s.staff_details FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id GROUP BY s.staff_id, s.staff_details HAVING COUNT(sim.meeting_id) >= 1 AND s.staff_details LIKE '%s%'
SELECT s.staff_id, s.staff_details FROM Staff s JOIN Staff_in_Meetings sim ON s.staff_id = sim.staff_id WHERE s.staff_details LIKE '%s%'
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c JOIN Meetings m ON c.client_id = m.client_id JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id, c.sic_code, c.agency_id HAVING COUNT(m.meeting_id) = 1
SELECT c.client_id, c.sic_code, c.agency_id FROM Clients c JOIN Meetings m ON c.client_id = m.client_id JOIN Invoices i ON c.client_id = i.client_id GROUP BY c.client_id, c.sic_code, c.agency_id HAVING COUNT(m.meeting_id) = 1 AND COUNT(i.invoice_id) > 0
SELECT m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM meetings m JOIN clients c ON m.client_id = c.client_id JOIN staff s ON s.staff_id = (SELECT staff_id FROM staff_in_meetings WHERE meeting_id = m.meeting_id LIMIT 1)
SELECT m.start_date_time, m.end_date_time, c.client_details, s.staff_details FROM Meetings m JOIN Clients c ON m.client_id = c.client_id JOIN Staff_in_Meetings sm ON m.meeting_id = sm.meeting_id JOIN Staff s ON sm.staff_id = s.staff_id
