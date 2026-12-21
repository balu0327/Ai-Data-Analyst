SELECT College FROM match_season GROUP BY College HAVING count(*) >= 2	match_season
SELECT CName FROM COURSE ORDER BY Credits	college_3
SELECT T1.customer_name FROM customers AS T1 JOIN orders AS T2 JOIN order_items AS T3 JOIN products AS T4 ON T1.customer_id = T2.customer_id AND T2.order_id = T3.order_id AND T3.product_id = T4.product_id WHERE T4.product_name = "food" GROUP BY T1.customer_id HAVING count(*) >= 1	tracking_orders
SELECT AVG(Price) , AVG(Cases) FROM WINE WHERE YEAR = 2009 AND Grape = "Zinfandel"	wine_1
SELECT built_year FROM ship GROUP BY built_year ORDER BY count(*) DESC LIMIT 1	ship_1
SELECT Allergy , count(*) FROM Has_allergy GROUP BY Allergy	allergy_1
SELECT Nationality , COUNT(*) FROM pilot GROUP BY Nationality	pilot_record
SELECT DISTINCT T1.name , T1.location , T1.product FROM enzyme AS T1 JOIN medicine_enzyme_interaction AS T2 ON T2.enzyme_id = T1.id WHERE T2.interaction_type = 'inhibitor'	medicine_enzyme_interaction
SELECT T1.firstname , T1.lastname FROM list AS T1 JOIN teachers AS T2 ON T1.classroom = T2.classroom WHERE T2.firstname = "OTHA" AND T2.lastname = "MOYER"	student_1
SELECT CLASS FROM captain GROUP BY CLASS HAVING count(*) > 2	ship_1
SELECT salary FROM salary WHERE YEAR = 2001 ORDER BY salary DESC LIMIT 3;	baseball_1
SELECT count(*) , T1.claim_id FROM Claims AS T1 JOIN Settlements AS T2 ON T1.claim_id = T2.claim_id GROUP BY T1.claim_id ORDER BY T1.Date_Claim_Settled DESC LIMIT 1	insurance_policies
SELECT name , price FROM products WHERE price >= 180 ORDER BY price DESC , name ASC	manufactory_1
SELECT T2.address_id , T1.city FROM Addresses AS T1 JOIN Student_Addresses AS T2 ON T1.address_id = T2.address_id GROUP BY T2.address_id ORDER BY AVG(monthly_rental) DESC LIMIT 1	behavior_monitoring
SELECT T1.document_id FROM Documents AS T1 JOIN Documents_with_expenses AS T2 ON T1.document_id = T2.document_id WHERE T1.document_name LIKE '%s%'	cre_Docs_and_Epenses
SELECT count(*) FROM player	riding_club
SELECT CLASS , count(*) FROM race GROUP BY CLASS	race_track
SELECT DISTINCT T1.name FROM nurse AS T1 JOIN on_call AS T2 ON T1.EmployeeID = T2.nurse	hospital_1
SELECT COUNT (DISTINCT Publication_Date) FROM publication	book_2
SELECT country , count(*) FROM airlines GROUP BY country ORDER BY count(*) DESC	flight_4
SELECT crs_credit , crs_description FROM course WHERE crs_code = 'QM-261'	college_1
SELECT count(*) FROM files WHERE duration LIKE "4:%"	music_1
SELECT * FROM College ORDER BY enr	soccer_2
SELECT count(*) FROM ship	ship_1
SELECT city , GDP FROM city ORDER BY GDP LIMIT 1	city_record
SELECT count(*) FROM farm	farm
SELECT count(DISTINCT major) , count(DISTINCT city_code) FROM student	dorm_1
SELECT T1.name_first , T1.name_last , T1.player_id FROM player AS T1 JOIN player_award AS T2 ON T1.player_id = T2.player_id GROUP BY T1.player_id ORDER BY count(*) DESC LIMIT 3;	baseball_1
SELECT T3.forename , T3.surname FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.name = "Australian Grand Prix" EXCEPT SELECT T3.forename , T3.surname FROM races AS T1 JOIN results AS T2 ON T1.raceid = T2.raceid JOIN drivers AS T3 ON T2.driverid = T3.driverid WHERE T1.name = "Chinese Grand Prix"	formula_1
SELECT Name FROM TOURIST_ATTRACTIONS WHERE How_to_Get_There = "bus"	cre_Theme_park
SELECT DISTINCT Name FROM WINE WHERE YEAR < 2000 OR YEAR > 2010	wine_1
SELECT LOCATION FROM wrestler GROUP BY LOCATION HAVING COUNT(*) > 2	wrestler
SELECT name FROM pilot WHERE pilot_id NOT IN (SELECT Winning_Pilot FROM MATCH WHERE country = 'Australia')	aircraft
SELECT T1.Name FROM MEDIATYPE AS T1 JOIN TRACK AS T2 ON T1.MediaTypeId = T2.MediaTypeId GROUP BY T2.MediaTypeId ORDER BY COUNT(*) ASC LIMIT 1	chinook_1
SELECT T2.decor FROM Reservations AS T1 JOIN Rooms AS T2 ON T1.Room = T2.RoomId GROUP BY T2.decor ORDER BY count(T2.decor) ASC LIMIT 1;	inn_1
SELECT T1.Name , T2.Name FROM actor AS T1 JOIN musical AS T2 ON T1.Musical_ID = T2.Musical_ID	musical
SELECT zip_code FROM weather GROUP BY zip_code HAVING avg(mean_visibility_miles) < 10	bike_1
SELECT name FROM station WHERE city = "Palo Alto" EXCEPT SELECT end_station_name FROM trip GROUP BY end_station_name HAVING count(*) > 100	bike_1
SELECT count(*) , T2.name FROM products AS T1 JOIN manufacturers AS T2 ON T1.Manufacturer = T2.code GROUP BY T2.name	manufactory_1
SELECT name , job FROM Person ORDER BY name	network_2
