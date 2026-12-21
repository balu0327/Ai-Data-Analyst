SELECT a.id, a.name, a.gender FROM architect a WHERE a.id IN ( SELECT architect_id FROM bridge GROUP BY architect_id HAVING COUNT(*) >= 2 ) OR a.id IN ( SELECT architect_id FROM mill GROUP BY architect_id HAVING COUNT(*) >= 1 )
SELECT COUNT(DISTINCT Advisor) AS advisor_count FROM Student
SELECT name, location FROM track
SELECT customer_phone, customer_email FROM Customers WHERE customer_first_name = 'Aniyah' AND customer_last_name = 'Feest'
SELECT store_id FROM inventory GROUP BY store_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT country, COUNT(*) AS active_airline_count FROM airlines WHERE active = 'Y' GROUP BY country ORDER BY active_airline_count DESC LIMIT 1
SELECT name, dept_name FROM student ORDER BY tot_cred
SELECT SUM(SportsInfo.HoursPerWeek) AS total_hours_per_week, SUM(SportsInfo.GamesPlayed) AS number_of_games_played FROM Student JOIN SportsInfo ON Student.StuID = SportsInfo.StuID WHERE Student.Fname = 'David' AND Student.LName = 'Shieber'
SELECT vehicle_details FROM Vehicles WHERE vehicle_id = 1
SELECT COUNT(*) AS male_class_senator_votes FROM Student s JOIN Voting_record v ON s.StuID = v.StuID WHERE s.Sex = 'M' AND v.Election_Cycle = 'Fall' AND v.Class_Senator_Vote IS NOT NULL
SELECT c.Company_name FROM culture_company c JOIN book_club b ON b.book_club_id = c.book_club_id WHERE b.Publisher = 'Alyson'
SELECT DISTINCT title FROM Movie WHERE year > 2000 UNION SELECT DISTINCT T1.title FROM Movie AS T1 JOIN Rating AS T2 ON T1.mID = T2.mID JOIN Reviewer AS T3 ON T2.rID = T3.rID WHERE T3.name = 'Brittany Harris'
SELECT p.party_name FROM party p JOIN member m ON p.party_id = m.party_id GROUP BY p.party_id, p.party_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) AS student_count FROM Tryout WHERE decision = 'yes'
SELECT Total_Points AS total_points FROM gymnast ORDER BY total_points DESC
SELECT pName FROM Player WHERE HS BETWEEN 500 AND 1500
SELECT name, followers FROM user_profiles ORDER BY followers DESC
SELECT staff_name FROM staff JOIN staff_department_assignments ON staff.staff_id = staff_department_assignments.staff_id GROUP BY staff_name HAVING COUNT(staff_department_assignments.job_title_code) > 1
SELECT product_category_description FROM ref_product_categories WHERE product_category_code = 'Spices'
SELECT p.player_name FROM Player p JOIN Player_Attributes pa ON p.player_api_id = pa.player_api_id WHERE pa.overall_rating > (SELECT AVG(overall_rating) FROM Player_Attributes)
SELECT e.first_name, e.last_name, e.salary FROM employees e JOIN departments d ON e.department_id = d.department_id JOIN locations l ON d.location_id = l.location_id WHERE l.city = 'London'
SELECT v.Type FROM Vocals v JOIN Songs s ON s.SongId = v.SongId JOIN Band b ON b.Id = v.Bandmate WHERE b.Firstname = 'Solveig' AND s.Title = 'A Bar in Amsterdam'
SELECT d.dept_name, AVG(s.stu_gpa) AS avg_gpa FROM student s JOIN department d ON s.dept_code = d.dept_code GROUP BY d.dept_name ORDER BY avg_gpa DESC LIMIT 1
SELECT Name FROM WINE WHERE YEAR < (SELECT MIN(YEAR) FROM WINE WHERE Winery = 'Brander')
SELECT T1.Name, T1.Description, T1.How_to_Get_There FROM Tourist_Attractions T1 JOIN Staff T2 ON T2.Tourist_Attraction_ID = T1.Tourist_Attraction_ID JOIN Royal_Family T3 ON T3.Royal_Family_ID = T2.Tourist_Attraction_ID
SELECT Document_Type_Code FROM Ref_Document_Types WHERE Document_Type_Name = 'Paper'
SELECT bname AS branch_name FROM bank ORDER BY no_of_customers DESC LIMIT 1
SELECT name FROM PersonFriend WHERE friend = 'Zach' AND name IN (SELECT name FROM Person WHERE gender = 'female')
SELECT p.name_first, p.name_last, p.player_id FROM player p JOIN manager_award ma ON p.player_id = ma.player_id GROUP BY p.player_id ORDER BY COUNT(ma.award_id) DESC LIMIT 1
SELECT COUNT(*) AS film_count FROM film
SELECT DISTINCT driverid FROM pitstops WHERE duration > (SELECT MIN(duration) FROM pitstops WHERE raceid = 841)
SELECT text FROM tweets ORDER BY createdate
SELECT b.Title FROM book b JOIN publication p ON b.Book_ID = p.Book_ID ORDER BY p.Price DESC
SELECT COUNT(DISTINCT rating) AS rating_count FROM film
SELECT ca.author_id, ca.address_line_1 FROM Course_Authors_and_Tutors ca JOIN Courses c ON ca.author_id = c.author_id GROUP BY ca.author_id, ca.address_line_1 HAVING COUNT(c.course_id) >= 2
SELECT COUNT(*) AS king_bed_room_count FROM Rooms WHERE bedType = 'King'
SELECT text_of_notes FROM Assessment_Notes WHERE teacher_id IN (SELECT teacher_id FROM Teachers WHERE last_name = 'Schuster')
SELECT first_name, last_name FROM employees WHERE salary > (SELECT salary FROM employees WHERE employee_id = 163)
SELECT ClubName FROM Club WHERE ClubID IN (SELECT ClubID FROM Member_of_club WHERE StuID IN (SELECT StuID FROM Student WHERE city_code = 'HOU'))
SELECT COUNT(*) AS course_count FROM course WHERE course_id NOT IN (SELECT course_id FROM prereq)
SELECT Product_Type_Code FROM Products GROUP BY Product_Type_Code HAVING COUNT(*) >= 2
SELECT name FROM student WHERE id NOT IN (SELECT id FROM takes WHERE course_id IN (SELECT course_id FROM course WHERE title LIKE '%Biology%'))
SELECT name, openning_year, capacity FROM cinema
SELECT mascot FROM school WHERE enrollment > (SELECT AVG(enrollment) FROM school)
SELECT zip_code FROM weather GROUP BY zip_code HAVING MAX(max_dew_point_f) < 70
SELECT dept_name, AVG(salary) AS avg_salary FROM instructor GROUP BY dept_name ORDER BY avg_salary DESC LIMIT 1
SELECT Party_Theme FROM party ORDER BY Number_of_hosts ASC
SELECT title FROM course WHERE course_id IN (SELECT prereq_id FROM prereq WHERE course_id = (SELECT course_id FROM course WHERE title = 'International Finance'))
SELECT COUNT(DISTINCT Country) AS country_count FROM climber
SELECT Ref_Document_Types.Document_Type_Name FROM Ref_Document_Types JOIN All_Documents ON Ref_Document_Types.Document_Type_Code = All_Documents.Document_Type_Code WHERE All_Documents.Document_Name = 'How to read a book'
SELECT COUNT(*) AS active_customer_count FROM customer WHERE active = 1
SELECT role_code FROM Employees GROUP BY role_code HAVING COUNT(*) >= 3
SELECT color_description FROM ref_colors
SELECT Product_Price FROM Products WHERE Product_Name IN ('Dining', 'Trading Policy')
SELECT name FROM instructor WHERE salary > (SELECT MIN(salary) FROM instructor WHERE dept_name = 'Biology')
SELECT birth_country, COUNT(*) AS player_count FROM player GROUP BY birth_country ORDER BY player_count ASC LIMIT 3
SELECT Area, County FROM APPELLATIONS
SELECT AVG(Num_of_Factories) AS avg_factories FROM manufacturer WHERE Num_of_Shops > 20
SELECT StuID FROM SportsInfo GROUP BY StuID HAVING MIN(HoursPerWeek) > 10
SELECT COUNT(*) AS member_count FROM Club c JOIN Member_of_club m ON c.ClubID = m.ClubID JOIN Student s ON m.StuID = s.StuID WHERE c.ClubName = 'Bootup Baltimore' AND s.Age < 18
SELECT Flag, COUNT(*) AS ship_count FROM Ship GROUP BY Flag
SELECT COUNT(DISTINCT rating) AS rating_count FROM film
SELECT COUNT(*) AS scientist_count FROM scientists
SELECT COUNT(*) AS school_count FROM school
SELECT a.lname FROM Authors a JOIN Authorship au ON a.authID = au.authID GROUP BY a.authID, a.lname ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.name AS genre_name, c.category_id, COUNT(fc.film_id) AS film_count FROM category c JOIN film_category fc ON c.category_id = fc.category_id GROUP BY c.category_id, c.name
SELECT name_first, name_last FROM player WHERE death_year IS NULL
SELECT m.Name, p.Date FROM member m JOIN member_attendance ma ON ma.Member_ID = m.Member_ID JOIN performance p ON p.Performance_ID = ma.Performance_ID ORDER BY p.Attendance DESC
SELECT a.Famous_Title FROM artist a JOIN volume v ON a.Artist_ID = v.Artist_ID WHERE v.Weeks_on_Top > 2
SELECT emp_fname, emp_lname FROM employee e JOIN professor p ON e.emp_num = p.emp_num WHERE p.dept_code = 'HIST' AND p.emp_num NOT IN (SELECT prof_num FROM CLASS)
SELECT DISTINCT i.Investor_details FROM Investors i JOIN Transactions t ON i.investor_id = t.investor_id WHERE t.share_count > 100
SELECT DISTINCT s.Fname, s.Lname FROM Student s JOIN SportsInfo si ON s.StuID = si.StuID WHERE si.SportName IN ('Football', 'Lacrosse')
SELECT date_of_enrolment, date_of_completion FROM Student_Course_Enrolment
SELECT COUNT(*) AS problem_count FROM problems p JOIN product pr ON pr.product_id = p.product_id WHERE pr.product_name = 'voluptatem'
SELECT COUNT(role_code) AS role_count FROM staff_roles
SELECT minister FROM party WHERE took_office > '1961' OR took_office < '1959'
SELECT Nationality AS nation FROM ship GROUP BY Nationality HAVING COUNT(*) > 2
SELECT p.Weight AS weight FROM people p JOIN entrepreneur e ON p.People_ID = e.People_ID ORDER BY e.Money_Requested DESC
SELECT grade, COUNT(DISTINCT classroom) AS classroom_count, COUNT(*) AS student_count FROM list GROUP BY grade
SELECT Headquarters, COUNT(*) AS company_count FROM company GROUP BY Headquarters
SELECT Document_ID, Date_in_Location_From, Date_in_Locaton_To FROM Document_Locations
SELECT MAX(elevation) AS max_elevation FROM airports WHERE country = 'Iceland'
SELECT Name FROM wine WHERE Year = 2008
SELECT a.lname FROM Authors a JOIN Authorship au ON a.authID = au.authID GROUP BY a.authID, a.lname ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.Name AS member_name, b.Name AS branch_name FROM member m JOIN membership_register_branch mrb ON m.Member_ID = mrb.Member_ID JOIN branch b ON b.Branch_ID = mrb.Branch_ID ORDER BY mrb.Register_Year
SELECT DISTINCT cl.brand FROM camera_lens cl JOIN photos p ON cl.id = p.camera_lens_id JOIN mountain m ON p.mountain_id = m.id WHERE m.range = 'Toubkal Atlas' INTERSECT SELECT DISTINCT cl.brand FROM camera_lens cl JOIN photos p ON cl.id = p.camera_lens_id JOIN mountain m ON p.mountain_id = m.id WHERE m.range = 'Lasta Massif'
SELECT login_name, family_name FROM Course_Authors_and_Tutors
SELECT i.name AS institution_name FROM authors a JOIN authorship au ON a.authid = au.authid JOIN inst i ON au.instid = i.instid WHERE a.fname = 'Katsuhiro' AND a.lname = 'Ueno'
SELECT MAX(gradepoint) AS max_grade_point, MIN(gradepoint) AS min_grade_point FROM Gradeconversion
SELECT How_to_Get_There AS transportation_method, COUNT(*) AS visit_count FROM Tourist_Attractions GROUP BY How_to_Get_There ORDER BY visit_count DESC LIMIT 1
SELECT name FROM buildings WHERE Status = 'on-hold' ORDER BY Stories ASC
SELECT vs.Visit_Date, vs.Visit_Details FROM Visitors v JOIN Visits vs ON v.Tourist_ID = vs.Tourist_ID WHERE v.Tourist_Details = 'Vincent'
SELECT name FROM program ORDER BY launch DESC LIMIT 1
SELECT p.Name FROM Physician p JOIN Affiliated_With a1 ON p.EmployeeID = a1.Physician JOIN Affiliated_With a2 ON p.EmployeeID = a2.Physician WHERE a1.Department = 3 AND a2.Department = 2
SELECT s.staff_first_name, s.staff_last_name FROM staff s JOIN problems p ON p.reported_by_staff_id = s.staff_id JOIN product pr ON pr.product_id = p.product_id WHERE pr.product_name = 'rem' AND s.staff_id NOT IN ( SELECT s2.staff_id FROM staff s2 JOIN problems p2 ON p2.reported_by_staff_id = s2.staff_id JOIN product pr2 ON pr2.product_id = p2.product_id WHERE pr2.product_name = 'aut' )
SELECT a.name, c.balance AS checking_balance, s.balance AS savings_balance FROM accounts a LEFT JOIN checking c ON a.custid = c.custid LEFT JOIN savings s ON a.custid = s.custid
SELECT DISTINCT source_system_code FROM CMI_Cross_References WHERE source_system_code LIKE '%en%'
SELECT customer_status_code, COUNT(*) AS customer_count FROM Customers GROUP BY customer_status_code
SELECT city_code, COUNT(*) AS student_count FROM student GROUP BY city_code HAVING COUNT(*) > 1
SELECT COUNT(DISTINCT dst_apid) AS destination_airport_count FROM routes JOIN airlines ON airlines.alid = routes.alid WHERE airlines.name = 'American Airlines'
SELECT name FROM instructor WHERE dept_name = 'Statistics' ORDER BY salary ASC LIMIT 1
SELECT COUNT(*) AS state_count FROM (SELECT state FROM College GROUP BY state HAVING enr < (SELECT AVG(enr) FROM College))
SELECT driverid, stop FROM pitstops WHERE driverid IN ( SELECT driverid FROM pitstops WHERE raceid = 841 ) AND duration < ( SELECT MIN(duration) FROM pitstops WHERE raceid = 841 )
SELECT COUNT(DISTINCT town_city) AS city_count FROM addresses WHERE state_province_county = 'Colorado'
SELECT 'no query'
SELECT Name FROM county_public_safety ORDER BY Population DESC
SELECT title FROM Movie WHERE mID NOT IN (SELECT mID FROM Rating JOIN Reviewer ON Rating.rID = Reviewer.rID WHERE Reviewer.name = 'Chris Jackson')
SELECT g.Grape FROM grapes g JOIN wine w ON w.Grape = g.Grape WHERE g.Color = 'White' AND w.Score > 90 GROUP BY g.Grape HAVING COUNT(w.No) > 0
SELECT phone_number FROM customers UNION SELECT phone_number FROM staff
SELECT COUNT(*) AS total_airlines FROM airlines
SELECT f.Title, fe.Type FROM film f JOIN film_market_estimation fe ON f.Film_ID = fe.Film_ID
SELECT AVG(Num_of_Audience) AS average_audience FROM festival_detail
SELECT Employee_ID FROM Employees EXCEPT SELECT Destruction_Authorised_by_Employee_ID FROM Documents_to_be_destroyed
SELECT f.Title FROM film f JOIN film_market_estimation fme ON fme.Film_ID = f.Film_ID ORDER BY fme.High_Estimate DESC LIMIT 1
SELECT name, price FROM products WHERE price >= 180 ORDER BY price DESC, name ASC
SELECT SUM(enr) AS total_enrollment FROM College WHERE cName NOT IN (SELECT cName FROM Tryout WHERE pPos = 'goalie')
SELECT a.Aircraft FROM aircraft a JOIN airport_aircraft aa ON a.Aircraft_ID = aa.Aircraft_ID JOIN airport ap ON aa.Airport_ID = ap.Airport_ID WHERE ap.Airport_Name = 'London Gatwick'
SELECT stu_fname FROM student WHERE stu_num IN (SELECT stu_num FROM enroll GROUP BY stu_num HAVING COUNT(*) = 1)
SELECT c.Name FROM city c JOIN county_public_safety cps ON c.County_ID = cps.County_ID WHERE cps.County_ID = (SELECT County_ID FROM county_public_safety ORDER BY Police_officers DESC LIMIT 1)
SELECT gtype AS game_type, COUNT(*) AS game_count FROM Video_games GROUP BY gtype ORDER BY game_count ASC LIMIT 1
SELECT title FROM item WHERE i_id IN ( SELECT i_id FROM review WHERE rating > 8 ) AND i_id IN ( SELECT i_id FROM review WHERE rating < 5 )
SELECT Name FROM ship WHERE Nationality != 'United States'
SELECT role_name, role_description FROM ROLES WHERE role_code = 'MG'
SELECT a.address FROM address a JOIN staff s ON s.address_id = a.address_id WHERE s.first_name = 'ELSA'
SELECT COUNT(*) AS stadium_count FROM stadium
SELECT DISTINCT payment_method_code FROM Invoices
SELECT composer FROM tracks WHERE name = 'Fast As a Shark'
SELECT s.statement_details, d.document_name FROM Statements s JOIN Documents d ON s.statement_id = d.project_id WHERE s.statement_details = 'Private Project'
SELECT DISTINCT building FROM Faculty
SELECT p.Party FROM party p LEFT JOIN election e ON p.Party_ID = e.Party WHERE e.Party IS NULL
SELECT s.student_details FROM Students s JOIN Student_Course_Registrations scr ON s.student_id = scr.student_id ORDER BY scr.registration_date DESC LIMIT 1
SELECT COUNT(*) AS completed_lessons FROM Lessons L JOIN Customers C ON C.customer_id = L.customer_id WHERE C.first_name = 'Rylan' AND C.last_name = 'Goodwin' AND L.lesson_status_code = 'Completed'
SELECT c.customer_id, c.customer_first_name, c.customer_last_name, COUNT(a.account_id) AS account_count FROM Customers c JOIN Accounts a ON c.customer_id = a.customer_id GROUP BY c.customer_id, c.customer_first_name, c.customer_last_name ORDER BY account_count DESC LIMIT 1
SELECT AVG(strftime('%J', active_to_date) - strftime('%J', active_from_date)) AS average_days FROM Customer_Contact_Channels
SELECT e.FirstName, e.EmployeeId FROM Employee e JOIN Customer c ON e.EmployeeId = c.SupportRepId GROUP BY e.EmployeeId, e.FirstName HAVING COUNT(c.CustomerId) >= 10
SELECT COUNT(*) AS student_count FROM Student WHERE city_code IN ('HKG', 'CHI')
SELECT DName FROM DEPARTMENT WHERE Division IN ('AS', 'EN') AND Building = 'NEB'
SELECT m.name AS manufacturer, p.name AS product, p.price AS price FROM Manufacturers m JOIN Products p ON m.code = p.Manufacturer WHERE p.price = (SELECT MAX(price) FROM Products WHERE Manufacturer = m.code)
SELECT flno FROM flight ORDER BY distance ASC LIMIT 1
SELECT Team, Starting_Year FROM technician
SELECT t.thing_id, t.Type_of_Thing_Code, o.organization_details FROM Things t JOIN Organizations o ON t.organization_id = o.organization_id
SELECT w.Name, e.Elimination_Move FROM wrestler w JOIN Elimination e ON w.Wrestler_ID = e.Wrestler_ID
SELECT t2.color_description AS color_description FROM products AS t1 JOIN ref_colors AS t2 ON t2.color_code = t1.color_code GROUP BY t2.color_code, t2.color_description ORDER BY COUNT(*) DESC LIMIT 1
SELECT e.FirstName, c.SupportRepId FROM Employee e JOIN Customer c ON e.EmployeeId = c.SupportRepId GROUP BY e.EmployeeId, e.FirstName, c.SupportRepId HAVING COUNT(c.CustomerId) >= 10
SELECT Famous_Release_date FROM artist ORDER BY Age DESC LIMIT 1
SELECT c.ClubName FROM Club c JOIN Member_of_club m ON c.ClubID = m.ClubID JOIN Student s ON m.StuID = s.StuID WHERE s.Sex = 'F' GROUP BY c.ClubID, c.ClubName ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(DISTINCT Country) AS distinct_countries FROM climber
SELECT c.Company_name FROM culture_company c JOIN book_club b ON b.book_club_id = c.book_club_id WHERE b.Publisher = 'Alyson'
SELECT forename, surname FROM drivers WHERE nationality = 'German'
SELECT Headquarters, COUNT(*) AS company_count FROM company GROUP BY Headquarters
SELECT f.FacID, COUNT(DISTINCT p.stuid) AS student_count FROM Faculty f LEFT JOIN Student s ON f.FacID = s.advisor LEFT JOIN Participates_in p ON s.StuID = p.stuid GROUP BY f.FacID
SELECT Player_name FROM player ORDER BY Votes DESC LIMIT 1
SELECT age, COUNT(*) AS student_count FROM Student GROUP BY age
SELECT d.department_name, COUNT(e.employee_id) AS employee_count FROM departments d LEFT JOIN employees e ON e.department_id = d.department_id GROUP BY d.department_id, d.department_name
SELECT investor_id, COUNT(*) AS transaction_count FROM Transactions WHERE transaction_type_code = 'SALE' GROUP BY investor_id HAVING COUNT(*) > 0
SELECT COUNT(DISTINCT rank) AS rank_count FROM captain
SELECT Nominee, COUNT(*) AS nomination_count FROM musical GROUP BY Nominee
SELECT DISTINCT Major FROM Student
SELECT f.title, i.inventory_id FROM film f JOIN inventory i ON f.film_id = i.film_id JOIN rental r ON i.inventory_id = r.inventory_id GROUP BY i.inventory_id ORDER BY COUNT(r.rental_id) DESC LIMIT 1
SELECT f.title, f.film_id, f.description FROM film f JOIN film_actor fa ON f.film_id = fa.film_id GROUP BY f.film_id ORDER BY COUNT(fa.actor_id) DESC LIMIT 1
SELECT dept_name FROM student GROUP BY dept_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) AS party_count FROM party
SELECT Major FROM Student WHERE Sex = 'F' GROUP BY Major ORDER BY COUNT(*) DESC LIMIT 1
SELECT e.end_station_id, e.end_station_name, s.lat, MIN(e.duration) AS min_duration FROM trip e JOIN station s ON s.id = e.end_station_id GROUP BY e.end_station_id, e.end_station_name, s.lat
SELECT customer_id, COUNT(*) AS account_count FROM Accounts GROUP BY customer_id ORDER BY account_count DESC LIMIT 1
SELECT name FROM enzyme WHERE product != 'Heme'
SELECT title FROM albums
SELECT name FROM station WHERE city = 'Palo Alto' AND id NOT IN (SELECT end_station_id FROM trip GROUP BY end_station_id HAVING COUNT(*) > 100)
SELECT a.attribute_name, a.attribute_id FROM Attribute_Definitions a JOIN Catalog_Contents_Additional_Attributes ca ON a.attribute_id = ca.attribute_id WHERE ca.attribute_value = '0'
SELECT GName, GType FROM Video_Games ORDER BY GName
SELECT name, lat, city FROM station ORDER BY lat ASC LIMIT 1
SELECT acc_type, AVG(acc_bal) AS avg_acc_bal FROM customer WHERE credit_score < 50 GROUP BY acc_type
SELECT DISTINCT a.Fleet_Series FROM aircraft a JOIN pilot_record pr ON a.Aircraft_ID = pr.Aircraft_ID JOIN pilot p ON pr.Pilot_ID = p.Pilot_ID WHERE p.Age < 34
SELECT COUNT(*) AS model_count FROM chip_model WHERE WiFi = 'No'
SELECT phone_number, email_address FROM Customers WHERE amount_outstanding > 2000
SELECT COUNT(DISTINCT Injury) AS distinct_injuries FROM injury_accident WHERE game_id > (SELECT MAX(id) FROM game WHERE Season = 2010)
SELECT SportName FROM SportsInfo WHERE OnScholarship = 'Y' GROUP BY SportName ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.Name FROM people p JOIN debate_people dp ON p.People_ID = dp.Negative GROUP BY p.Name HAVING COUNT(dp.Debate_ID) >= 2
SELECT ClubLocation FROM Club WHERE ClubName = 'Tennis Club'
SELECT c.customer_name, a.city, ah.date_from, ah.date_to FROM Customers c JOIN Customer_Address_History ah ON c.customer_id = ah.customer_id JOIN Addresses a ON ah.address_id = a.address_id
SELECT head_id, name FROM head WHERE name LIKE '%Ha%'
SELECT train_number, name FROM train ORDER BY time
SELECT Name FROM pilot ORDER BY Age DESC
SELECT MIN(distance) AS min_distance, AVG(distance) AS avg_distance, MAX(distance) AS max_distance FROM aircraft
SELECT Name FROM Projects WHERE Code NOT IN (SELECT Project FROM AssignedTo)
SELECT DISTINCT g.Location FROM gas_station g JOIN station_company sc ON g.Station_ID = sc.Station_ID JOIN company c ON sc.Company_ID = c.Company_ID WHERE c.Market_Value > 100
SELECT SUM(T1.room_count) AS total_rooms FROM Apartments AS T1 JOIN Apartment_Facilities AS T2 ON T1.apt_id = T2.apt_id WHERE T2.facility_code = 'Gym'
SELECT up.name, COUNT(t.id) AS tweet_count FROM user_profiles up JOIN tweets t ON up.uid = t.uid GROUP BY up.uid, up.name HAVING COUNT(t.id) > 1
SELECT T1.Year, T2.Official_Name FROM farm_competition AS T1 JOIN city AS T2 ON T2.City_ID = T1.Host_city_ID
SELECT venue, name FROM event ORDER BY event_attendance DESC LIMIT 2
SELECT cName FROM College WHERE enr > (SELECT MIN(enr) FROM College WHERE state = 'FL')
SELECT Other_Product_Service_Details FROM Products WHERE Product_Price > 2000
SELECT c.customer_name FROM Customers c JOIN Customer_Addresses ca ON c.customer_id = ca.customer_id JOIN Addresses a ON ca.address_id = a.address_id WHERE a.state_province_county = 'Colorado'
SELECT SUM(order_quantity) AS total_quantity FROM Order_Items JOIN Customer_Orders ON Order_Items.order_id = Customer_Orders.order_id WHERE Customer_Orders.order_status = 'Cancelled'
SELECT customer_id FROM customers WHERE customer_name LIKE '%Diana%'
SELECT COUNT(*) AS university_count FROM csu_fees WHERE campusfee > (SELECT AVG(campusfee) FROM csu_fees)
SELECT COUNT(DISTINCT Delegate) AS distinct_delegates FROM election JOIN county ON county.County_name IN (SELECT TRIM(SUBSTR(Counties_Represented, 1, INSTR(Counties_Represented, ' ') - 1)) AS county_name FROM election) WHERE county.Population > 50000
SELECT type, nationality FROM ship
SELECT a.Name FROM actor a JOIN musical m ON a.Musical_ID = m.Musical_ID WHERE m.Name = 'The Phantom of the Opera'
SELECT title FROM Movie WHERE year < 1980 OR director = 'James Cameron'
SELECT COUNT(*) AS tie_count FROM postseason WHERE year = 1885 AND ties = 1
SELECT ds.section_title FROM Documents d JOIN Document_Sections ds ON ds.document_code = d.document_code WHERE d.document_name = 'David CV'
SELECT c.City, COUNT(*) AS event_count FROM city c JOIN hosting_city hc ON c.City_ID = hc.Host_City GROUP BY c.City_ID, c.City ORDER BY event_count DESC LIMIT 1
SELECT p.pName, SUM(p.HS) AS total_hours FROM Player p JOIN Tryout t ON p.pID = t.pID GROUP BY p.pID, p.pName HAVING SUM(p.HS) < 1500
SELECT customer_name FROM Customers WHERE payment_method = 'Cash'
SELECT eid, name FROM employee ORDER BY salary DESC LIMIT 1
SELECT DISTINCT d.forename, d.surname FROM drivers d JOIN laptimes l ON d.driverid = l.driverid WHERE l.milliseconds < 93000
SELECT Famous_Title FROM artist WHERE Artist_ID NOT IN (SELECT Artist_ID FROM volume)
SELECT 'no query'
SELECT Order_Date FROM Bookings
SELECT p.product_name FROM products p JOIN complaints c ON p.product_id = c.product_id WHERE c.customer_id = ( SELECT customer_id FROM complaints GROUP BY customer_id ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT apt_type_code, AVG(room_count) AS avg_room_count FROM Apartments GROUP BY apt_type_code ORDER BY avg_room_count DESC LIMIT 3
SELECT SUM(Amount_Settled) AS total_settlement_amount FROM Settlements
SELECT Name FROM wrestler ORDER BY Days_held DESC
SELECT name, class, date FROM race
SELECT city, COUNT(*) AS branch_count FROM branch WHERE open_year < '2010' GROUP BY city
SELECT AVG(capacity) AS average_capacity FROM stadium WHERE opening_year = '2005'
SELECT roomName, decor, basePrice FROM Rooms WHERE bedType = 'King' ORDER BY basePrice
SELECT a.country, al.name AS airline, COUNT(r.rid) AS route_count FROM airports a JOIN routes r ON a.apid = r.dst_apid JOIN airlines al ON al.alid = r.alid GROUP BY a.country, al.name ORDER BY a.country, al.name
SELECT g.Name AS genre_name FROM Genre g JOIN Track t ON g.GenreId = t.GenreId GROUP BY g.Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT id FROM trip WHERE duration >= (SELECT AVG(duration) FROM trip WHERE zip_code = 94103)
SELECT COUNT(*) AS loss_count FROM postseason p JOIN team t ON t.team_id = p.team_id_loser WHERE t.name = 'Boston Red Stockings' AND p.year = 2009 AND p.losses = 1
SELECT Document_ID FROM Documents EXCEPT SELECT Document_ID FROM Documents_with_Expenses
SELECT Accreditation_level FROM phone GROUP BY Accreditation_level HAVING COUNT(*) > 3
SELECT Destroyed_by_Employee_ID FROM Documents_to_be_destroyed
SELECT customer_id, customer_name FROM Customers WHERE customer_address LIKE '%WY%' AND payment_method_code != 'Credit Card'
SELECT s.Statement_ID, s.Statement_Details FROM Statements s JOIN Accounts a ON s.Statement_ID = a.Statement_ID GROUP BY s.Statement_ID, s.Statement_Details ORDER BY COUNT(*) DESC LIMIT 1
SELECT dept_code, SUM(stu_hrs) AS total_hours FROM student GROUP BY dept_code
SELECT p.Name FROM Physician p JOIN Affiliated_With a ON p.EmployeeID = a.Physician JOIN Department d ON a.Department = d.DepartmentID WHERE d.Name IN ('Surgery', 'Psychiatry')
SELECT Employee_ID FROM Employees WHERE Role_Code IN (SELECT Role_Code FROM Roles WHERE Role_Name IN ('Human Resource', 'Manager'))
SELECT Name, Nationality FROM host ORDER BY Age DESC LIMIT 1
SELECT Name, Party FROM representative
SELECT Governor FROM party GROUP BY Governor ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.document_id FROM Documents d JOIN Ref_Shipping_Agents sa ON d.shipping_agent_code = sa.shipping_agent_code WHERE d.document_status_code = 'done' AND d.document_type_code = 'Paper' AND sa.shipping_agent_name = 'USPS'
SELECT s.Service_ID, s.Service_Type_Code FROM Services s JOIN Events e ON s.Service_ID = e.Service_ID
SELECT COUNT(*) AS goalie_count FROM Tryout WHERE pPos = 'goalie'
SELECT * FROM employees WHERE first_name LIKE '%D%' OR first_name LIKE '%S%' ORDER BY salary DESC
SELECT p.code, p.name, p.price, m.name AS manufacturer FROM Products p JOIN Manufacturers m ON p.Manufacturer = m.Code WHERE p.price = ( SELECT MIN(price) FROM Products WHERE Manufacturer = p.Manufacturer )
SELECT zip_code FROM weather GROUP BY zip_code ORDER BY AVG(mean_sea_level_pressure_inches) ASC LIMIT 1
SELECT Industry, COUNT(*) AS company_count FROM Companies GROUP BY Industry
SELECT Total AS total_score FROM body_builder ORDER BY total_score ASC
SELECT AVG(s.Age) AS avg_age FROM Student s JOIN Voting_record v ON s.StuID = v.StuID WHERE s.Sex = 'F' AND v.Election_Cycle = 'Spring' AND v.Secretary_Vote IS NOT NULL
SELECT p.party_name, COUNT(pe.Event_ID) AS event_count FROM party p JOIN party_events pe ON p.party_id = pe.party_id GROUP BY p.party_id, p.party_name
SELECT email FROM user_profiles WHERE name = 'Mary'
SELECT DISTINCT c.Official_native_language FROM country c JOIN match_season ms ON c.Country_id = ms.Country WHERE ms.College IN ('Maryland', 'Duke')
SELECT dept_name, SUM(credits) AS total_credits FROM course GROUP BY dept_name
SELECT t.name, t.location FROM track t JOIN race r ON t.track_id = r.track_id GROUP BY t.track_id, t.name, t.location HAVING COUNT(r.race_id) = 1
SELECT MAX(height) AS max_height, AVG(height) AS average_height FROM mountain
SELECT DISTINCT instrument FROM Instruments
SELECT e.donator_name FROM endowment e JOIN school s ON s.school_id = e.school_id WHERE s.school_name = 'Glenn' INTERSECT SELECT e.donator_name FROM endowment e JOIN school s ON s.school_id = e.school_id WHERE s.school_name = 'Triton'
SELECT Calendar_Date, Day_Number FROM Ref_Calendar
SELECT COUNT(*) AS customer_count FROM customers GROUP BY customer_type_code ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.Name AS Musical, COUNT(a.Actor_ID) AS Actor_Count FROM actor a JOIN musical m ON a.Musical_ID = m.Musical_ID GROUP BY m.Name
SELECT Headquarters FROM company WHERE Headquarters NOT IN (SELECT Headquarters FROM company WHERE Main_Industry = 'Banking')
SELECT COUNT(*) AS budget_count FROM budget WHERE budgeted < invested
SELECT date_of_transaction, share_count FROM TRANSACTIONS
SELECT team_id, rank FROM team WHERE year = 2014 ORDER BY attendance DESC LIMIT 1
SELECT first_name, last_name FROM employees ORDER BY hire_date ASC LIMIT 10
SELECT minister FROM party ORDER BY left_office DESC LIMIT 1
SELECT e.Name, j.Theme FROM editor e JOIN journal_committee jc ON e.Editor_ID = jc.Editor_ID JOIN journal j ON jc.Journal_ID = j.Journal_ID
SELECT property_id, COUNT(resident_id) AS resident_count FROM Residents GROUP BY property_id
SELECT Reign, Days_held FROM wrestler
SELECT Product_Name FROM Products ORDER BY Product_Price ASC
SELECT p.Name, p.Hours FROM Projects p JOIN AssignedTo a ON p.Code = a.Project GROUP BY p.Code, p.Name, p.Hours ORDER BY COUNT(a.Scientist) DESC LIMIT 1
SELECT Year, AVG(Price) AS average_price FROM wine GROUP BY Year ORDER BY Year
SELECT Product_Name FROM Products ORDER BY Product_Price DESC LIMIT 1
SELECT state AS most_customers_state FROM customers GROUP BY state ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) AS active_customer_count FROM customer WHERE active = 1
SELECT shipping_agent_name FROM Ref_Shipping_Agents
SELECT name FROM stadium WHERE capacity < (SELECT AVG(capacity) FROM stadium)
SELECT j.* FROM jobs j JOIN employees e ON j.job_id = e.job_id WHERE e.salary >= 12000
SELECT p.Date_of_Birth FROM people p JOIN entrepreneur e ON e.People_ID = p.People_ID WHERE e.Investor IN ('Simon Woodroffe', 'Peter Jones')
SELECT ClubName FROM Club AS c JOIN Member_of_club AS m ON c.ClubID = m.ClubID JOIN Student AS s ON s.StuID = m.StuID WHERE s.Fname = 'Davis' AND s.Lname = 'Steven'
SELECT Famous_Title FROM artist WHERE Artist = 'Triumfall'
SELECT c.Status FROM city c JOIN farm_competition fc ON c.City_ID = fc.Host_city_ID GROUP BY c.City_ID, c.Status ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT g.guest_first_name, g.guest_last_name FROM Guests g JOIN Apartment_Bookings ab ON g.guest_id = ab.guest_id WHERE ab.booking_status_code = 'Confirmed'
SELECT name FROM user_profiles ORDER BY followers DESC LIMIT 1
SELECT part_id, chargeable_amount AS least_amount FROM Parts ORDER BY chargeable_amount ASC LIMIT 1
SELECT MAX(Silver) AS max_silver, MIN(Silver) AS min_silver FROM club_rank
SELECT Date FROM performance ORDER BY Attendance DESC LIMIT 1
SELECT c.Customer_name FROM Customers c JOIN Customers_Policies cp ON c.Customer_ID = cp.Customer_ID GROUP BY c.Customer_ID, c.Customer_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT role_description FROM ROLES WHERE role_name = 'Proof Reader'
SELECT card_type_code, COUNT(*) AS card_count FROM Customers_Cards GROUP BY card_type_code
SELECT daily_hire_cost FROM products_for_hire WHERE product_name LIKE '%Book%'
SELECT a.Title AS album_title, a.AlbumId AS album_id, COUNT(t.TrackId) AS track_count FROM Album a JOIN Track t ON a.AlbumId = t.AlbumId GROUP BY a.AlbumId, a.Title
SELECT Name FROM ARTIST WHERE Name LIKE '%a%'
SELECT end_station_name, MIN(installation_date) AS installation_date FROM station s JOIN trip t ON s.id = t.end_station_id GROUP BY end_station_name
SELECT name FROM instructor WHERE salary > (SELECT MIN(salary) FROM instructor WHERE dept_name = 'Biology')
SELECT AVG(Age) AS average_age FROM artist
SELECT s.School_name FROM School s JOIN endowment e ON s.School_id = e.School_id WHERE e.amount <= 10
SELECT DISTINCT c.Address FROM Customer c JOIN Invoice i ON c.CustomerId = i.CustomerId WHERE c.Country = 'Germany'
SELECT SUM(balance) AS total_checking_balance FROM checking
SELECT date FROM weather WHERE mean_sea_level_pressure_inches BETWEEN 30.3 AND 31
SELECT COUNT(*) AS member_count FROM Member_of_club m JOIN Club c ON m.ClubID = c.ClubID WHERE c.ClubName = 'Pen and Paper Gaming'
SELECT DISTINCT s.Fname, s.Lname FROM Student s JOIN Voting_record v ON s.StuID = v.Vice_President_Vote WHERE s.Age = 18
SELECT a.address_line_1 FROM Course_Authors_and_Tutors a JOIN Courses c ON a.author_id = c.author_id WHERE c.course_name IN ('operating system', 'data structure')
SELECT m.id, m.name FROM mountain m JOIN photos p ON m.id = p.mountain_id GROUP BY m.id, m.name HAVING COUNT(*) >= 2
SELECT DISTINCT Police_force FROM county_public_safety WHERE Location != 'East'
SELECT staff_details FROM Research_Staff ORDER BY staff_details ASC
SELECT DISTINCT v.Type FROM Band b JOIN Vocals v ON v.Bandmate = b.Id JOIN Songs s ON s.SongId = v.SongId WHERE b.Lastname = 'Heilo' AND s.Title = 'Der Kapitan'
