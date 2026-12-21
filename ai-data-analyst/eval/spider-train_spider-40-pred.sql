SELECT College FROM match_season GROUP BY College HAVING COUNT(Player) >= 2
SELECT CName FROM Course ORDER BY Credits
SELECT DISTINCT c.customer_name FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id WHERE p.product_name = 'food'
SELECT AVG(Price) AS avg_price, AVG(Cases) AS avg_cases FROM wine WHERE Grape = 'Zinfandel' AND Year = 2009
SELECT built_year AS year, COUNT(*) AS ship_count FROM ship GROUP BY built_year ORDER BY ship_count DESC LIMIT 1
SELECT Allergy, COUNT(*) AS student_count FROM Has_Allergy GROUP BY Allergy
SELECT Nationality, COUNT(*) AS Pilot_Count FROM pilot GROUP BY Nationality
SELECT DISTINCT e.name, e.location, e.Product FROM enzyme e JOIN medicine_enzyme_interaction mei ON e.id = mei.enzyme_id WHERE mei.interaction_type = 'inhibitor'
SELECT l.FirstName, l.LastName FROM list l JOIN teachers t ON l.Classroom = t.Classroom WHERE t.FirstName = 'OTHA' AND t.LastName = 'MOYER'
SELECT Class FROM captain GROUP BY Class HAVING COUNT(*) > 2
SELECT 'no query'
SELECT COUNT(*) AS settlement_count, Claim_ID FROM Settlements WHERE Date_Claim_Settled = (SELECT MAX(Date_Claim_Settled) FROM Settlements)
SELECT name, price FROM products WHERE price >= 180 ORDER BY price DESC, name ASC
SELECT a.address_id, a.city, AVG(sa.monthly_rental) AS avg_rental FROM Addresses a JOIN Student_Addresses sa ON a.address_id = sa.address_id GROUP BY a.address_id, a.city ORDER BY avg_rental DESC LIMIT 1
SELECT d.Document_ID FROM Documents d JOIN Documents_with_Expenses de ON d.Document_ID = de.Document_ID WHERE d.Document_Name LIKE '%s%'
SELECT COUNT(*) AS player_count FROM player
SELECT Class, COUNT(*) AS race_count FROM race GROUP BY Class
SELECT n.Name AS nurse_name FROM Nurse n JOIN On_Call o ON n.EmployeeID = o.Nurse
SELECT COUNT(DISTINCT Publication_Date) AS distinct_publication_dates FROM publication
SELECT country, COUNT(*) AS airline_count FROM airlines GROUP BY country ORDER BY airline_count DESC
SELECT crs_description, crs_credit FROM course WHERE crs_code = 'QM-261'
SELECT COUNT(*) AS song_count FROM files WHERE duration = '4:00'
SELECT * FROM College ORDER BY enr ASC
SELECT COUNT(*) AS ship_count FROM Ship
SELECT city, gdp FROM city ORDER BY gdp ASC LIMIT 1
SELECT COUNT(*) AS farm_count FROM farm
SELECT COUNT(DISTINCT major) AS major_count, COUNT(DISTINCT city_code) AS city_count FROM student
SELECT 'no query'
SELECT d.forename, d.surname FROM drivers d JOIN results r ON d.driverid = r.driverid JOIN races ra ON r.raceid = ra.raceid WHERE ra.name = 'Australian Grand Prix' AND d.driverid NOT IN ( SELECT d.driverid FROM drivers d JOIN results r ON d.driverid = r.driverid JOIN races ra ON r.raceid = ra.raceid WHERE ra.name = 'Chinese Grand Prix' )
SELECT Name FROM Tourist_Attractions WHERE How_to_Get_There = 'bus'
SELECT DISTINCT Name FROM WINE WHERE Year < 2000 OR Year > 2010
SELECT LOCATION FROM wrestler GROUP BY LOCATION HAVING COUNT(*) > 2
SELECT Name FROM pilot WHERE Pilot_Id NOT IN (SELECT Winning_Pilot FROM MATCH WHERE Country = 'Australia')
SELECT MediaTypeId, COUNT(*) AS track_count FROM Track GROUP BY MediaTypeId ORDER BY track_count ASC LIMIT 1
SELECT decor, COUNT(*) AS reservation_count FROM Reservations r JOIN Rooms rm ON rm.RoomId = r.Room GROUP BY decor ORDER BY reservation_count ASC LIMIT 1
SELECT a.Name AS actor_name, m.Name AS musical_name FROM actor a JOIN musical m ON a.Musical_ID = m.Musical_ID
SELECT zip_code FROM weather GROUP BY zip_code HAVING AVG(mean_visibility_miles) < 10
SELECT name FROM station WHERE city = 'Palo Alto' AND id NOT IN (SELECT end_station_id FROM trip)
SELECT m.name AS manufacturer, COUNT(p.code) AS product_count FROM manufacturers m JOIN products p ON p.manufacturer = m.code GROUP BY m.name
SELECT name, job FROM Person ORDER BY name
