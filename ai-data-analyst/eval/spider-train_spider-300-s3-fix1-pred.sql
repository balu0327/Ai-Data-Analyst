SELECT directed_by, COUNT(*) AS film_count FROM film GROUP BY directed_by
SELECT organization_id FROM organizations WHERE organization_id NOT IN (SELECT parent_organization_id FROM organizations WHERE parent_organization_id IS NOT NULL)
SELECT friend FROM PersonFriend WHERE name = 'Alice' AND friend IN (SELECT name FROM Person WHERE gender = 'female')
SELECT Player, Years_Played FROM player
SELECT COUNT(DISTINCT acc_type) AS account_types_count FROM customer
SELECT AVG(enr) AS avg_enrollment FROM College
SELECT SUM(Amount_Payment) AS total_payment FROM Payments
SELECT m.Marketing_Region_Name FROM Marketing_Regions m JOIN Stores s ON m.Marketing_Region_Code = s.Marketing_Region_Code WHERE s.Store_Name = 'Rob Dinning'
SELECT customer_name, customer_id FROM Customers WHERE customer_address LIKE '%TN%'
SELECT s.Fname, s.Major FROM Student s JOIN Has_Allergy ha ON s.StuID = ha.StuID WHERE ha.Allergy = 'Soy'
SELECT DISTINCT pPos AS player_position FROM Tryout
SELECT student_id FROM Student_Course_Attendance JOIN Courses ON Courses.course_id = Student_Course_Attendance.course_id WHERE course_name = 'statistics' ORDER BY date_of_attendance
SELECT a.name AS airport_name, COUNT(r.rid) AS route_count FROM airports a JOIN routes r ON a.apid = r.src_apid GROUP BY a.name
SELECT personal_name FROM Students WHERE student_id NOT IN (SELECT student_id FROM Student_Course_Enrolment)
SELECT COUNT(*) AS draft_copy_count FROM Draft_Copies WHERE document_id = 2
SELECT document_type_code FROM Documents WHERE document_name = 'David CV'
SELECT type FROM institution WHERE founded > 1990 AND enrollment >= 1000
SELECT c.customer_first_name, c.customer_middle_initial, c.customer_last_name, c.customer_id, COUNT(a.account_id) AS account_count FROM Customers c LEFT JOIN Accounts a ON c.customer_id = a.customer_id GROUP BY c.customer_id, c.customer_first_name, c.customer_middle_initial, c.customer_last_name
SELECT investor_id, COUNT(*) AS transaction_count FROM Transactions GROUP BY investor_id
SELECT c.Customer_Details, c.Customer_ID FROM Customers c WHERE c.Customer_ID IN ( SELECT cp.Customer_ID FROM Customer_Policies cp GROUP BY cp.Customer_ID HAVING COUNT(cp.Policy_ID) >= 2 ) AND c.Customer_ID NOT IN ( SELECT s.Customer_Policy_ID FROM Settlements s )
SELECT name FROM Person WHERE age > (SELECT MIN(age) FROM Person WHERE job = 'engineer') ORDER BY age
SELECT COUNT(*) AS city_count FROM (SELECT city FROM airports WHERE country = 'United States' GROUP BY city HAVING COUNT(*) > 3)
SELECT document_name, access_count AS access_count FROM Documents ORDER BY access_count DESC LIMIT 1
SELECT 'no query'
SELECT 'no query'
SELECT DISTINCT TYPE AS vocal_type FROM vocals
SELECT g.guest_first_name, ab.booking_start_date, ab.booking_end_date FROM Apartment_Bookings ab JOIN Guests g ON g.guest_id = ab.guest_id
SELECT amount, donator_name FROM endowment ORDER BY amount DESC LIMIT 1
SELECT Title FROM Songs WHERE Title LIKE '%the%'
SELECT SUM(room_count) AS total_rooms FROM Apartments a JOIN Apartment_Buildings ab ON ab.building_id = a.building_id WHERE ab.building_short_name = 'Columbus Square'
SELECT ClubLocation FROM Club WHERE ClubName = 'Tennis Club'
SELECT crs_description, crs_credit FROM course WHERE crs_code = 'QM-261'
SELECT product_details FROM products
SELECT zip_code, AVG(mean_temperature_f) AS avg_mean_temperature FROM weather WHERE date LIKE '8/%' GROUP BY zip_code
SELECT Advisor, COUNT(*) AS Student_Count FROM Student GROUP BY Advisor
SELECT Vehicle_Flight_number, Date, Pilot FROM flight ORDER BY Altitude
SELECT s.Fname, s.Sex FROM Student s JOIN Has_Allergy ha ON s.StuID = ha.StuID WHERE ha.Allergy = 'Milk' AND s.StuID NOT IN (SELECT StuID FROM Has_Allergy WHERE Allergy = 'Cat')
SELECT player_name, overall_rating FROM Player JOIN Player_Attributes ON Player.player_api_id = Player_Attributes.player_api_id ORDER BY overall_rating DESC LIMIT 3
SELECT Status AS most_common_status FROM roller_coaster GROUP BY Status ORDER BY COUNT(*) DESC LIMIT 1
SELECT Name FROM pilot WHERE Pilot_Id NOT IN (SELECT Winning_Pilot FROM MATCH WHERE Country = 'Australia')
SELECT COUNT(*) AS aircraft_count FROM aircraft WHERE distance BETWEEN 1000 AND 5000
SELECT m.title, MAX(r.stars) AS highest_rating, m.year AS release_year FROM Movie m JOIN Rating r ON m.mID = r.mID WHERE m.year = (SELECT MAX(year) FROM Movie)
SELECT COUNT(*) AS statement_count FROM Statements
SELECT a.Name FROM actor a JOIN musical m ON a.Musical_ID = m.Musical_ID ORDER BY m.Year DESC
SELECT Rank FROM Faculty GROUP BY Rank ORDER BY COUNT(*) ASC LIMIT 1
SELECT d.forename, d.surname, d.driverid FROM drivers d WHERE d.driverid IN ( SELECT r.driverid FROM pitstops r GROUP BY r.driverid HAVING COUNT(r.stop) > 8 ) OR d.driverid IN ( SELECT r.driverid FROM results r GROUP BY r.driverid HAVING COUNT(r.resultid) > 5 )
SELECT SUM(Amount_Settled) AS total_settlement_amount FROM Settlements
SELECT COUNT(DISTINCT Position) AS position_count FROM player
SELECT DISTINCT price_range FROM HOTELS
SELECT 'no query'
SELECT transaction_id FROM TRANSACTIONS WHERE transaction_type_code = 'PUR'
SELECT Budget_Type_Code AS most_common_budget_type FROM Documents_with_Expenses GROUP BY Budget_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT employee_id FROM employees WHERE department_id NOT IN (SELECT department_id FROM employees WHERE manager_id BETWEEN 100 AND 200)
SELECT COUNT(DISTINCT CLASS_SECTION) AS section_count FROM CLASS WHERE CRS_CODE = 'ACCT-211'
SELECT T1.Name FROM Tourist_Attractions T1 JOIN Visits T2 ON T1.Tourist_Attraction_ID = T2.Tourist_Attraction_ID JOIN Visitors T3 ON T2.Tourist_ID = T3.Tourist_ID WHERE T3.Tourist_Details IN ('Vincent', 'Marcelle')
SELECT DISTINCT Name FROM WINE ORDER BY Price
SELECT product_type_code, AVG(product_price) AS average_price FROM Products GROUP BY product_type_code
SELECT team_id, rank FROM team WHERE year = 2014 ORDER BY attendance DESC LIMIT 1
SELECT College, COUNT(*) AS College_Count FROM match_season GROUP BY College ORDER BY College_Count DESC LIMIT 3
SELECT first_name, last_name FROM customer WHERE customer_id = (SELECT customer_id FROM rental ORDER BY rental_date ASC LIMIT 1)
SELECT address FROM shop WHERE shop_id NOT IN (SELECT shop_id FROM happy_hour_member JOIN member ON member.member_id = happy_hour_member.member_id WHERE membership_card = 'Black')
SELECT name, followers FROM user_profiles ORDER BY followers DESC LIMIT 5
SELECT Name FROM climber ORDER BY Points DESC
SELECT FirstName, LastName FROM teachers
SELECT SUM(balance) AS total_balance FROM savings WHERE custid NOT IN (SELECT custid FROM accounts WHERE name = 'Brown')
SELECT document_type_code FROM Documents WHERE document_id = 2
SELECT Major FROM STUDENT GROUP BY Major HAVING COUNT(*) < 3
SELECT artist_name, country FROM artist WHERE artist_name IN (SELECT artist_name FROM song WHERE song_name LIKE '%love%')
SELECT a.name AS airport, COUNT(o.id) AS company_count FROM airport a JOIN operate_company o ON a.id = o.id WHERE o.Principal_activities = 'Airline' GROUP BY a.id, a.name
SELECT T1.Store_Phone, T1.Store_Email_Address FROM Drama_Workshop_Groups AS T1 JOIN Services AS T2 ON T1.Workshop_Group_ID = T2.Workshop_Group_ID
SELECT MAX(r.stars) AS max_stars, m.year AS most_recent_year FROM Rating r JOIN Movie m ON r.mID = m.mID WHERE m.year = (SELECT MAX(year) FROM Movie)
SELECT department_id FROM employees WHERE commission_pct IS NOT NULL GROUP BY department_id HAVING COUNT(*) > 10
SELECT Studio, AVG(Gross_in_dollar) AS avg_gross FROM film GROUP BY Studio HAVING avg_gross > 4500000
SELECT COUNT(*) AS route_count FROM airports a JOIN routes r ON a.apid = r.dst_apid WHERE a.country = 'Canada'
SELECT COUNT(*) AS train_count, time FROM train WHERE origin = 'Chennai' AND destination = 'Guruvayur'
SELECT MAX(g.gradepoint) AS max_gradepoint, MIN(g.gradepoint) AS min_gradepoint FROM Gradeconversion g JOIN Enrolled_in e ON g.lettergrade = e.Grade JOIN Student s ON e.StuID = s.StuID WHERE s.city_code = 'NYC'
SELECT a.fname, a.lname FROM Authors a JOIN Authorship au ON a.authID = au.authID JOIN Inst i ON au.instID = i.instID WHERE i.name = 'University of Oxford'
SELECT COUNT(*) AS patent_outcomes_count FROM Project_Outcomes WHERE outcome_code = 'Patent'
SELECT customer_id, customer_name FROM Customers WHERE customer_address LIKE '%WY%' AND payment_method_code != 'Credit Card'
SELECT COUNT(*) AS total_clubs FROM club
SELECT DISTINCT p.product_name FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id JOIN Customer_Orders co ON co.order_id = oi.order_id GROUP BY p.product_name HAVING COUNT(DISTINCT co.customer_id) >= 2
SELECT DISTINCT donator_name FROM endowment
SELECT e.Delegate, c.County_name FROM election e JOIN county c ON c.County_Id = SUBSTR(e.Counties_Represented, 1, 1)
SELECT ref_product_categories.unit_of_measure, products.product_category_code FROM products JOIN ref_product_categories ON products.product_category_code = ref_product_categories.product_category_code WHERE products.product_name = 'chervil'
SELECT COUNT(*) AS actor_count FROM actor
SELECT Investor FROM entrepreneur GROUP BY Investor HAVING COUNT(*) >= 2
SELECT COUNT(*) AS accepted_students FROM Tryout WHERE decision = 'yes'
SELECT DISTINCT LName FROM Student WHERE StuID IN (SELECT President_Vote FROM Voting_record) AND Advisor = 8741
SELECT dorm_name, gender FROM dorm WHERE student_capacity > 300 OR student_capacity < 100
SELECT COUNT(DISTINCT s_ID) AS student_count FROM advisor
SELECT sex, AVG(age) AS avg_age, MAX(age) AS oldest_age FROM student GROUP BY sex
SELECT Nationality, COUNT(*) AS host_count FROM host GROUP BY Nationality
SELECT name, age FROM Person WHERE gender = 'male' ORDER BY age
SELECT Fname, Lname FROM Faculty WHERE FacID = (SELECT Instructor FROM Course WHERE CName = 'INTRODUCTION TO COMPUTER SCIENCE')
SELECT CName FROM Course ORDER BY Credits
SELECT DISTINCT e.City FROM Employee e JOIN Customer c ON c.SupportRepId = e.EmployeeId WHERE c.PostalCode = '70174'
SELECT MAX(amount_of_transaction) AS max_transaction_amount FROM Transactions
SELECT p.problem_description FROM problems p JOIN staff s ON s.staff_id = p.reported_by_staff_id WHERE s.staff_first_name = 'Christop'
SELECT p.Player_name FROM player p JOIN player_coach pc ON p.Player_ID = pc.Player_ID JOIN coach c ON pc.Coach_ID = c.Coach_ID WHERE c.Rank = 1
SELECT COUNT(DISTINCT BandmateId) AS musician_count FROM Performance JOIN Songs ON Performance.SongId = Songs.SongId JOIN Instruments ON Performance.SongId = Instruments.SongId WHERE Songs.Title = 'Flash'
SELECT MAX(elevation) AS highest_elevation FROM airports WHERE country = 'Iceland'
SELECT Fname, Lname FROM Faculty WHERE FacID IN (SELECT FacID FROM Member_of WHERE DNO = (SELECT DNO FROM Department WHERE DName = 'Computer Science'))
SELECT nationality, COUNT(*) AS constructor_count FROM constructors GROUP BY nationality
SELECT campus FROM campuses WHERE location = 'Northridge' OR location = 'San Francisco'
SELECT * FROM basketball_match
SELECT LName, Age FROM Student WHERE StuID IN ( SELECT StuID FROM Has_Allergy WHERE Allergy = 'Milk' ) AND StuID IN ( SELECT StuID FROM Has_Allergy WHERE Allergy = 'Cat' )
SELECT p.name AS patient_name FROM patient p JOIN undergoes u ON p.ssn = u.patient ORDER BY u.dateundergoes DESC LIMIT 1
SELECT c.company_name FROM culture_company c JOIN book_club b ON b.book_club_id = c.book_club_id WHERE b.publisher = 'Alyson'
SELECT Title FROM Songs WHERE SongId NOT IN (SELECT SongId FROM Vocals WHERE Type = 'lead')
SELECT p.EmployeeID, a.Department FROM Physician p JOIN Affiliated_With a ON p.EmployeeID = a.Physician WHERE a.PrimaryAffiliation = 1
SELECT card_type_code, COUNT(*) AS customer_count FROM Customers_Cards GROUP BY card_type_code
SELECT AVG(j.Age) AS avg_age, AVG(j.Years_working) AS avg_experience, nr.Work_Type FROM journalist j JOIN news_report nr ON j.journalist_ID = nr.journalist_ID GROUP BY nr.Work_Type
SELECT DISTINCT Name FROM WINE WHERE Price > (SELECT MAX(Price) FROM WINE WHERE Winery = 'John Anthony')
SELECT c.first_name, c.last_name, COUNT(i.id) AS order_count FROM customers c JOIN invoices i ON c.id = i.customer_id GROUP BY c.id, c.first_name, c.last_name ORDER BY order_count DESC LIMIT 10
SELECT Position, AVG(Points) AS avg_points FROM player GROUP BY Position
SELECT ab.booking_start_date, ab.booking_end_date FROM Apartment_Bookings ab JOIN Guests g ON g.guest_id = ab.guest_id WHERE g.gender_code = 'Female'
SELECT t.id FROM trip t JOIN station s ON s.id = t.start_station_id WHERE s.dock_count = (SELECT MAX(dock_count) FROM station)
SELECT Name FROM people ORDER BY Date_of_Birth
SELECT first_name, last_name, hire_date FROM employees WHERE department_id = (SELECT department_id FROM employees WHERE first_name = 'Clara' AND last_name = 'Kochhar')
SELECT city FROM city WHERE regional_population > 10000000
SELECT m.Name AS company_name, COUNT(fm.Furniture_ID) AS furniture_count FROM manufacturer m JOIN furniture_manufacte fm ON m.Manufacturer_ID = fm.Manufacturer_ID GROUP BY m.Manufacturer_ID, m.Name
SELECT name FROM enzyme WHERE name LIKE '%ALA%'
SELECT COUNT(*) AS employee_count FROM employee
SELECT pName, HS AS training_hours FROM Player WHERE HS < 1500
SELECT state FROM college WHERE cName IN ( SELECT cName FROM tryout WHERE pPos = 'mid' ) AND cName NOT IN ( SELECT cName FROM tryout WHERE pPos = 'goalie' )
SELECT Rank FROM captain WHERE Class = 'Cutter' INTERSECT SELECT Rank FROM captain WHERE Class = 'Armed schooner'
SELECT COUNT(*) AS employee_count FROM employee WHERE salary BETWEEN 100000 AND 200000
SELECT email_address FROM Students WHERE first_name = 'Emma' AND last_name = 'Rohan'
SELECT COUNT(*) AS available_hotels FROM HOTELS
SELECT International_Passengers, Domestic_Passengers FROM airport WHERE Airport_Name = 'London Heathrow'
SELECT region_name FROM region WHERE region_id NOT IN (SELECT region_id FROM affected_region)
SELECT p.Weight AS weight FROM people p JOIN entrepreneur e ON p.People_ID = e.People_ID ORDER BY e.Money_Requested DESC
SELECT Studio, COUNT(*) AS film_count FROM film GROUP BY Studio
SELECT COUNT(*) AS cinema_count FROM cinema
SELECT up.name, COUNT(t.id) AS tweet_count FROM user_profiles up JOIN tweets t ON up.uid = t.uid GROUP BY up.uid, up.name
SELECT DISTINCT Police_force FROM county_public_safety WHERE Location != 'East'
SELECT student_id FROM Student_Course_Registrations GROUP BY student_id HAVING COUNT(course_id) = (SELECT MIN(course_count) FROM (SELECT COUNT(course_id) AS course_count FROM Student_Course_Registrations GROUP BY student_id))
SELECT t.name FROM tracks t JOIN genres g ON g.id = t.genre_id JOIN media_types mt ON mt.id = t.media_type_id WHERE g.name = 'Rock' AND mt.name = 'MPEG audio file'
SELECT DISTINCT UnitPrice AS distinct_unit_prices FROM TRACK
SELECT SUM(city_population) AS total_residents FROM district ORDER BY city_area DESC LIMIT 3
SELECT staff_details FROM Research_Staff ORDER BY staff_details ASC
SELECT m.Name AS Musical, COUNT(a.Actor_ID) AS Actor_Count FROM actor a JOIN musical m ON a.Musical_ID = m.Musical_ID GROUP BY m.Name
SELECT p.product_name, SUM(oi.product_quantity) AS total_quantity FROM Products p JOIN Order_Items oi ON oi.product_id = p.product_id GROUP BY p.product_name
SELECT AVG(Gold) AS average_gold_medals FROM club_rank
SELECT campusfee FROM campuses AS c JOIN csu_fees AS f ON c.id = f.campus WHERE c.campus = 'San Francisco State University' AND f.year = 2000
SELECT DISTINCT pName FROM Player WHERE pID IN (SELECT pID FROM Tryout) ORDER BY pName
SELECT name FROM races WHERE year = '2017'
SELECT Player, Number_of_matches, Source FROM injury_accident WHERE Injury != 'Knee problem'
SELECT DISTINCT Country FROM manager
SELECT aid FROM aircraft WHERE distance > 1000
SELECT County_name FROM county ORDER BY Population DESC LIMIT 1
SELECT Name, Case_burden FROM county_public_safety ORDER BY Population DESC
SELECT f.title, f.film_id, f.description FROM film f JOIN film_actor fa ON f.film_id = fa.film_id GROUP BY f.film_id ORDER BY COUNT(fa.actor_id) DESC LIMIT 1
SELECT m.Height FROM mountain m JOIN climber c ON m.Mountain_ID = c.Mountain_ID WHERE c.Points = (SELECT MAX(Points) FROM climber)
SELECT COUNT(*) AS total_notes FROM Assessment_Notes
SELECT course_description FROM Courses WHERE course_name = 'database'
SELECT s.LName FROM Student s JOIN Member_of_club m ON s.StuID = m.StuID JOIN Club c ON m.ClubID = c.ClubID WHERE c.ClubName = 'Hopkins Student Enterprises'
SELECT t.name AS train_name FROM train t JOIN route r ON t.id = r.train_id GROUP BY t.id, t.name ORDER BY COUNT(r.station_id) DESC LIMIT 1
SELECT headquarter FROM manufacturers WHERE founder = 'James'
SELECT p.Team, s.Location FROM player p JOIN school s ON p.School_ID = s.School_ID
SELECT unit_of_measure FROM ref_product_categories WHERE product_category_code = 'Herbs'
SELECT Headquarters FROM Companies GROUP BY Headquarters HAVING COUNT(*) > 2
SELECT DISTINCT T1.Title, T1.AlbumId FROM Album AS T1 JOIN Track AS T2 ON T1.AlbumId = T2.AlbumId WHERE T2.UnitPrice > 1
SELECT Software_Platform FROM device GROUP BY Software_Platform ORDER BY COUNT(*) DESC LIMIT 1
SELECT SUM(CASE WHEN first_name = 'Rylan' AND last_name = 'Goodwin' THEN price * lesson_time ELSE 0 END) AS total_lesson_time FROM Lessons L JOIN Customers C ON L.customer_id = C.customer_id
SELECT Studio FROM film EXCEPT SELECT Studio FROM film WHERE Director = 'Walter Hill'
SELECT MAX(fastestlapspeed) AS max_fastest_lap_speed FROM results r JOIN races ra ON ra.raceid = r.raceid WHERE ra.year = 2008 AND ra.name = 'Monaco Grand Prix'
SELECT f_id FROM files ORDER BY duration DESC LIMIT 1
SELECT b.lastname FROM Band b JOIN Performance p ON b.id = p.bandmate JOIN Songs s ON p.songid = s.songid GROUP BY b.lastname ORDER BY COUNT(*) DESC LIMIT 1
SELECT Address FROM Locations WHERE Location_Name = 'UK Gallery'
SELECT p.purchase_details FROM Purchases p JOIN Transactions t ON p.purchase_transaction_id = t.transaction_id WHERE t.amount_of_transaction > 10000
SELECT title, directed_by FROM film
SELECT s.song_name FROM song s JOIN files f ON s.f_id = f.f_id WHERE f.duration LIKE '4:%' OR s.languages = 'english'
SELECT Ref_Shipping_Agents.shipping_agent_name FROM Documents JOIN Ref_Shipping_Agents ON Documents.shipping_agent_code = Ref_Shipping_Agents.shipping_agent_code WHERE Documents.document_id = 2
SELECT COUNT(*) AS club_count FROM Member_of_club m JOIN Student s ON s.StuID = m.StuID WHERE s.Fname = 'Tracy' AND s.LName = 'Kim'
SELECT r.name AS reviewer_name, m.title AS movie_title FROM Reviewer r JOIN Rating ra ON r.rID = ra.rID JOIN Movie m ON m.mID = ra.mID
SELECT m.Name AS member_name, c.Name AS college_name FROM member m JOIN college c ON m.College_ID = c.College_ID
SELECT p.Party, COUNT(e.Delegate) AS Delegate_count FROM election e JOIN party p ON p.Party_ID = e.Party GROUP BY p.Party
SELECT DISTINCT city FROM Addresses WHERE address_id IN (SELECT address_id FROM People_Addresses WHERE person_id IN (SELECT student_id FROM Students))
SELECT Document_ID FROM Documents EXCEPT SELECT Document_ID FROM Documents_with_Expenses
SELECT product_name, product_id FROM products WHERE product_price BETWEEN 600 AND 700
SELECT Kids FROM Reservations WHERE FirstName = 'ROY' AND LastName = 'SWEAZ'
SELECT AVG(credit_score) AS avg_credit_score FROM customer WHERE no_of_loans = 0
SELECT SUM(enr) AS total_enrollment FROM College WHERE cName NOT IN (SELECT cName FROM Tryout WHERE pPos = 'goalie')
SELECT a.Aircraft, COUNT(m.Winning_Aircraft) AS award_count FROM aircraft a JOIN match m ON a.Aircraft_ID = m.Winning_Aircraft GROUP BY a.Aircraft_ID, a.Aircraft
SELECT DISTINCT p.StagePosition FROM Performance p JOIN Band b ON b.Id = p.Bandmate WHERE b.Firstname = 'Solveig'
SELECT Position, COUNT(*) AS player_count FROM match_season GROUP BY Position
SELECT MAX(Major) AS largest_major FROM Student
SELECT b.firstname, b.lastname FROM Band b JOIN Performance p ON b.id = p.bandmate JOIN Songs s ON s.SongId = p.SongId WHERE s.Title = 'Badlands'
SELECT Product_Name FROM Products GROUP BY Product_Name HAVING AVG(Product_Price) < 1000000
SELECT s.Name FROM storm s WHERE s.Storm_ID NOT IN (SELECT a.Storm_ID FROM affected_region a GROUP BY a.Storm_ID HAVING COUNT(*) >= 2)
SELECT date_of_enrolment FROM Student_Course_Enrolment JOIN Courses ON Student_Course_Enrolment.course_id = Courses.course_id WHERE course_name = 'Spanish'
SELECT p.title FROM papers p JOIN authorship a ON p.paperID = a.paperID JOIN authors au ON a.authID = au.authID WHERE au.fname = 'Olin' AND au.lname = 'Shivers'
SELECT COUNT(*) AS characteristic_count FROM Product_Characteristics pc JOIN Products p ON p.product_id = pc.product_id WHERE p.product_name = 'laurel'
SELECT COUNT(*) AS paper_count FROM papers p JOIN authorship a ON p.paperID = a.paperID JOIN inst i ON a.instID = i.instID WHERE i.name = 'University of Pennsylvania'
SELECT cName, COUNT(*) AS student_count FROM Tryout GROUP BY cName ORDER BY student_count DESC
SELECT product_price FROM products WHERE product_id NOT IN (SELECT product_id FROM complaints)
SELECT p.Date_of_Birth FROM people p JOIN entrepreneur e ON e.People_ID = p.People_ID WHERE e.Investor IN ('Simon Woodroffe', 'Peter Jones')
SELECT vg.GName FROM Video_Games vg JOIN Plays_Games pg ON vg.GameID = pg.GameID GROUP BY vg.GameID, vg.GName HAVING SUM(pg.Hours_Played) >= 1000
SELECT Type, COUNT(*) AS ship_count FROM ship GROUP BY Type
SELECT zip_code FROM weather GROUP BY zip_code HAVING AVG(mean_visibility_miles) < 10
SELECT Name FROM pilot ORDER BY Age DESC
SELECT sex, AVG(age) AS avg_age FROM Student GROUP BY sex
SELECT product_category_code, typical_buying_price FROM Products WHERE product_name = 'cumin'
SELECT name, lat, city FROM station ORDER BY lat ASC LIMIT 1
SELECT state, acc_type, credit_score FROM customer WHERE no_of_loans = 0
SELECT p.party_name, COUNT(m.Member_ID) AS member_count FROM member m JOIN party p ON m.Party_ID = p.Party_ID GROUP BY p.party_name
SELECT Actual_Delivery_Date FROM Customer_Orders JOIN Order_Items ON Customer_Orders.Order_ID = Order_Items.Order_ID WHERE Order_Items.Order_Quantity = '1'
SELECT name, origin, owner FROM program
SELECT rID FROM Reviewer WHERE name = 'Daniel Lewis'
SELECT MAX(date_moved_in) AS last_move_in_date FROM Residents
SELECT AVG(pages_per_minute_color) AS avg_pages_per_minute_color FROM product
SELECT decor, AVG(basePrice) AS avg_price, MIN(basePrice) AS min_price FROM Rooms GROUP BY decor
SELECT name FROM student WHERE id NOT IN (SELECT id FROM takes WHERE course_id IN (SELECT course_id FROM course WHERE title LIKE '%Biology%'))
SELECT COUNT(*) AS store_count FROM store
SELECT SUM(c.Amount_Claimed) AS total_amount_claimed FROM Claim_Headers c JOIN Claims_Documents d ON d.Claim_ID = c.Claim_Header_ID WHERE d.Created_Date = (SELECT MAX(Created_Date) FROM Claims_Documents)
SELECT Police_force, COUNT(*) AS county_count FROM county_public_safety GROUP BY Police_force
SELECT Status, COUNT(*) AS roller_coaster_count FROM roller_coaster GROUP BY Status
SELECT customer_id FROM Orders WHERE order_status = 'On Road' INTERSECT SELECT customer_id FROM Orders WHERE order_status = 'Shipped'
SELECT DISTINCT d.driverid, d.nationality FROM drivers d JOIN laptimes l ON d.driverid = l.driverid WHERE l.milliseconds > 100000
SELECT r.name FROM Reviewer r JOIN Rating rr ON r.rID = rr.rID WHERE rr.ratingDate IS NULL
SELECT Ref_Budget_Codes.Budget_Type_Code, Ref_Budget_Codes.Budget_Type_Description, Documents_with_Expenses.Document_ID FROM Documents_with_Expenses JOIN Ref_Budget_Codes ON Documents_with_Expenses.Budget_Type_Code = Ref_Budget_Codes.Budget_Type_Code
SELECT COUNT(DISTINCT incident_type_code) AS distinct_incident_type_count FROM Behavior_Incident
SELECT DISTINCT c.FirstName FROM Customer c JOIN Invoice i ON c.CustomerId = i.CustomerId WHERE c.Country = 'Brazil'
SELECT COUNT(*) AS service_count FROM services
SELECT email_address, date_of_birth FROM Customers WHERE first_name = 'Carole'
SELECT Publisher FROM publication ORDER BY Price DESC LIMIT 1
SELECT Fname FROM Student ORDER BY Age DESC
SELECT COUNT(*) AS unused_color_count FROM ref_colors WHERE color_code NOT IN (SELECT color_code FROM products)
SELECT StuID FROM Student EXCEPT SELECT StuID FROM SportsInfo
SELECT DISTINCT m.Position FROM match_season m JOIN country c ON c.Country_id = m.Country WHERE c.Capital = 'Dublin'
SELECT MIN(Crime_rate) AS min_crime_rate, MAX(Crime_rate) AS max_crime_rate FROM county_public_safety
SELECT COUNT(*) AS us_company_count FROM company WHERE Headquarters = 'USA'
SELECT a.name, c.balance AS checking_balance, s.balance AS savings_balance, (c.balance + s.balance) AS total_balance FROM accounts a JOIN checking c ON a.custid = c.custid JOIN savings s ON a.custid = s.custid WHERE s.balance < c.balance
SELECT problem_log_id, problem_id FROM problem_log ORDER BY log_entry_date ASC LIMIT 1
SELECT Name FROM WINE WHERE YEAR < (SELECT MIN(YEAR) FROM WINE WHERE Winery = 'Brander')
SELECT name FROM races WHERE time > '12:00:00' OR time < '09:00:00'
SELECT f.directed_by, SUM(s.Show_times_per_day) AS total_show_times FROM film f JOIN schedule s ON f.Film_ID = s.Film_ID GROUP BY f.directed_by ORDER BY total_show_times DESC LIMIT 1
SELECT p.Party_Theme, h.Name FROM party p JOIN party_host ph ON p.Party_ID = ph.Party_ID JOIN host h ON h.Host_ID = ph.Host_ID WHERE p.Number_of_hosts > 20
SELECT customer_details AS name FROM customers UNION SELECT staff_details AS name FROM staff
SELECT COUNT(*) AS characteristic_count FROM Product_Characteristics pc JOIN Products p ON p.product_id = pc.product_id WHERE p.product_name = 'sesame'
SELECT artist.gender, artist.artist_name FROM artist JOIN song ON artist.artist_name = song.artist_name ORDER BY song.resolution ASC LIMIT 1
SELECT m.name AS manufacturer, COUNT(p.code) AS product_count FROM manufacturers m JOIN products p ON p.manufacturer = m.code GROUP BY m.code, m.name
SELECT a.amenity_name FROM dorm_amenity a JOIN has_amenity ha ON ha.amenid = a.amenid JOIN dorm d ON d.dormid = ha.dormid WHERE d.dorm_name = 'Anonymous Donor Hall' ORDER BY a.amenity_name
SELECT Membership_card AS card_type, COUNT(*) AS member_count FROM member GROUP BY Membership_card HAVING COUNT(*) > 5
SELECT a.Title AS album_title, a.AlbumId AS album_id, COUNT(t.TrackId) AS track_count FROM Album a JOIN Track t ON a.AlbumId = t.AlbumId GROUP BY a.AlbumId, a.Title
SELECT d.headquartered_city FROM district d JOIN store_district sd ON d.district_id = sd.district_id JOIN store s ON sd.store_id = s.store_id WHERE s.store_name = 'Blackville'
SELECT COUNT(*) AS room_count FROM Rooms WHERE RoomId NOT IN (SELECT Room FROM Reservations)
SELECT COUNT(*) AS county_count FROM county
SELECT product_name FROM products WHERE product_category_code = 'Spices'
SELECT COUNT(*) AS route_count FROM airports a JOIN routes r ON a.apid = r.dst_apid WHERE a.country = 'Canada'
SELECT DISTINCT a.name FROM web_client_accelerator a JOIN accelerator_compatible_browser acb ON acb.accelerator_id = a.id JOIN browser b ON b.id = acb.browser_id WHERE b.market_share > 15
SELECT song_name FROM song WHERE genre_is = 'modern' OR languages = 'english'
SELECT date_joined_staff AS join_date FROM Staff WHERE first_name = 'Janessa' AND last_name = 'Sawayn'
SELECT c.title, i.name FROM course c JOIN teaches t ON c.course_id = t.course_id JOIN instructor i ON t.id = i.id WHERE t.year = 2008 ORDER BY c.title, i.name
SELECT Name FROM editor ORDER BY Age ASC LIMIT 1
SELECT COUNT(*) AS customer_count FROM Customer_Addresses ca JOIN Addresses a ON a.address_id = ca.address_id WHERE a.city = 'Lake Geovannyton'
SELECT name FROM products WHERE price <= 200
SELECT name, custid FROM accounts WHERE custid IN (SELECT custid FROM checking WHERE balance < (SELECT MAX(balance) FROM checking))
SELECT Room FROM Faculty WHERE Rank = 'Professor' AND Building = 'NEB'
SELECT SUM(s.salary) AS total_earnings FROM salary s JOIN player p ON p.player_id = s.player_id WHERE p.name_first = 'Len' AND p.name_last = 'Barker' AND s.year BETWEEN 1985 AND 1990
SELECT circuitid, LOCATION FROM circuits WHERE country IN ('France', 'Belgium')
SELECT b.name AS browser, a.name AS accelerator, ac.compatible_since_year FROM accelerator_compatible_browser ac JOIN browser b ON b.id = ac.browser_id JOIN web_client_accelerator a ON a.id = ac.accelerator_id ORDER BY ac.compatible_since_year DESC
SELECT Document_ID FROM Documents_with_Expenses WHERE Budget_Type_Code = 'SF'
SELECT u.Primary_conference FROM university u JOIN basketball_match bm ON u.School_ID = bm.School_ID ORDER BY CAST(REPLACE(bm.ACC_Percent, '.', '') AS REAL) ASC LIMIT 1
SELECT followers FROM user_profiles
SELECT project_details FROM Projects WHERE project_id NOT IN (SELECT project_id FROM Project_Staff WHERE role_code = 'researcher')
SELECT customer_id FROM Customers EXCEPT SELECT customer_id FROM Accounts
SELECT COUNT(*) AS reservation_count FROM Reservations WHERE FirstName = 'ROY' AND LastName = 'SWEAZY'
SELECT name, TIME, service FROM train
SELECT city, COUNT(*) AS airport_count FROM airports WHERE country = 'United States' GROUP BY city ORDER BY airport_count DESC
SELECT a.country, al.name AS airline, COUNT(r.rid) AS route_count FROM airports a JOIN routes r ON a.apid = r.dst_apid JOIN airlines al ON al.alid = r.alid GROUP BY a.country, al.name ORDER BY a.country, al.name
SELECT product_id AS top_product_id FROM Product_Suppliers ORDER BY total_amount_purchased DESC LIMIT 3
SELECT p.Name FROM people p JOIN debate_people dp ON p.People_ID = dp.Affirmative JOIN debate d ON dp.Debate_ID = d.Debate_ID WHERE d.Num_of_Audience > 200
SELECT SUM(e.Money_Requested) AS total_money_requested FROM entrepreneur e JOIN people p ON p.People_ID = e.People_ID WHERE p.Height > 1.85
SELECT c.County_name FROM county c JOIN election e ON c.Zip_code IN (SELECT TRIM(SUBSTR(Counties_Represented, 1, INSTR(Counties_Represented, ' ') - 1)) AS Zip_code FROM election) GROUP BY c.County_name HAVING COUNT(e.Delegate) >= 2
SELECT s.name AS station_name, COUNT(ts.train_id) AS train_count FROM station s JOIN train_station ts ON s.station_id = ts.station_id GROUP BY s.station_id, s.name
SELECT a.activity_name, COUNT(fp.FacID) AS faculty_count FROM Faculty_Participates_in fp JOIN Activity a ON fp.actid = a.actid GROUP BY a.actid, a.activity_name
SELECT b.Firstname, b.Lastname FROM Band b JOIN Performance p ON b.Id = p.Bandmate GROUP BY b.Id, b.Firstname, b.Lastname ORDER BY COUNT(p.SongId) DESC LIMIT 1
SELECT card_id, customer_id, card_type_code, card_number FROM Customers_Cards
SELECT AVG(Total_Passengers) AS avg_passengers, MAX(Total_Passengers) AS max_passengers FROM station WHERE Location IN ('London', 'Glasgow')
SELECT s.Shop_Name FROM shop s JOIN stock st ON s.Shop_ID = st.Shop_ID GROUP BY s.Shop_ID, s.Shop_Name ORDER BY COUNT(DISTINCT st.Device_ID) DESC LIMIT 1
SELECT Fname, Lname FROM Student WHERE Major = 600
SELECT a.Aircraft FROM aircraft a JOIN match m ON a.Aircraft_ID = m.Winning_Aircraft GROUP BY a.Aircraft_ID, a.Aircraft HAVING COUNT(m.Round) >= 2
SELECT DISTINCT Position FROM match_season WHERE College IN ('UCLA', 'Duke')
SELECT department_id FROM employees GROUP BY department_id HAVING COUNT(*) >= 4
SELECT campusfee FROM campuses AS c JOIN csu_fees AS f ON c.id = f.campus WHERE c.campus = 'San Jose State University' AND f.year = 2000
SELECT Employee_ID FROM Employees EXCEPT SELECT Destroyed_by_Employee_ID FROM Documents_to_be_destroyed
SELECT DISTINCT s.Name FROM Scientists s JOIN AssignedTo a ON s.SSN = a.Scientist
SELECT COUNT(*) AS book_club_count FROM book_club
SELECT MAX(T1.fastestlapspeed) AS max_fastest_lap_speed FROM results AS T1 JOIN races AS T2 ON T1.raceid = T2.raceid WHERE T2.name = 'Monaco Grand Prix' AND T2.year = 2008
SELECT a.personal_name, a.family_name, a.author_id FROM Course_Authors_and_Tutors a JOIN Courses c ON a.author_id = c.author_id GROUP BY a.author_id ORDER BY COUNT(c.course_id) DESC LIMIT 1
SELECT SUM(Spent) AS total_spent FROM Student s JOIN Visits_Restaurant v ON s.StuID = v.StuID WHERE s.Fname = 'Linda' AND s.LName = 'Smith'
SELECT Label FROM Albums GROUP BY Label ORDER BY COUNT(*) DESC LIMIT 1
SELECT hire_date FROM employees WHERE first_name NOT LIKE '%M%'
SELECT campus FROM campuses WHERE id IN (SELECT campus FROM faculty WHERE year = 2004 GROUP BY campus HAVING SUM(faculty) BETWEEN 600 AND 1000)
SELECT * FROM employees WHERE first_name LIKE '%D%' OR first_name LIKE '%S%' ORDER BY salary DESC
SELECT Room FROM FACULTY WHERE Rank = 'Professor' AND Building = 'NEB'
SELECT name FROM club ORDER BY name DESC
SELECT name, email FROM user_profiles WHERE followers = (SELECT MIN(followers) FROM user_profiles)
