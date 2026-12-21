SELECT COUNT(*) AS singer_count FROM singer
SELECT COUNT(*) AS total_singers FROM singer
SELECT Name, Country, Age FROM singer ORDER BY Age DESC
SELECT Name, Country, Age FROM singer ORDER BY Age DESC
SELECT AVG(age) AS average_age, MIN(age) AS min_age, MAX(age) AS max_age FROM singer WHERE country = 'France'
SELECT AVG(age) AS average_age, MIN(age) AS min_age, MAX(age) AS max_age FROM singer WHERE country = 'France'
SELECT Song_Name, Song_release_year FROM singer ORDER BY Age ASC LIMIT 1
SELECT Song_Name, Song_release_year FROM singer ORDER BY Age ASC LIMIT 1
SELECT DISTINCT Country FROM singer WHERE Age > 20
SELECT DISTINCT Country FROM singer WHERE Age > 20
SELECT Country, COUNT(*) AS singer_count FROM singer GROUP BY Country
SELECT Country, COUNT(*) AS singer_count FROM singer GROUP BY Country
SELECT Song_Name FROM singer WHERE Age > (SELECT AVG(Age) FROM singer)
SELECT Song_Name FROM singer WHERE Age > (SELECT AVG(Age) FROM singer)
SELECT Location, Name FROM stadium WHERE Capacity BETWEEN 5000 AND 10000
SELECT Location, Name FROM stadium WHERE Capacity BETWEEN 5000 AND 10000
SELECT MAX(capacity) AS max_capacity, AVG(capacity) AS average_capacity FROM stadium
SELECT AVG(capacity) AS average_capacity, MAX(capacity) AS max_capacity FROM stadium
SELECT name, capacity FROM stadium ORDER BY average DESC LIMIT 1
SELECT name, capacity FROM stadium ORDER BY average DESC LIMIT 1
SELECT COUNT(*) AS concert_count FROM concert WHERE Year IN ('2014', '2015')
SELECT COUNT(*) AS concert_count FROM concert WHERE Year IN ('2014', '2015')
SELECT s.Name AS stadium_name, COUNT(c.concert_ID) AS concert_count FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID GROUP BY s.Stadium_ID, s.Name
SELECT s.Name AS stadium_name, COUNT(c.concert_ID) AS concert_count FROM stadium s LEFT JOIN concert c ON s.Stadium_ID = c.Stadium_ID GROUP BY s.Stadium_ID, s.Name
SELECT s.Name, s.Capacity, COUNT(c.concert_ID) AS concert_count FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year >= '2014' GROUP BY s.Stadium_ID, s.Name, s.Capacity ORDER BY concert_count DESC LIMIT 1
SELECT s.Name, s.Capacity FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year > '2013' GROUP BY s.Stadium_ID, s.Name, s.Capacity ORDER BY COUNT(c.concert_ID) DESC LIMIT 1
SELECT Year AS concert_year, COUNT(*) AS concert_count FROM concert GROUP BY Year ORDER BY concert_count DESC LIMIT 1
SELECT Year AS concert_year, COUNT(*) AS concert_count FROM concert GROUP BY Year ORDER BY concert_count DESC LIMIT 1
SELECT name FROM stadium WHERE stadium_id NOT IN (SELECT stadium_id FROM concert)
SELECT name FROM stadium WHERE stadium_id NOT IN (SELECT stadium_id FROM concert)
SELECT DISTINCT Country FROM singer WHERE Age > 40 OR Age < 30
SELECT name FROM stadium WHERE stadium_id NOT IN (SELECT stadium_id FROM concert WHERE year = '2014')
SELECT name FROM stadium WHERE stadium_id NOT IN (SELECT stadium_id FROM concert WHERE year = '2014')
SELECT c.concert_name, c.theme, COUNT(sic.singer_id) AS singer_count FROM concert c LEFT JOIN singer_in_concert sic ON c.concert_id = sic.concert_id GROUP BY c.concert_id, c.concert_name, c.theme
SELECT c.concert_name, c.theme, COUNT(sc.singer_id) AS singer_count FROM concert c LEFT JOIN singer_in_concert sc ON c.concert_id = sc.concert_id GROUP BY c.concert_id, c.concert_name, c.theme
SELECT s.Name, COUNT(sic.concert_ID) AS concert_count FROM singer s JOIN singer_in_concert sic ON s.Singer_ID = sic.Singer_ID GROUP BY s.Name
SELECT s.Name, COUNT(sic.concert_ID) AS concert_count FROM singer s JOIN singer_in_concert sic ON s.Singer_ID = sic.Singer_ID GROUP BY s.Singer_ID, s.Name
SELECT s.Name FROM singer s JOIN singer_in_concert sic ON s.Singer_ID = sic.Singer_ID JOIN concert c ON sic.concert_ID = c.concert_ID WHERE c.Year = '2014'
SELECT s.Name FROM singer s JOIN singer_in_concert sic ON sic.Singer_ID = s.Singer_ID JOIN concert c ON c.concert_ID = sic.concert_ID WHERE c.Year = '2014'
SELECT Name, Country FROM singer WHERE Song_Name LIKE '%Hey%'
SELECT Name, Country FROM singer WHERE Song_Name LIKE '%Hey%'
SELECT s.Name, s.Location FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year = '2014' INTERSECT SELECT s.Name, s.Location FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year = '2015'
SELECT s.Name, s.Location FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year = '2014' INTERSECT SELECT s.Name, s.Location FROM stadium s JOIN concert c ON s.Stadium_ID = c.Stadium_ID WHERE c.Year = '2015'
SELECT COUNT(*) AS concert_count FROM concert c JOIN stadium s ON s.Stadium_ID = c.Stadium_ID WHERE s.Capacity = (SELECT MAX(Capacity) FROM stadium)
SELECT COUNT(*) AS concert_count FROM concert c JOIN stadium s ON s.Stadium_ID = c.Stadium_ID WHERE s.Capacity = (SELECT MAX(Capacity) FROM stadium)
SELECT COUNT(*) AS pet_count FROM Pets WHERE weight > 10
SELECT COUNT(*) AS pet_count FROM Pets WHERE weight > 10
SELECT MIN(weight) AS youngest_dog_weight FROM Pets WHERE PetType = 'dog'
SELECT MIN(weight) AS youngest_dog_weight FROM Pets WHERE PetType = 'dog'
SELECT PetType, MAX(weight) AS max_weight FROM Pets GROUP BY PetType
SELECT PetType, MAX(weight) AS max_weight FROM Pets GROUP BY PetType
SELECT COUNT(*) AS pet_count FROM Has_Pet hp JOIN Student s ON s.StuID = hp.StuID WHERE s.Age > 20
SELECT COUNT(*) AS pet_count FROM Has_Pet hp JOIN Student s ON s.StuID = hp.StuID WHERE s.Age > 20
SELECT COUNT(*) AS dog_pet_count FROM Has_Pet hp JOIN Student s ON s.StuID = hp.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE s.Sex = 'F' AND p.PetType = 'dog'
SELECT COUNT(*) AS dog_count FROM Has_Pet hp JOIN Student s ON s.StuID = hp.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE s.Sex = 'F' AND p.PetType = 'dog'
SELECT COUNT(DISTINCT PetType) AS distinct_pet_types FROM Pets
SELECT COUNT(DISTINCT PetType) AS pet_type_count FROM Pets
SELECT DISTINCT s.Fname FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE p.PetType IN ('cat', 'dog')
SELECT DISTINCT s.Fname FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE p.PetType IN ('cat', 'dog')
SELECT s.Fname FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID JOIN Pets p ON hp.PetID = p.PetID WHERE p.PetType = 'cat' INTERSECT SELECT s.Fname FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID JOIN Pets p ON hp.PetID = p.PetID WHERE p.PetType = 'dog'
SELECT DISTINCT s.Fname FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE p.PetType = 'cat' INTERSECT SELECT DISTINCT s.Fname FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE p.PetType = 'dog'
SELECT major, age FROM Student WHERE StuID NOT IN (SELECT StuID FROM Has_Pet JOIN Pets ON Has_Pet.PetID = Pets.PetID WHERE PetType = 'cat')
SELECT DISTINCT s.Major, s.Age FROM Student s WHERE s.StuID NOT IN ( SELECT h.StuID FROM Has_Pet h JOIN Pets p ON h.PetID = p.PetID WHERE p.PetType = 'cat' )
SELECT StuID FROM Student EXCEPT SELECT StuID FROM Has_Pet JOIN Pets ON Has_Pet.PetID = Pets.PetID WHERE Pets.PetType = 'cat'
SELECT StuID FROM Student EXCEPT SELECT StuID FROM Has_Pet JOIN Pets ON Has_Pet.PetID = Pets.PetID WHERE Pets.PetType = 'cat'
SELECT s.Fname, s.Age FROM Student s WHERE EXISTS ( SELECT 1 FROM Has_Pet hp JOIN Pets p ON hp.PetID = p.PetID WHERE hp.StuID = s.StuID AND p.PetType = 'dog' ) AND NOT EXISTS ( SELECT 1 FROM Has_Pet hp JOIN Pets p ON hp.PetID = p.PetID WHERE hp.StuID = s.StuID AND p.PetType = 'cat' )
SELECT DISTINCT s.Fname FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE p.PetType = 'dog' AND NOT EXISTS ( SELECT 1 FROM Has_Pet hp2 JOIN Pets p2 ON p2.PetID = hp2.PetID WHERE hp2.StuID = s.StuID AND p2.PetType = 'cat' )
SELECT PetType, weight FROM Pets ORDER BY pet_age ASC LIMIT 1
SELECT PetType, weight FROM Pets ORDER BY pet_age ASC LIMIT 1
SELECT PetID, weight FROM Pets WHERE pet_age > 1
SELECT PetID, weight FROM Pets WHERE pet_age > 1
SELECT p.PetType, AVG(s.Age) AS avg_age, MAX(s.Age) AS max_age FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID GROUP BY p.PetType
SELECT p.PetType, AVG(s.Age) AS avg_age, MAX(s.Age) AS max_age FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID GROUP BY p.PetType
SELECT PetType, AVG(weight) AS avg_weight FROM Pets GROUP BY PetType
SELECT PetType, AVG(weight) AS avg_weight FROM Pets GROUP BY PetType
SELECT DISTINCT s.Fname, s.Age FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID
SELECT DISTINCT s.Fname, s.Age FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID
SELECT PetID FROM Has_Pet WHERE StuID = (SELECT StuID FROM Student WHERE LName = 'Smith')
SELECT PetID FROM Has_Pet WHERE StuID = (SELECT StuID FROM Student WHERE LName = 'Smith')
SELECT StuID, COUNT(PetID) AS pet_count FROM Has_Pet GROUP BY StuID
SELECT StuID, COUNT(PetID) AS pet_count FROM Has_Pet GROUP BY StuID
SELECT s.Fname, s.Sex FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID GROUP BY s.StuID, s.Fname, s.Sex HAVING COUNT(hp.PetID) > 1
SELECT s.Fname, s.Sex FROM Student s JOIN Has_Pet hp ON s.StuID = hp.StuID GROUP BY s.StuID, s.Fname, s.Sex HAVING COUNT(hp.PetID) > 1
SELECT s.LName FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE p.PetType = 'cat' AND p.pet_age = 3
SELECT s.LName FROM Student s JOIN Has_Pet hp ON hp.StuID = s.StuID JOIN Pets p ON p.PetID = hp.PetID WHERE p.PetType = 'cat' AND p.pet_age = 3
SELECT AVG(age) AS avg_age FROM student WHERE StuID NOT IN (SELECT StuID FROM Has_Pet)
SELECT AVG(age) AS avg_age FROM student WHERE StuID NOT IN (SELECT StuID FROM Has_Pet)
SELECT COUNT(*) AS continent_count FROM continents
SELECT COUNT(*) AS continent_count FROM continents
SELECT c.Continent, COUNT(*) AS country_count FROM countries c JOIN continents co ON c.Continent = co.ContId GROUP BY c.Continent, co.Continent
SELECT c.ContId, c.Continent, COUNT(cn.CountryId) AS country_count FROM continents c LEFT JOIN countries cn ON c.ContId = cn.Continent GROUP BY c.ContId, c.Continent
SELECT COUNT(*) AS country_count FROM countries
SELECT COUNT(*) AS country_count FROM countries
SELECT cm.FullName, cm.Id, COUNT(*) AS model_count FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.Id, cm.FullName
SELECT cm.Maker, cm.FullName, cm.Id, COUNT(ml.ModelId) AS model_count FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker GROUP BY cm.Id, cm.Maker, cm.FullName
SELECT Model FROM car_names WHERE Model = (SELECT MIN(Horsepower) FROM cars_data)
SELECT Model FROM model_list WHERE ModelId = (SELECT ModelId FROM cars_data ORDER BY Horsepower ASC LIMIT 1)
SELECT Model FROM car_names WHERE MakeId IN (SELECT Id FROM cars_data WHERE Weight < (SELECT AVG(Weight) FROM cars_data))
SELECT Model FROM car_names WHERE MakeId IN (SELECT Id FROM cars_data WHERE Weight < (SELECT AVG(Weight) FROM cars_data))
SELECT DISTINCT c.Maker AS maker_name FROM car_makers c JOIN model_list m ON c.Id = m.Maker JOIN cars_data cd ON m.ModelId = cd.Id WHERE cd.Year = 1970
SELECT DISTINCT cm.Maker AS car_maker FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker JOIN cars_data cd ON ml.ModelId = cd.Id WHERE cd.Year = 1970
SELECT 'no query'
SELECT 'no query'
SELECT DISTINCT Model FROM car_names WHERE MakeId IN (SELECT Id FROM cars_data WHERE Year > 1980)
SELECT DISTINCT Model FROM car_names WHERE MakeId IN (SELECT Id FROM cars_data WHERE Year > 1980)
SELECT c.Continent, COUNT(DISTINCT cm.Maker) AS maker_count FROM countries c JOIN car_makers cm ON cm.Country = c.CountryId GROUP BY c.Continent
SELECT c.Continent, COUNT(m.Id) AS maker_count FROM car_makers m JOIN countries co ON co.CountryId = m.Country JOIN continents c ON c.ContId = co.Continent GROUP BY c.Continent
SELECT c.CountryName AS country_name FROM countries c JOIN car_makers cm ON cm.Country = c.CountryId GROUP BY c.CountryName ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.CountryName, COUNT(m.Id) AS MakerCount FROM countries c JOIN car_makers m ON c.CountryId = m.Country GROUP BY c.CountryName ORDER BY MakerCount DESC LIMIT 1
SELECT COUNT(*) AS model_count, cm.FullName AS maker_full_name FROM car_names cn JOIN car_makers cm ON cm.Id = cn.MakeId GROUP BY cm.FullName
SELECT m.Maker, m.FullName, COUNT(n.Model) AS model_count FROM car_makers m JOIN model_list n ON m.Id = n.Maker GROUP BY m.Maker, m.FullName
SELECT Accelerate FROM cars_data WHERE Id = (SELECT Id FROM car_names WHERE Model = 'amc hornet sportabout' AND Make = 'amc')
SELECT Accelerate FROM cars_data WHERE Id = (SELECT Id FROM car_names WHERE Model = 'amc hornet sportabout' AND Make = 'amc')
SELECT COUNT(*) AS car_makers_count FROM car_makers cm JOIN countries c ON c.CountryId = cm.Country WHERE c.CountryName = 'france'
SELECT COUNT(*) AS maker_count FROM car_makers cm JOIN countries c ON c.CountryId = cm.Country WHERE c.CountryName = 'france'
SELECT COUNT(*) AS model_count FROM car_makers cm JOIN model_list ml ON cm.Id = ml.Maker WHERE cm.Country = 'usa'
SELECT COUNT(*) AS model_count FROM car_names cn JOIN car_makers cm ON cm.Id = cn.MakeId JOIN countries c ON c.CountryId = cm.Country WHERE c.CountryName = 'usa'
SELECT AVG(MPG) AS avg_mpg FROM cars_data WHERE Cylinders = 4
SELECT AVG(MPG) AS avg_mpg FROM cars_data WHERE Cylinders = 4
SELECT MIN(Weight) AS smallest_weight FROM cars_data WHERE Cylinders = 8 AND Year = 1974
SELECT MIN(Weight) AS min_weight FROM cars_data WHERE Cylinders = 8 AND Year = 1974
SELECT m.Maker, n.Model FROM car_makers m JOIN model_list n ON m.Id = n.Maker
SELECT m.Maker, n.Model FROM car_makers m JOIN model_list n ON m.Id = n.Maker
SELECT c.CountryName, c.CountryId FROM countries c JOIN car_makers cm ON cm.Country = c.CountryId GROUP BY c.CountryName, c.CountryId HAVING COUNT(*) >= 1
SELECT c.CountryName, c.CountryId FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country GROUP BY c.CountryName, c.CountryId
SELECT COUNT(*) AS car_count FROM cars_data WHERE Horsepower > '150'
SELECT COUNT(*) AS car_count FROM cars_data WHERE Horsepower > '150'
SELECT Year, AVG(Weight) AS average_weight FROM cars_data GROUP BY Year ORDER BY Year
SELECT year, AVG(weight) AS avg_weight, AVG(year) AS avg_year FROM cars_data GROUP BY year ORDER BY year
SELECT c.CountryName FROM countries c JOIN car_makers cm ON cm.Country = c.CountryId WHERE c.Continent = 3 GROUP BY c.CountryName HAVING COUNT(cm.Maker) >= 3
SELECT c.CountryName FROM countries c JOIN car_makers cm ON c.CountryId = cm.Country WHERE c.Continent = 3 GROUP BY c.CountryName HAVING COUNT(cm.Maker) >= 3
SELECT MAX(T1.Horsepower) AS max_horsepower, T2.Make FROM cars_data AS T1 JOIN car_names AS T2 ON T2.MakeId = T1.Id WHERE T1.Cylinders = 3
SELECT MAX(T1.Horsepower) AS max_horsepower, T2.Make FROM cars_data AS T1 JOIN car_names AS T2 ON T2.MakeId = T1.Id WHERE T1.Cylinders = 3
SELECT Model FROM car_names WHERE Model = (SELECT Model FROM cars_data ORDER BY MPG DESC LIMIT 1)
SELECT cn.Model FROM car_names cn JOIN cars_data cd ON cn.MakeId = cd.Id ORDER BY cd.MPG DESC LIMIT 1
SELECT AVG(CAST(Horsepower AS REAL)) AS avg_horsepower FROM cars_data WHERE Year < 1980
SELECT AVG(Horsepower) AS avg_horsepower FROM cars_data WHERE Year < 1980
SELECT AVG(edispl) AS avg_edispl FROM cars_data WHERE Id IN (SELECT Id FROM car_names WHERE Model = 'volvo')
SELECT AVG(cars_data.Edispl) AS avg_edispl FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId JOIN car_makers ON car_names.MakeId = car_makers.Id WHERE car_makers.Maker = 'volkswagen'
SELECT Cylinders, MAX(Accelerate) AS max_accelerate FROM cars_data GROUP BY Cylinders ORDER BY Cylinders
SELECT Cylinders, MAX(Accelerate) AS max_accelerate FROM cars_data GROUP BY Cylinders
SELECT Model FROM car_names GROUP BY Model ORDER BY COUNT(*) DESC LIMIT 1
SELECT Model, COUNT(*) AS version_count FROM car_names GROUP BY Model ORDER BY version_count DESC LIMIT 1
SELECT COUNT(*) AS car_count FROM cars_data WHERE Cylinders > 4
SELECT COUNT(*) AS car_count FROM cars_data WHERE Cylinders > 4
SELECT COUNT(*) AS car_count FROM cars_data WHERE Year = 1980
SELECT COUNT(*) AS car_count FROM cars_data WHERE Year = 1980
SELECT COUNT(*) AS model_count FROM car_names cn JOIN car_makers cm ON cm.Id = cn.MakeId WHERE cm.FullName = 'American Motor Company'
SELECT COUNT(*) AS model_count FROM car_makers m JOIN model_list ml ON m.Id = ml.Maker WHERE m.FullName = 'American Motor Company'
SELECT cm.maker, cm.fullname, COUNT(*) AS model_count FROM car_makers cm JOIN model_list ml ON cm.id = ml.maker GROUP BY cm.maker, cm.fullname HAVING model_count > 3
SELECT m.Maker, m.Id FROM car_makers m JOIN model_list ml ON m.Id = ml.Maker GROUP BY m.Id HAVING COUNT(ml.Model) > 3
SELECT DISTINCT cn.Model FROM car_names cn JOIN cars_data cd ON cn.MakeId = cd.Id WHERE cn.Make LIKE '%general motors%' OR cd.Weight > 3500
SELECT DISTINCT car_names.Model FROM car_names JOIN model_list ON car_names.MakeId = model_list.ModelId JOIN car_makers ON model_list.Maker = car_makers.Id JOIN cars_data ON car_names.MakeId = cars_data.Id WHERE car_makers.Maker = 'general motors' OR cars_data.Weight > 3500
SELECT DISTINCT Year FROM cars_data WHERE Weight BETWEEN 3000 AND 4000
SELECT DISTINCT Year FROM cars_data WHERE Weight < 4000 INTERSECT SELECT DISTINCT Year FROM cars_data WHERE Weight > 3000
SELECT Horsepower FROM cars_data ORDER BY Accelerate DESC LIMIT 1
SELECT Horsepower FROM cars_data ORDER BY Accelerate DESC LIMIT 1
SELECT Cylinders FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId WHERE car_names.Model = 'volvo' ORDER BY cars_data.Accelerate ASC LIMIT 1
SELECT Cylinders FROM cars_data JOIN car_names ON cars_data.Id = car_names.MakeId JOIN car_makers ON car_names.MakeId = car_makers.Id WHERE car_makers.Maker = 'volvo' ORDER BY Accelerate ASC LIMIT 1
SELECT COUNT(*) AS car_count FROM cars_data WHERE Accelerate > (SELECT MAX(Horsepower) FROM cars_data)
SELECT COUNT(*) AS car_count FROM cars_data WHERE Accelerate > (SELECT MAX(Accelerate) FROM cars_data WHERE Horsepower = (SELECT MAX(Horsepower) FROM cars_data))
SELECT COUNT(*) AS country_count FROM (SELECT Country FROM car_makers GROUP BY Country HAVING COUNT(*) > 2)
SELECT COUNT(*) AS country_count FROM (SELECT Country FROM car_makers GROUP BY Country HAVING COUNT(*) > 2)
SELECT COUNT(*) AS car_count FROM cars_data WHERE Cylinders > 6
SELECT COUNT(*) AS car_count FROM cars_data WHERE Cylinders > 6
SELECT car_names.Model FROM car_names JOIN model_list ON car_names.MakeId = model_list.ModelId JOIN car_makers ON model_list.Maker = car_makers.Id JOIN cars_data ON car_names.MakeId = cars_data.Id WHERE cars_data.Cylinders = 4 ORDER BY cars_data.Horsepower DESC LIMIT 1
SELECT 'no query'
SELECT cn.MakeId FROM car_names cn JOIN model_list ml ON cn.MakeId = ml.ModelId JOIN cars_data cd ON ml.ModelId = cd.Id WHERE cd.Horsepower > (SELECT MIN(Horsepower) FROM cars_data) AND cd.Cylinders <= 3
SELECT 'no query'
SELECT MAX(MPG) AS max_mpg FROM cars_data WHERE Cylinders = 8 OR Year < 1980
SELECT MAX(MPG) AS max_mpg FROM cars_data WHERE Cylinders = 8 OR Year < 1980
SELECT cn.Model FROM car_names cn JOIN cars_data cd ON cn.MakeId = cd.Id WHERE cd.Weight < 3500 AND cn.MakeId NOT IN (SELECT ModelId FROM model_list WHERE Maker = (SELECT Id FROM car_makers WHERE Maker = 'ford motor company'))
SELECT DISTINCT car_names.Model FROM car_names JOIN model_list ON car_names.MakeId = model_list.ModelId WHERE model_list.Maker != 'ford' AND ModelId IN ( SELECT ModelId FROM cars_data WHERE Weight < 3500 )
SELECT CountryName FROM countries WHERE CountryId NOT IN (SELECT Country FROM car_makers)
SELECT CountryName FROM countries WHERE CountryId NOT IN (SELECT Country FROM car_makers)
SELECT Maker, FullName FROM car_makers WHERE Id IN ( SELECT Maker FROM model_list GROUP BY Maker HAVING COUNT(*) >= 2 ) AND Id IN ( SELECT Maker FROM model_list GROUP BY Maker HAVING COUNT(*) > 3 )
SELECT m.Id, m.Maker FROM car_makers m JOIN model_list ml ON m.Id = ml.Maker JOIN cars_data cd ON ml.ModelId = cd.Id GROUP BY m.Id, m.Maker HAVING COUNT(ml.ModelId) >= 2 AND COUNT(cd.Id) > 3
SELECT 'no query'
SELECT 'no query'
SELECT Country FROM airlines WHERE Airline = 'JetBlue Airways'
SELECT Country FROM airlines WHERE Airline = 'JetBlue Airways'
SELECT Abbreviation FROM airlines WHERE Airline = 'JetBlue Airways'
SELECT Abbreviation FROM airlines WHERE Airline = 'JetBlue Airways'
SELECT Airline, Abbreviation FROM airlines WHERE Country = 'USA'
SELECT Airline, Abbreviation FROM airlines WHERE Country = 'USA'
SELECT AirportCode, AirportName FROM airports WHERE City = 'Anthony '
SELECT AirportCode, AirportName FROM airports WHERE City = 'Anthony '
SELECT COUNT(*) AS airline_count FROM airlines
SELECT COUNT(*) AS total_airlines FROM airlines
SELECT COUNT(*) AS airport_count FROM airports
SELECT COUNT(*) AS airport_count FROM airports
SELECT COUNT(*) AS flight_count FROM flights
SELECT COUNT(*) AS flight_count FROM flights
SELECT Airline FROM airlines WHERE Abbreviation = 'UAL'
SELECT Airline FROM airlines WHERE Abbreviation = 'UAL'
SELECT COUNT(*) AS airline_count FROM airlines WHERE Country = 'USA'
SELECT COUNT(*) AS airline_count FROM airlines WHERE Country = 'USA'
SELECT City, Country FROM airports WHERE AirportName = 'Alton '
SELECT City, Country FROM airports WHERE AirportName = 'Alton '
SELECT AirportName FROM airports WHERE AirportCode = 'AKO'
SELECT AirportName FROM airports WHERE AirportCode = 'AKO'
SELECT AirportName FROM airports WHERE City = 'Aberdeen '
SELECT AirportName FROM airports WHERE City = 'Aberdeen '
SELECT COUNT(*) AS flight_count FROM flights WHERE SourceAirport = ' APG'
SELECT COUNT(*) AS flight_count FROM flights WHERE SourceAirport = ' APG'
SELECT COUNT(*) AS flight_count FROM flights WHERE DestAirport = 'ATO'
SELECT COUNT(*) AS flight_count FROM flights WHERE DestAirport = 'ATO'
SELECT COUNT(*) AS flight_count FROM airports a JOIN flights f ON a.AirportCode = f.SourceAirport WHERE a.City = 'Aberdeen '
SELECT COUNT(*) AS flight_count FROM airports a JOIN flights f ON a.AirportCode = f.SourceAirport WHERE a.City = 'Aberdeen '
SELECT COUNT(*) AS flight_count FROM airports a JOIN flights f ON a.AirportCode = f.DestAirport WHERE a.City = 'Aberdeen '
SELECT COUNT(*) AS flight_count FROM flights f JOIN airports a ON a.AirportCode = f.DestAirport WHERE a.City = 'Aberdeen '
SELECT COUNT(*) AS flight_count FROM flights f JOIN airports s ON s.AirportCode = f.SourceAirport JOIN airports d ON d.AirportCode = f.DestAirport WHERE s.City = 'Aberdeen ' AND d.City = 'Ashley '
SELECT COUNT(*) AS flight_count FROM flights JOIN airports AS source ON source.AirportCode = flights.SourceAirport JOIN airports AS dest ON dest.AirportCode = flights.DestAirport WHERE source.City = 'Aberdeen ' AND dest.City = 'Ashley '
SELECT COUNT(*) AS flight_count FROM flights WHERE Airline = (SELECT uid FROM airlines WHERE Airline = 'JetBlue Airways')
SELECT COUNT(*) AS jetblue_flights FROM flights WHERE Airline = (SELECT uid FROM airlines WHERE Airline = 'JetBlue Airways')
SELECT COUNT(*) AS flight_count FROM flights JOIN airlines ON airlines.uid = flights.Airline WHERE airlines.Airline = 'United Airlines' AND flights.DestAirport = 'ASY'
SELECT COUNT(*) AS flight_count FROM flights WHERE Airline = (SELECT uid FROM airlines WHERE Airline = 'United Airlines') AND DestAirport = 'ASY'
SELECT COUNT(*) AS flight_count FROM flights JOIN airlines ON airlines.uid = flights.Airline JOIN airports ON airports.AirportCode = flights.SourceAirport WHERE airlines.Airline = 'United Airlines' AND airports.AirportCode = 'AHD'
SELECT COUNT(*) AS flight_count FROM flights f JOIN airports a ON a.AirportCode = f.SourceAirport JOIN airlines ar ON ar.uid = f.Airline WHERE ar.Airline = 'United Airlines' AND a.AirportName = 'AHD Airport'
SELECT COUNT(*) AS flight_count FROM flights f JOIN airlines a ON a.uid = f.Airline JOIN airports d ON d.AirportCode = f.DestAirport WHERE a.Airline = 'United Airlines' AND d.City = 'Aberdeen '
SELECT COUNT(*) AS flight_count FROM flights f JOIN airports a ON a.AirportCode = f.DestAirport JOIN airlines ar ON ar.uid = f.Airline WHERE ar.Airline = 'United Airlines' AND a.City = 'Aberdeen '
SELECT a.City, COUNT(*) AS flight_count FROM airports a JOIN flights f ON f.DestAirport = a.AirportCode GROUP BY a.City ORDER BY flight_count DESC LIMIT 1
SELECT a.City, COUNT(*) AS destination_count FROM airports a JOIN flights f ON a.AirportCode = f.DestAirport GROUP BY a.City ORDER BY destination_count DESC LIMIT 1
SELECT a.City, COUNT(*) AS flight_count FROM airports a JOIN flights f ON a.AirportCode = f.SourceAirport GROUP BY a.City ORDER BY flight_count DESC LIMIT 1
SELECT City FROM airports WHERE AirportCode = (SELECT SourceAirport FROM flights GROUP BY SourceAirport ORDER BY COUNT(*) DESC LIMIT 1)
SELECT SourceAirport AS airport_code, COUNT(*) AS flight_count FROM flights GROUP BY SourceAirport ORDER BY flight_count DESC LIMIT 1
SELECT SourceAirport AS airport_code, COUNT(*) AS flight_count FROM flights GROUP BY SourceAirport ORDER BY flight_count DESC LIMIT 1
SELECT SourceAirport AS airport_code FROM flights GROUP BY SourceAirport ORDER BY COUNT(*) ASC LIMIT 1
SELECT a.AirportName, COUNT(f.FlightNo) AS flight_count FROM airports a JOIN flights f ON a.AirportCode = f.SourceAirport OR a.AirportCode = f.DestAirport GROUP BY a.AirportName ORDER BY flight_count ASC LIMIT 1
SELECT a.Airline AS airline, COUNT(*) AS flight_count FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline ORDER BY flight_count DESC LIMIT 1
SELECT a.Airline AS airline, COUNT(*) AS flight_count FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline ORDER BY flight_count DESC LIMIT 1
SELECT T1.Abbreviation, T1.Country FROM airlines AS T1 JOIN flights AS T2 ON T1.uid = T2.Airline GROUP BY T1.uid ORDER BY COUNT(*) ASC LIMIT 1
SELECT a.Abbreviation, a.Country FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.uid, a.Abbreviation, a.Country ORDER BY COUNT(f.FlightNo) ASC LIMIT 1
SELECT DISTINCT T1.Airline FROM airlines AS T1 JOIN flights AS T2 ON T1.uid = T2.Airline WHERE T2.SourceAirport = 'AHD'
SELECT DISTINCT T1.Airline, T1.Airline AS airline_name FROM airlines AS T1 JOIN flights AS T2 ON T1.uid = T2.Airline WHERE T2.SourceAirport = 'AHD'
SELECT DISTINCT a.Airline, a.Abbreviation FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.DestAirport = 'AHD'
SELECT DISTINCT T1.Airline, T1.Airline AS Abbreviation FROM airlines AS T1 JOIN flights AS T2 ON T1.uid = T2.Airline WHERE T2.DestAirport = ' AHD'
SELECT a.Airline, a.Airline AS airline_name FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = ' APG' AND f.DestAirport = ' CVO' UNION SELECT a.Airline, a.Airline AS airline_name FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = ' CVO' AND f.DestAirport = ' APG'
SELECT a.Airline FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = ' APG' AND f.DestAirport = ' CVO' GROUP BY a.Airline HAVING COUNT(DISTINCT f.FlightNo) > 1
SELECT a.Airline, a.Abbreviation FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = ' CVO' AND f.DestAirport != ' APG'
SELECT a.Airline, a.Abbreviation FROM airlines a JOIN flights f ON a.uid = f.Airline WHERE f.SourceAirport = ' CVO' AND f.DestAirport != ' APG'
SELECT a.Airline, a.Abbreviation FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.uid, a.Airline, a.Abbreviation HAVING COUNT(f.FlightNo) >= 10
SELECT a.Airline, COUNT(f.FlightNo) AS flight_count FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline HAVING flight_count >= 10
SELECT a.Airline, a.Abbreviation FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.uid, a.Airline, a.Abbreviation HAVING COUNT(f.FlightNo) < 200
SELECT a.Airline, COUNT(f.FlightNo) AS flight_count FROM airlines a JOIN flights f ON a.uid = f.Airline GROUP BY a.Airline HAVING flight_count < 200
SELECT FlightNo FROM flights WHERE Airline = (SELECT uid FROM airlines WHERE Airline = 'United Airlines')
SELECT FlightNo FROM flights WHERE Airline = (SELECT uid FROM airlines WHERE Airline = 'United Airlines')
SELECT FlightNo FROM flights WHERE SourceAirport = ' APG'
SELECT FlightNo FROM flights WHERE SourceAirport = ' APG'
SELECT FlightNo FROM flights WHERE DestAirport = ' APG'
SELECT FlightNo FROM flights WHERE DestAirport = ' APG'
SELECT f.FlightNo FROM flights f JOIN airports a ON a.AirportCode = f.SourceAirport WHERE a.City = 'Aberdeen '
SELECT FlightNo FROM flights WHERE SourceAirport = (SELECT AirportCode FROM airports WHERE City = 'Aberdeen ')
SELECT f.FlightNo FROM flights f JOIN airports a ON a.AirportCode = f.DestAirport WHERE a.City = 'Aberdeen '
SELECT FlightNo FROM flights WHERE DestAirport = (SELECT AirportCode FROM airports WHERE City = 'Aberdeen ')
SELECT COUNT(*) AS flight_count FROM flights f JOIN airports a ON a.AirportCode = f.DestAirport WHERE a.City IN ('Aberdeen ', 'Abilene ')
SELECT COUNT(*) AS flight_count FROM flights WHERE DestAirport IN (' APG', ' ASY') AND (SourceAirport = ' APG' OR SourceAirport = ' ASY')
SELECT AirportName FROM airports WHERE AirportCode NOT IN (SELECT SourceAirport FROM flights) AND AirportCode NOT IN (SELECT DestAirport FROM flights)
SELECT AirportName FROM airports WHERE AirportCode NOT IN (SELECT SourceAirport FROM flights) AND AirportCode NOT IN (SELECT DestAirport FROM flights)
SELECT COUNT(*) AS employee_count FROM employee
SELECT COUNT(*) AS employee_count FROM employee
SELECT Name FROM employee ORDER BY Age ASC
SELECT Name FROM employee ORDER BY Age ASC
SELECT city, COUNT(*) AS employee_count FROM employee GROUP BY city
SELECT city, COUNT(*) AS employee_count FROM employee GROUP BY city
SELECT city FROM employee WHERE age < 30 GROUP BY city HAVING COUNT(*) > 1
SELECT city FROM employee WHERE age < 30 GROUP BY city HAVING COUNT(*) > 1
SELECT location, COUNT(*) AS shop_count FROM shop GROUP BY location
SELECT location, COUNT(*) AS shop_count FROM shop GROUP BY location
SELECT manager_name, district FROM shop ORDER BY number_products DESC LIMIT 1
SELECT manager_name, district FROM shop ORDER BY number_products DESC LIMIT 1
SELECT MIN(Number_products) AS min_products, MAX(Number_products) AS max_products FROM shop
SELECT MIN(Number_products) AS min_products, MAX(Number_products) AS max_products FROM shop
SELECT name, location, district FROM shop ORDER BY number_products DESC
SELECT name, location, district FROM shop ORDER BY number_products DESC
SELECT name FROM shop WHERE number_products > (SELECT AVG(number_products) FROM shop)
SELECT name FROM shop WHERE number_products > (SELECT AVG(number_products) FROM shop)
SELECT e.name AS employee_name FROM employee e JOIN evaluation ev ON e.employee_id = ev.employee_id GROUP BY e.employee_id, e.name ORDER BY COUNT(ev.year_awarded) DESC LIMIT 1
SELECT e.Name AS employee_name FROM employee e JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID GROUP BY e.Employee_ID, e.Name ORDER BY COUNT(ev.Year_awarded) DESC LIMIT 1
SELECT e.name AS employee_name FROM employee e JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID ORDER BY ev.Bonus DESC LIMIT 1
SELECT e.Name AS employee_name FROM employee e JOIN evaluation ev ON e.Employee_ID = ev.Employee_ID ORDER BY ev.Bonus DESC LIMIT 1
SELECT Name FROM employee WHERE Employee_ID NOT IN (SELECT Employee_ID FROM evaluation)
SELECT Name FROM employee WHERE Employee_ID NOT IN (SELECT Employee_ID FROM evaluation)
SELECT s.Name AS shop_name FROM shop s JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Shop_ID, s.Name ORDER BY COUNT(h.Employee_ID) DESC LIMIT 1
SELECT s.Name AS shop_name FROM shop s JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Shop_ID, s.Name ORDER BY COUNT(*) DESC LIMIT 1
SELECT name FROM shop WHERE shop_id NOT IN (SELECT shop_id FROM hiring)
SELECT name FROM shop WHERE shop_id NOT IN (SELECT shop_id FROM hiring)
SELECT s.Name AS shop_name, COUNT(h.Employee_ID) AS employee_count FROM shop s JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Name
SELECT s.Shop_ID, s.Name, COUNT(h.Employee_ID) AS employee_count FROM shop s JOIN hiring h ON s.Shop_ID = h.Shop_ID GROUP BY s.Shop_ID, s.Name
SELECT SUM(bonus) AS total_bonus FROM evaluation
SELECT SUM(bonus) AS total_bonus FROM evaluation
SELECT * FROM hiring
SELECT * FROM hiring
SELECT district FROM shop WHERE number_products < 3000 INTERSECT SELECT district FROM shop WHERE number_products > 10000
SELECT District FROM shop WHERE Number_products < 3000 INTERSECT SELECT District FROM shop WHERE Number_products > 10000
SELECT COUNT(DISTINCT location) AS store_location_count FROM shop
SELECT COUNT(DISTINCT location) AS distinct_locations FROM shop
SELECT COUNT(*) AS document_count FROM Documents
SELECT COUNT(*) AS document_count FROM Documents
SELECT Document_ID, Document_Name, Document_Description FROM Documents
SELECT Document_ID, Document_Name, Document_Description FROM Documents
SELECT Document_Name, Template_ID FROM Documents WHERE Document_Description LIKE '%w%'
SELECT Document_Name, Template_ID FROM Documents WHERE Document_Description LIKE '%w%'
SELECT Document_ID, Template_ID, Document_Description FROM Documents WHERE Document_Name = 'Robbin CV'
SELECT Document_ID, Template_ID, Document_Description FROM Documents WHERE Document_Name = 'Robbin CV'
SELECT COUNT(DISTINCT Template_ID) AS template_count FROM Documents
SELECT COUNT(DISTINCT Template_ID) AS template_count FROM Documents
SELECT COUNT(*) AS document_count FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID WHERE t.Template_Type_Code = 'PPT'
SELECT COUNT(*) AS document_count FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID WHERE t.Template_Type_Code = 'PPT'
SELECT Template_ID, COUNT(*) AS document_count FROM Documents GROUP BY Template_ID
SELECT Template_ID, COUNT(*) AS usage_count FROM Documents GROUP BY Template_ID
SELECT T.Template_ID, T.Template_Type_Code FROM Templates T JOIN Documents D ON T.Template_ID = D.Template_ID GROUP BY T.Template_ID, T.Template_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT t.Template_ID, t.Template_Type_Code FROM Templates t JOIN Documents d ON t.Template_ID = d.Template_ID GROUP BY t.Template_ID, t.Template_Type_Code ORDER BY COUNT(d.Document_ID) DESC LIMIT 1
SELECT Template_ID FROM Documents GROUP BY Template_ID HAVING COUNT(*) > 1
SELECT Template_ID FROM Documents GROUP BY Template_ID HAVING COUNT(*) > 1
SELECT Template_ID FROM Templates WHERE Template_ID NOT IN (SELECT Template_ID FROM Documents)
SELECT Template_ID FROM Templates WHERE Template_ID NOT IN (SELECT Template_ID FROM Documents)
SELECT COUNT(*) AS template_count FROM Templates
SELECT COUNT(*) AS template_count FROM Templates
SELECT Template_ID, Version_Number, Template_Type_Code FROM Templates
SELECT Template_ID, Version_Number, Template_Type_Code FROM Templates
SELECT DISTINCT Template_Type_Code FROM Templates
SELECT DISTINCT Template_Type_Code FROM Ref_Template_Types
SELECT Template_ID FROM Templates WHERE Template_Type_Code IN ('PP', 'PPT')
SELECT Template_ID FROM Templates WHERE Template_Type_Code IN ('PP', 'PPT')
SELECT COUNT(*) AS template_count FROM Templates WHERE Template_Type_Code = 'CV'
SELECT COUNT(*) AS cv_template_count FROM Templates WHERE Template_Type_Code = 'CV'
SELECT Version_Number, Template_Type_Code FROM Templates WHERE Version_Number > 5
SELECT Version_Number, Template_Type_Code FROM Templates WHERE Version_Number > 5
SELECT Template_Type_Code, COUNT(*) AS template_count FROM Templates GROUP BY Template_Type_Code
SELECT Template_Type_Code, COUNT(*) AS template_count FROM Templates GROUP BY Template_Type_Code
SELECT Template_Type_Code AS template_type, COUNT(*) AS template_count FROM Templates GROUP BY Template_Type_Code ORDER BY template_count DESC LIMIT 1
SELECT Template_Type_Code FROM Templates GROUP BY Template_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT Template_Type_Code FROM Templates GROUP BY Template_Type_Code HAVING COUNT(*) < 3
SELECT Template_Type_Code FROM Templates GROUP BY Template_Type_Code HAVING COUNT(*) < 3
SELECT MIN(Version_Number) AS smallest_version, Template_Type_Code FROM Templates
SELECT MIN(Version_Number) AS lowest_version, Template_Type_Code FROM Templates GROUP BY Template_Type_Code
SELECT t.Template_Type_Code FROM Templates t JOIN Documents d ON t.Template_ID = d.Template_ID WHERE d.Document_Name = 'Data base'
SELECT t.Template_Type_Code FROM Templates t JOIN Documents d ON t.Template_ID = d.Template_ID WHERE d.Document_Name = 'Data base'
SELECT d.Document_Name FROM Documents d JOIN Templates t ON d.Template_ID = t.Template_ID JOIN Ref_Template_Types rtt ON t.Template_Type_Code = rtt.Template_Type_Code WHERE rtt.Template_Type_Code = 'BK'
SELECT Document_Name FROM Documents WHERE Template_ID IN (SELECT Template_ID FROM Templates WHERE Template_Type_Code = 'BK')
SELECT t.Template_Type_Code, COUNT(d.Document_ID) AS document_count FROM Templates t JOIN Documents d ON d.Template_ID = t.Template_ID GROUP BY t.Template_Type_Code
SELECT t.Template_Type_Code, COUNT(d.Document_ID) AS document_count FROM Templates t JOIN Documents d ON d.Template_ID = t.Template_ID GROUP BY t.Template_Type_Code
SELECT Ref_Template_Types.Template_Type_Code, COUNT(Documents.Document_ID) AS document_count FROM Documents JOIN Templates ON Documents.Template_ID = Templates.Template_ID JOIN Ref_Template_Types ON Templates.Template_Type_Code = Ref_Template_Types.Template_Type_Code GROUP BY Ref_Template_Types.Template_Type_Code ORDER BY document_count DESC LIMIT 1
SELECT Template_Type_Code FROM Documents JOIN Templates ON Documents.Template_ID = Templates.Template_ID GROUP BY Template_Type_Code ORDER BY COUNT(*) DESC LIMIT 1
SELECT Template_Type_Code FROM Ref_Template_Types WHERE Template_Type_Code NOT IN (SELECT Template_Type_Code FROM Templates)
SELECT Template_Type_Code FROM Ref_Template_Types WHERE Template_Type_Code NOT IN (SELECT Template_Type_Code FROM Templates)
SELECT Template_Type_Code, Template_Type_Description FROM Ref_Template_Types
SELECT Template_Type_Code, Template_Type_Description FROM Ref_Template_Types
SELECT Template_Type_Description FROM Ref_Template_Types WHERE Template_Type_Code = 'AD'
SELECT Template_Type_Description FROM Ref_Template_Types WHERE Template_Type_Code = 'AD'
SELECT Template_Type_Code FROM Ref_Template_Types WHERE Template_Type_Description = 'Book'
SELECT Template_Type_Code FROM Ref_Template_Types WHERE Template_Type_Description = 'Book'
SELECT DISTINCT r.template_type_description FROM templates t JOIN documents d ON d.template_id = t.template_id JOIN Ref_Template_Types r ON r.template_type_code = t.template_type_code
SELECT DISTINCT Document_Description FROM Documents JOIN Paragraphs ON Documents.Document_ID = Paragraphs.Document_ID
SELECT Template_ID FROM Templates WHERE Template_Type_Code = 'PPT'
SELECT T.Template_ID FROM Templates T JOIN Ref_Template_Types RTT ON T.Template_Type_Code = RTT.Template_Type_Code WHERE RTT.Template_Type_Description = 'Presentation'
SELECT COUNT(*) AS total_paragraphs FROM Paragraphs
SELECT COUNT(*) AS paragraph_count FROM Paragraphs
SELECT COUNT(*) AS paragraph_count FROM Documents d JOIN Paragraphs p ON d.Document_ID = p.Document_ID WHERE d.Document_Name = 'Summer Show'
SELECT COUNT(*) AS paragraph_count FROM Paragraphs p JOIN Documents d ON d.Document_ID = p.Document_ID WHERE d.Document_Name = 'Summer Show'
SELECT Other_Details FROM Paragraphs WHERE Paragraph_Text = 'Korea '
SELECT Other_Details FROM Paragraphs WHERE Paragraph_Text = 'Korea'
SELECT p.Paragraph_ID, p.Paragraph_Text FROM Paragraphs p JOIN Documents d ON d.Document_ID = p.Document_ID WHERE d.Document_Name = 'Welcome to NY'
SELECT p.Paragraph_ID, p.Paragraph_Text FROM Paragraphs p JOIN Documents d ON d.Document_ID = p.Document_ID WHERE d.Document_Name = 'Welcome to NY'
SELECT p.Paragraph_Text FROM Paragraphs p JOIN Documents d ON d.Document_ID = p.Document_ID WHERE d.Document_Name = 'Customer reviews'
SELECT p.Paragraph_Text FROM Paragraphs p JOIN Documents d ON d.Document_ID = p.Document_ID WHERE d.Document_Name = 'Customer reviews'
SELECT Document_ID, COUNT(*) AS paragraph_count FROM Paragraphs GROUP BY Document_ID ORDER BY Document_ID
SELECT Document_ID, COUNT(*) AS paragraph_count FROM Paragraphs GROUP BY Document_ID ORDER BY Document_ID
SELECT d.Document_ID, d.Document_Name, COUNT(p.Paragraph_ID) AS paragraph_count FROM Documents d LEFT JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID, d.Document_Name
SELECT d.Document_ID, d.Document_Name, COUNT(p.Paragraph_ID) AS paragraph_count FROM Documents d LEFT JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID, d.Document_Name
SELECT Document_ID FROM Paragraphs GROUP BY Document_ID HAVING COUNT(*) >= 2
SELECT Document_ID FROM Paragraphs GROUP BY Document_ID HAVING COUNT(*) >= 2
SELECT p.Document_ID, d.Document_Name, COUNT(*) AS paragraph_count FROM Paragraphs p JOIN Documents d ON d.Document_ID = p.Document_ID GROUP BY p.Document_ID, d.Document_Name ORDER BY paragraph_count DESC LIMIT 1
SELECT d.Document_ID, d.Document_Name FROM Documents d JOIN Paragraphs p ON d.Document_ID = p.Document_ID GROUP BY d.Document_ID, d.Document_Name ORDER BY COUNT(p.Paragraph_ID) DESC LIMIT 1
SELECT Document_ID FROM Paragraphs GROUP BY Document_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT Document_ID FROM Paragraphs GROUP BY Document_ID ORDER BY COUNT(*) ASC LIMIT 1
SELECT Document_ID FROM Paragraphs GROUP BY Document_ID HAVING COUNT(*) BETWEEN 1 AND 2
SELECT Document_ID FROM Paragraphs GROUP BY Document_ID HAVING COUNT(*) BETWEEN 1 AND 2
SELECT Document_ID FROM Paragraphs WHERE Paragraph_Text IN ('Brazil', 'Ireland')
SELECT Document_ID FROM Paragraphs WHERE Paragraph_Text IN ('Brazil', 'Ireland')
SELECT COUNT(*) AS teacher_count FROM teacher
SELECT COUNT(*) AS teacher_count FROM teacher
SELECT Name FROM teacher ORDER BY Age ASC
SELECT Name FROM teacher ORDER BY Age ASC
SELECT age, hometown FROM teacher
SELECT age, hometown FROM teacher
SELECT Name FROM teacher WHERE Hometown != 'Little Lever Urban District'
SELECT Name FROM teacher WHERE Hometown != 'Little Lever Urban District'
SELECT Name FROM teacher WHERE Age IN ('32', '33')
SELECT Name FROM teacher WHERE Age IN ('32', '33')
SELECT Hometown FROM teacher ORDER BY Age ASC LIMIT 1
SELECT Hometown FROM teacher ORDER BY Age ASC LIMIT 1
SELECT Hometown, COUNT(*) AS teacher_count FROM teacher GROUP BY Hometown
SELECT Hometown, COUNT(*) AS teacher_count FROM teacher GROUP BY Hometown
SELECT Hometown, COUNT(*) AS teacher_count FROM teacher GROUP BY Hometown ORDER BY teacher_count DESC LIMIT 1
SELECT Hometown, COUNT(*) AS teacher_count FROM teacher GROUP BY Hometown ORDER BY teacher_count DESC LIMIT 1
SELECT Hometown FROM teacher GROUP BY Hometown HAVING COUNT(*) >= 2
SELECT Hometown AS town FROM teacher GROUP BY Hometown HAVING COUNT(*) >= 2
SELECT T2.Name AS teacher_name, T3.Course AS course_name FROM course_arrange AS T1 JOIN teacher AS T2 ON T2.Teacher_ID = T1.Teacher_ID JOIN course AS T3 ON T3.Course_ID = T1.Course_ID
SELECT T2.Name AS teacher_name, T3.Course AS course_name FROM course_arrange AS T1 JOIN teacher AS T2 ON T2.Teacher_ID = T1.Teacher_ID JOIN course AS T3 ON T3.Course_ID = T1.Course_ID
SELECT T2.Name, T3.Course FROM course_arrange AS T1 JOIN teacher AS T2 ON T2.Teacher_ID = T1.Teacher_ID JOIN course AS T3 ON T3.Course_ID = T1.Course_ID ORDER BY T2.Name ASC
SELECT T2.Name, T3.Course FROM course_arrange AS T1 JOIN teacher AS T2 ON T2.Teacher_ID = T1.Teacher_ID JOIN course AS T3 ON T3.Course_ID = T1.Course_ID ORDER BY T2.Name ASC
SELECT T2.Name FROM course AS T1 JOIN teacher AS T2 ON T2.Teacher_ID = (SELECT T3.Teacher_ID FROM course_arrange AS T3 WHERE T3.Course_ID = (SELECT Course_ID FROM course WHERE Course = 'Math'))
SELECT T2.Name FROM course AS T1 JOIN teacher AS T2 ON T2.Teacher_ID = (SELECT T3.Teacher_ID FROM course_arrange AS T3 WHERE T3.Course_ID = T1.Course_ID AND T1.Course = 'Math')
SELECT t.Name, COUNT(ca.Course_ID) AS course_count FROM teacher t JOIN course_arrange ca ON t.Teacher_ID = ca.Teacher_ID GROUP BY t.Teacher_ID, t.Name
SELECT COUNT(*) AS total_teachers FROM ( SELECT t.Name, COUNT(ca.Course_ID) AS course_count FROM teacher t JOIN course_arrange ca ON t.Teacher_ID = ca.Teacher_ID GROUP BY t.Teacher_ID, t.Name )
SELECT T.Name FROM teacher AS T JOIN course_arrange AS CA ON T.Teacher_ID = CA.Teacher_ID GROUP BY T.Name HAVING COUNT(CA.Course_ID) >= 2
SELECT T.Name FROM teacher AS T JOIN course_arrange AS CA ON T.Teacher_ID = CA.Teacher_ID GROUP BY T.Teacher_ID HAVING COUNT(CA.Course_ID) >= 2
SELECT Name FROM teacher WHERE Teacher_ID NOT IN (SELECT Teacher_ID FROM course_arrange)
SELECT Name FROM teacher WHERE Teacher_ID NOT IN (SELECT Teacher_ID FROM course_arrange)
SELECT COUNT(*) AS visitor_count FROM visitor WHERE Age < 30
SELECT Name FROM visitor WHERE Level_of_membership > 4 ORDER BY Level_of_membership DESC
SELECT AVG(age) AS average_age FROM visitor WHERE level_of_membership <= 4
SELECT Name, Level_of_membership FROM visitor WHERE Level_of_membership > 4 ORDER BY Age DESC
SELECT Museum_ID, Name FROM museum ORDER BY Num_of_Staff DESC LIMIT 1
SELECT AVG(Num_of_Staff) AS avg_staff FROM museum WHERE Open_Year < '2009'
SELECT Open_Year, Num_of_Staff FROM museum WHERE Name = 'Plaza Museum'
SELECT Name FROM museum WHERE Num_of_Staff > (SELECT MIN(Num_of_Staff) FROM museum WHERE Open_Year > '2010')
SELECT v.ID, v.Name, v.Age FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID GROUP BY v.ID, v.Name, v.Age HAVING COUNT(vi.Museum_ID) > 1
SELECT v.ID, v.Name, v.Level_of_membership, SUM(vt.Total_spent) AS total_spent FROM visitor v JOIN visit vt ON v.ID = vt.visitor_ID GROUP BY v.ID, v.Name, v.Level_of_membership ORDER BY total_spent DESC LIMIT 1
SELECT m.Museum_ID, m.Name, COUNT(v.visitor_ID) AS visit_count FROM museum m JOIN visit v ON m.Museum_ID = v.Museum_ID GROUP BY m.Museum_ID, m.Name ORDER BY visit_count DESC LIMIT 1
SELECT Name FROM museum WHERE Museum_ID NOT IN (SELECT Museum_ID FROM visit)
SELECT v.Name, v.Age FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID ORDER BY vi.Num_of_Ticket DESC LIMIT 1
SELECT AVG(Num_of_Ticket) AS avg_tickets, MAX(Num_of_Ticket) AS max_tickets FROM visit
SELECT SUM(Total_spent) AS total_ticket_expense FROM visit JOIN visitor ON visitor.ID = visit.visitor_ID WHERE visitor.Level_of_membership = 1
SELECT v.Name FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID JOIN museum m ON vi.Museum_ID = m.Museum_ID WHERE m.Open_Year < '2009' INTERSECT SELECT v.Name FROM visitor v JOIN visit vi ON v.ID = vi.visitor_ID JOIN museum m ON vi.Museum_ID = m.Museum_ID WHERE m.Open_Year > '2011'
SELECT COUNT(*) AS visitor_count FROM visitor WHERE ID NOT IN ( SELECT visitor_ID FROM visit JOIN museum ON museum.Museum_ID = visit.Museum_ID WHERE museum.Open_Year > '2010' )
SELECT COUNT(*) AS museum_count FROM museum WHERE Open_Year < '2008' OR Open_Year > '2013'
SELECT COUNT(*) AS player_count FROM players
SELECT COUNT(*) AS player_count FROM players
SELECT COUNT(*) AS total_matches FROM matches
SELECT COUNT(*) AS match_count FROM matches
SELECT first_name, birth_date FROM players WHERE country_code = 'USA'
SELECT first_name, last_name, birth_date FROM players WHERE country_code = 'USA'
SELECT 'loser' AS type, AVG(loser_age) AS avg_age FROM matches UNION ALL SELECT 'winner' AS type, AVG(winner_age) AS avg_age FROM matches
SELECT 'loser' AS type, AVG(loser_age) AS avg_age FROM matches UNION ALL SELECT 'winner' AS type, AVG(winner_age) AS avg_age FROM matches
SELECT AVG(winner_rank) AS avg_winner_rank FROM matches
SELECT AVG(winner_rank) AS avg_winner_rank FROM matches
SELECT MAX(loser_rank) AS highest_loser_rank FROM matches
SELECT MIN(loser_rank) AS best_loser_rank FROM matches
SELECT COUNT(DISTINCT country_code) AS distinct_country_count FROM players
SELECT COUNT(DISTINCT country_code) AS distinct_countries FROM players
SELECT COUNT(DISTINCT loser_name) AS distinct_loser_names FROM matches
SELECT COUNT(DISTINCT loser_name) AS distinct_loser_names FROM matches
SELECT tourney_name FROM matches GROUP BY tourney_name HAVING COUNT(*) > 10
SELECT tourney_name AS tournament_name FROM matches GROUP BY tourney_name HAVING COUNT(*) > 10
SELECT winner_name FROM matches WHERE winner_name IN ( SELECT winner_name FROM matches WHERE year = 2013 ) AND winner_name IN ( SELECT winner_name FROM matches WHERE year = 2016 )
SELECT DISTINCT p.first_name, p.last_name FROM players p JOIN matches m ON p.player_id = m.winner_id WHERE m.year IN (2013, 2016) GROUP BY p.player_id, p.first_name, p.last_name HAVING COUNT(DISTINCT m.year) = 2
SELECT COUNT(*) AS match_count FROM matches WHERE year IN (2013, 2016)
SELECT COUNT(*) AS match_count FROM matches WHERE year IN (2013, 2016)
SELECT p.country_code, p.first_name FROM players p JOIN matches m ON p.player_id = m.winner_id WHERE m.tourney_name IN ('WTA Championships', 'Australian Open') GROUP BY p.player_id, p.country_code, p.first_name HAVING COUNT(DISTINCT m.tourney_name) = 2
SELECT DISTINCT p.first_name, p.country_code FROM players p JOIN matches m ON p.player_id = m.winner_id WHERE m.tourney_name IN ('WTA Championships', 'Australian Open') GROUP BY p.player_id, p.first_name, p.country_code HAVING COUNT(DISTINCT m.tourney_name) = 2
SELECT first_name, country_code FROM players ORDER BY birth_date ASC LIMIT 1
SELECT first_name, country_code FROM players ORDER BY birth_date ASC LIMIT 1
SELECT first_name, last_name FROM players ORDER BY birth_date
SELECT first_name, last_name FROM players ORDER BY birth_date
SELECT first_name, last_name FROM players WHERE hand = 'L' ORDER BY birth_date
SELECT first_name, last_name FROM players WHERE hand = 'L' ORDER BY birth_date
SELECT first_name, last_name, country_code, SUM(tours) AS total_tours FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.player_id, first_name, last_name, country_code ORDER BY total_tours DESC LIMIT 1
SELECT first_name, country_code FROM players WHERE player_id = (SELECT player_id FROM rankings GROUP BY player_id ORDER BY SUM(tours) DESC LIMIT 1)
SELECT year AS most_matches_year, COUNT(*) AS match_count FROM matches GROUP BY year ORDER BY match_count DESC LIMIT 1
SELECT year AS most_matches_year, COUNT(*) AS match_count FROM matches GROUP BY year ORDER BY match_count DESC LIMIT 1
SELECT winner_name, SUM(winner_rank_points) AS total_rank_points FROM matches GROUP BY winner_name ORDER BY COUNT(winner_id) DESC, total_rank_points DESC LIMIT 1
SELECT p.first_name, p.last_name, SUM(r.ranking_points) AS total_rank_points FROM players p JOIN matches m ON m.winner_id = p.player_id JOIN rankings r ON r.player_id = p.player_id GROUP BY p.player_id ORDER BY COUNT(m.match_num) DESC, total_rank_points DESC LIMIT 1
SELECT p.first_name, p.last_name FROM players p JOIN matches m ON m.winner_id = p.player_id WHERE m.tourney_name = 'Australian Open' ORDER BY m.winner_rank_points DESC LIMIT 1
SELECT winner_name FROM matches JOIN players ON players.player_id = matches.winner_id WHERE tourney_name = 'Australian Open' ORDER BY winner_rank_points DESC LIMIT 1
SELECT loser_name, winner_name FROM matches ORDER BY minutes DESC LIMIT 1
SELECT winner_name, loser_name FROM matches ORDER BY minutes DESC LIMIT 1
SELECT p.player_id, p.first_name, AVG(r.ranking) AS avg_ranking FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.player_id, p.first_name
SELECT p.first_name, AVG(r.ranking) AS avg_ranking FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.player_id, p.first_name
SELECT p.player_id, p.first_name, SUM(r.ranking_points) AS total_ranking_points FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.player_id, p.first_name
SELECT p.first_name, SUM(r.ranking_points) AS total_ranking_points FROM players p JOIN rankings r ON p.player_id = r.player_id GROUP BY p.player_id, p.first_name
SELECT country_code, COUNT(*) AS player_count FROM players GROUP BY country_code
SELECT country_code AS country, COUNT(*) AS player_count FROM players GROUP BY country_code ORDER BY player_count DESC
SELECT country_code AS country, COUNT(*) AS player_count FROM players GROUP BY country_code ORDER BY player_count DESC LIMIT 1
SELECT country_code AS country_code, COUNT(*) AS player_count FROM players GROUP BY country_code ORDER BY player_count DESC LIMIT 1
SELECT country_code AS country_code FROM players GROUP BY country_code HAVING COUNT(*) > 50
SELECT country_code AS country_code FROM players GROUP BY country_code HAVING COUNT(*) > 50
SELECT ranking_date, SUM(tours) AS total_tours FROM rankings GROUP BY ranking_date ORDER BY ranking_date
SELECT ranking_date, SUM(tours) AS total_tours FROM rankings GROUP BY ranking_date ORDER BY ranking_date
SELECT year, COUNT(*) AS match_count FROM matches GROUP BY year
SELECT year, COUNT(*) AS match_count FROM matches GROUP BY year ORDER BY year
SELECT winner_name, winner_rank FROM matches ORDER BY winner_age ASC LIMIT 3
SELECT winner_name, winner_rank FROM matches ORDER BY winner_age ASC LIMIT 3
SELECT COUNT(DISTINCT winner_id) AS winner_count FROM matches WHERE winner_name IN (SELECT winner_name FROM matches WHERE tourney_name = 'WTA Championships') AND winner_hand = 'L'
SELECT COUNT(*) AS left_handed_winner_count FROM matches m JOIN players p ON p.player_id = m.winner_id WHERE m.tourney_name = 'WTA Championships' AND p.hand = 'L'
SELECT p.first_name, p.country_code, p.birth_date FROM players p JOIN matches m ON p.player_id = m.winner_id ORDER BY m.winner_rank_points DESC LIMIT 1
SELECT p.first_name, p.country_code, p.birth_date FROM players p JOIN matches m ON p.player_id = m.winner_id GROUP BY p.player_id ORDER BY SUM(m.winner_rank_points) DESC LIMIT 1
SELECT hand, COUNT(*) AS player_count FROM players GROUP BY hand
SELECT hand, COUNT(*) AS player_count FROM players GROUP BY hand
SELECT COUNT(*) AS captured_ships FROM ship WHERE disposition_of_ship = 'Captured'
SELECT name, tonnage FROM ship ORDER BY name DESC
SELECT name, date, result FROM battle
SELECT MIN(killed) AS min_deaths, MAX(killed) AS max_deaths FROM death
SELECT AVG(injured) AS avg_injuries FROM death
SELECT d.killed, d.injured FROM death d JOIN ship s ON s.id = d.caused_by_ship_id WHERE s.tonnage = 't'
SELECT name, result FROM battle WHERE bulgarian_commander != 'Boril'
SELECT DISTINCT b.id, b.name FROM battle b JOIN ship s ON s.lost_in_battle = b.id WHERE s.ship_type = 'Brig'
SELECT b.id, b.name FROM battle b JOIN death d ON d.caused_by_ship_id = b.id GROUP BY b.id, b.name HAVING SUM(d.killed) > 10
SELECT caused_by_ship_id AS ship_id, name AS ship_name, SUM(injured) AS total_injuries FROM ship JOIN death ON ship.id = death.caused_by_ship_id GROUP BY caused_by_ship_id, name ORDER BY total_injuries DESC LIMIT 1
SELECT DISTINCT name FROM battle WHERE bulgarian_commander = 'Kaloyan' AND latin_commander = 'Baldwin I'
SELECT COUNT(DISTINCT result) AS result_count FROM battle
SELECT COUNT(*) AS battle_count FROM battle WHERE id NOT IN (SELECT id FROM ship WHERE tonnage = '225' AND lost_in_battle > 0)
SELECT b.name, b.date FROM battle b JOIN ship s1 ON s1.lost_in_battle = 1 JOIN ship s2 ON s2.lost_in_battle = 1 WHERE s1.name = 'Lettice' AND s2.name = 'HMS Atalanta'
SELECT name, result, bulgarian_commander FROM battle WHERE id NOT IN (SELECT id FROM ship WHERE location = 'English Channel' AND lost_in_battle > 0)
SELECT note FROM death WHERE note LIKE '%East%'
SELECT line_1, line_2 FROM Addresses
SELECT line_1, line_2 FROM Addresses
SELECT COUNT(*) AS total_courses FROM courses
SELECT COUNT(*) AS course_count FROM Courses
SELECT course_description FROM Courses WHERE course_name = 'math'
SELECT course_description FROM Courses WHERE course_name = 'math'
SELECT zip_postcode FROM Addresses WHERE city = 'Port Chelsea'
SELECT zip_postcode FROM addresses WHERE city = 'Port Chelsea'
SELECT d.department_name, d.department_id, COUNT(dp.degree_program_id) AS degree_count FROM Departments d JOIN Degree_Programs dp ON d.department_id = dp.department_id GROUP BY d.department_id, d.department_name ORDER BY degree_count DESC LIMIT 1
SELECT department_name, department_id FROM Departments WHERE department_id = (SELECT department_id FROM Degree_Programs GROUP BY department_id ORDER BY COUNT(*) DESC LIMIT 1)
SELECT COUNT(DISTINCT department_id) AS department_count FROM degree_programs
SELECT COUNT(DISTINCT department_id) AS department_count FROM degree_programs
SELECT COUNT(DISTINCT degree_summary_name) AS degree_count FROM degree_programs
SELECT COUNT(DISTINCT degree_summary_name) AS degree_count FROM degree_programs
SELECT COUNT(*) AS degree_count FROM Degree_Programs dp JOIN Departments d ON dp.department_id = d.department_id WHERE d.department_name = 'engineer'
SELECT COUNT(*) AS degree_count FROM Degree_Programs dp JOIN Departments d ON dp.department_id = d.department_id WHERE d.department_name = 'engineer'
SELECT section_name, section_description FROM Sections
SELECT section_name, section_description FROM Sections
SELECT course_name, course_id FROM Courses WHERE course_id IN (SELECT course_id FROM Sections GROUP BY course_id HAVING COUNT(*) <= 2)
SELECT course_name, course_id FROM Courses WHERE course_id NOT IN (SELECT course_id FROM Sections GROUP BY course_id HAVING COUNT(*) >= 2)
SELECT section_name FROM sections ORDER BY section_name DESC
SELECT section_name FROM sections ORDER BY section_name DESC
SELECT s.semester_name, s.semester_id FROM Semesters s JOIN Student_Enrolment se ON s.semester_id = se.semester_id GROUP BY s.semester_id ORDER BY COUNT(*) DESC LIMIT 1
SELECT semester_name, semester_id FROM Semesters WHERE semester_id = ( SELECT semester_id FROM Student_Enrolment GROUP BY semester_id ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT department_description FROM Departments WHERE department_name LIKE '%computer%'
SELECT department_description FROM Departments WHERE department_name LIKE '%computer%'
SELECT s.first_name, s.middle_name, s.last_name, s.student_id FROM Students s JOIN Student_Enrolment se ON s.student_id = se.student_id GROUP BY s.student_id HAVING COUNT(DISTINCT se.degree_program_id) = 2
SELECT s.first_name, s.middle_name, s.last_name, s.student_id FROM Students s JOIN Student_Enrolment se ON s.student_id = se.student_id GROUP BY s.student_id HAVING COUNT(DISTINCT se.degree_program_id) = 2
SELECT s.first_name, s.middle_name, s.last_name FROM Students s JOIN Student_Enrolment se ON se.student_id = s.student_id JOIN Degree_Programs dp ON dp.degree_program_id = se.degree_program_id WHERE dp.degree_summary_name = 'Bachelor'
SELECT s.first_name, s.middle_name, s.last_name FROM Students s JOIN Student_Enrolment se ON se.student_id = s.student_id JOIN Degree_Programs dp ON dp.degree_program_id = se.degree_program_id WHERE dp.degree_summary_name = 'Bachelor'
SELECT degree_summary_name AS program_type, COUNT(*) AS student_count FROM Student_Enrolment e JOIN Degree_Programs d ON d.degree_program_id = e.degree_program_id GROUP BY program_type ORDER BY student_count DESC LIMIT 1
SELECT dp.degree_summary_name, COUNT(*) AS student_count FROM Student_Enrolment se JOIN Degree_Programs dp ON dp.degree_program_id = se.degree_program_id GROUP BY dp.degree_summary_name ORDER BY student_count DESC LIMIT 1
SELECT d.degree_program_id, d.degree_summary_name, COUNT(*) AS student_count FROM Student_Enrolment e JOIN Degree_Programs d ON d.degree_program_id = e.degree_program_id GROUP BY d.degree_program_id, d.degree_summary_name ORDER BY student_count DESC LIMIT 1
SELECT dp.degree_program_id, dp.degree_summary_name FROM Degree_Programs dp JOIN Student_Enrolment se ON dp.degree_program_id = se.degree_program_id GROUP BY dp.degree_program_id, dp.degree_summary_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT s.student_id, s.first_name, s.middle_name, s.last_name, COUNT(se.student_id) AS enrollment_count FROM Students s JOIN Student_Enrolment se ON s.student_id = se.student_id GROUP BY s.student_id, s.first_name, s.middle_name, s.last_name ORDER BY enrollment_count DESC LIMIT 1
SELECT s.first_name, s.middle_name, s.last_name, s.student_id, COUNT(se.student_enrolment_id) AS enrollment_count FROM Students s JOIN Student_Enrolment se ON s.student_id = se.student_id GROUP BY s.student_id, s.first_name, s.middle_name, s.last_name ORDER BY enrollment_count DESC LIMIT 1
SELECT semester_name FROM semesters WHERE semester_id NOT IN (SELECT semester_id FROM student_enrolment)
SELECT semester_name FROM semesters WHERE semester_id NOT IN (SELECT semester_id FROM student_enrolment)
SELECT course_name FROM Courses WHERE course_id IN (SELECT course_id FROM Student_Enrolment_Courses)
SELECT course_name FROM Courses WHERE course_id IN (SELECT course_id FROM Student_Enrolment_Courses)
SELECT c.course_name, COUNT(*) AS enrollment_count FROM Courses c JOIN Student_Enrolment_Courses sec ON c.course_id = sec.course_id GROUP BY c.course_id, c.course_name ORDER BY enrollment_count DESC LIMIT 1
SELECT c.course_name, COUNT(*) AS student_count FROM Courses c JOIN Student_Enrolment_Courses sec ON c.course_id = sec.course_id GROUP BY c.course_id, c.course_name ORDER BY student_count DESC LIMIT 1
SELECT last_name FROM Students WHERE current_address_id IN ( SELECT address_id FROM Addresses WHERE state_province_county = 'North Carolina' ) AND student_id NOT IN ( SELECT student_id FROM Student_Enrolment )
SELECT last_name FROM Students WHERE current_address_id IN ( SELECT address_id FROM Addresses WHERE state_province_county = 'North Carolina' ) AND student_id NOT IN ( SELECT student_id FROM Student_Enrolment )
SELECT t.transcript_date, t.transcript_id FROM Transcripts t JOIN Transcript_Contents tc ON t.transcript_id = tc.transcript_id GROUP BY t.transcript_id HAVING COUNT(tc.student_course_id) >= 2
SELECT t.transcript_date, t.transcript_id FROM Transcripts t JOIN Transcript_Contents tc ON t.transcript_id = tc.transcript_id GROUP BY t.transcript_id HAVING COUNT(tc.student_course_id) >= 2
SELECT cell_mobile_number FROM Students WHERE first_name = 'Timmothy' AND last_name = 'Ward'
SELECT cell_mobile_number FROM Students WHERE first_name = 'Timmothy' AND last_name = 'Ward'
SELECT first_name, middle_name, last_name FROM students ORDER BY date_first_registered ASC LIMIT 1
SELECT first_name, middle_name, last_name FROM students ORDER BY date_first_registered ASC LIMIT 1
SELECT first_name, middle_name, last_name FROM Students WHERE date_left IS NOT NULL ORDER BY date_left ASC LIMIT 1
SELECT first_name, middle_name, last_name FROM Students WHERE date_left IS NOT NULL ORDER BY date_left ASC LIMIT 1
SELECT first_name FROM students WHERE current_address_id != permanent_address_id
SELECT first_name FROM students WHERE current_address_id != permanent_address_id
SELECT a.address_id, a.line_1, a.line_2, a.line_3 FROM Addresses a JOIN Students s ON a.address_id = s.current_address_id GROUP BY a.address_id, a.line_1, a.line_2, a.line_3 ORDER BY COUNT(s.student_id) DESC LIMIT 1
SELECT a.address_id, a.line_1, a.line_2 FROM Addresses a JOIN Students s ON a.address_id = s.current_address_id GROUP BY a.address_id, a.line_1, a.line_2 ORDER BY COUNT(s.student_id) DESC LIMIT 1
SELECT AVG(strftime('%Y-%m', transcript_date)) AS average_month FROM transcripts
SELECT AVG(transcript_date) AS average_transcript_date FROM transcripts
SELECT transcript_date AS date, other_details AS details FROM Transcripts ORDER BY transcript_date ASC LIMIT 1
SELECT transcript_date, other_details FROM Transcripts ORDER BY transcript_date ASC LIMIT 1
SELECT COUNT(*) AS transcript_count FROM transcripts
SELECT COUNT(*) AS transcript_count FROM transcripts
SELECT transcript_date AS last_transcript_release_date FROM transcripts ORDER BY transcript_date DESC LIMIT 1
SELECT transcript_date AS last_transcript_date FROM transcripts ORDER BY transcript_date DESC LIMIT 1
SELECT student_course_id, COUNT(transcript_id) AS transcript_count FROM Transcript_Contents GROUP BY student_course_id ORDER BY transcript_count DESC LIMIT 1
SELECT c.course_id, COUNT(*) AS transcript_count FROM Courses c JOIN Student_Enrolment_Courses sec ON c.course_id = sec.course_id JOIN Transcript_Contents tc ON sec.student_course_id = tc.student_course_id GROUP BY c.course_id ORDER BY transcript_count DESC LIMIT 1
SELECT transcript_date, transcript_id FROM Transcripts GROUP BY transcript_date, transcript_id ORDER BY COUNT(*) ASC LIMIT 1
SELECT transcript_date, transcript_id FROM Transcripts WHERE transcript_id = (SELECT transcript_id FROM Transcript_Contents GROUP BY transcript_id ORDER BY COUNT(*) ASC LIMIT 1)
SELECT semester_name FROM semesters WHERE semester_id IN ( SELECT semester_id FROM student_enrolment WHERE degree_program_id = 2 ) AND semester_id IN ( SELECT semester_id FROM student_enrolment WHERE degree_program_id = 3 )
SELECT semester_id FROM Student_Enrolment WHERE degree_program_id IN (2, 3) GROUP BY semester_id HAVING COUNT(DISTINCT degree_program_id) = 2
SELECT COUNT(DISTINCT current_address_id) AS address_count FROM Students
SELECT DISTINCT a.address_id, a.line_1, a.line_2, a.line_3, a.city, a.zip_postcode, a.state_province_county, a.country, a.other_address_details FROM Addresses a JOIN Students s ON s.current_address_id = a.address_id OR s.permanent_address_id = a.address_id
SELECT other_student_details FROM students ORDER BY other_student_details DESC
SELECT other_student_details FROM students ORDER BY last_name DESC, first_name DESC
SELECT section_description FROM Sections WHERE section_name = 'h'
SELECT section_description FROM sections WHERE section_name = 'h'
SELECT first_name FROM students WHERE permanent_address_id IN (SELECT address_id FROM addresses WHERE country = 'Haiti') OR cell_mobile_number = '09700166582'
SELECT first_name FROM students WHERE permanent_address_id IN (SELECT address_id FROM addresses WHERE country = 'Haiti') OR cell_mobile_number = '09700166582'
SELECT Title FROM Cartoon ORDER BY Title
SELECT Title FROM Cartoon ORDER BY Title
SELECT Title FROM Cartoon WHERE Directed_by = 'Ben Jones'
SELECT Title FROM Cartoon WHERE Directed_by = 'Ben Jones'
SELECT COUNT(*) AS cartoon_count FROM Cartoon WHERE Written_by = 'Joseph Kuhr'
SELECT COUNT(*) AS cartoon_count FROM Cartoon WHERE Written_by = 'Joseph Kuhr'
SELECT Title, Directed_by, strftime('%Y-%m-%d', Original_air_date) AS air_date FROM Cartoon ORDER BY air_date
SELECT Title, Directed_by FROM Cartoon ORDER BY Original_air_date
SELECT Title FROM Cartoon WHERE Directed_by IN ('Ben Jones', 'Brandon Vietti')
SELECT Title FROM Cartoon WHERE Directed_by IN ('Ben Jones', 'Brandon Vietti')
SELECT Country, COUNT(*) AS channel_count FROM TV_Channel GROUP BY Country ORDER BY channel_count DESC LIMIT 1
SELECT Country, COUNT(*) AS channel_count FROM TV_Channel GROUP BY Country ORDER BY channel_count DESC LIMIT 1
SELECT COUNT(DISTINCT series_name) AS series_count, COUNT(DISTINCT content) AS content_count FROM TV_Channel
SELECT COUNT(DISTINCT series_name) AS series_count, COUNT(DISTINCT content) AS content_count FROM TV_Channel
SELECT Content FROM TV_Channel WHERE series_name = 'Sky Radio'
SELECT Content FROM TV_Channel WHERE series_name = 'Sky Radio'
SELECT Package_Option FROM TV_Channel WHERE series_name = 'Sky Radio'
SELECT Package_Option FROM TV_Channel WHERE series_name = 'Sky Radio'
SELECT COUNT(*) AS channel_count FROM TV_Channel WHERE Language = 'English'
SELECT COUNT(*) AS english_channel_count FROM TV_Channel WHERE Language = 'English'
SELECT Language, COUNT(*) AS channel_count FROM TV_Channel GROUP BY Language ORDER BY channel_count ASC LIMIT 1
SELECT Language, COUNT(*) AS channel_count FROM TV_Channel GROUP BY Language ORDER BY channel_count ASC LIMIT 1
SELECT Language, COUNT(*) AS channel_count FROM TV_Channel GROUP BY Language
SELECT Language, COUNT(*) AS channel_count FROM TV_Channel GROUP BY Language
SELECT TV_Channel.series_name FROM TV_Channel JOIN Cartoon ON TV_Channel.id = Cartoon.Channel WHERE Cartoon.Title = 'The Rise of the Blue Beetle!'
SELECT TV_Channel.series_name FROM TV_Channel JOIN Cartoon ON TV_Channel.id = Cartoon.Channel WHERE Cartoon.Title = 'The Rise of the Blue Beetle'
SELECT c.Title FROM Cartoon c JOIN TV_series ts ON ts.Channel = c.Channel JOIN TV_Channel tc ON tc.id = ts.Channel WHERE tc.series_name = 'Sky Radio'
SELECT c.Title FROM Cartoon c JOIN TV_Channel tc ON tc.id = c.Channel WHERE tc.series_name = 'Sky Radio'
SELECT Episode FROM TV_series ORDER BY Rating DESC
SELECT Episode FROM TV_series ORDER BY Rating DESC
SELECT Episode, Rating FROM TV_series ORDER BY Rating DESC LIMIT 3
SELECT Episode, Rating FROM TV_series ORDER BY Rating DESC LIMIT 3
SELECT MIN(Share) AS min_share, MAX(Share) AS max_share FROM TV_series
SELECT MAX(Share) AS max_share, MIN(Share) AS min_share FROM TV_series
SELECT Air_Date FROM TV_series WHERE Episode = 'A Love of a Lifetime'
SELECT Air_Date FROM TV_series WHERE Episode = 'A Love of a Lifetime'
SELECT Weekly_Rank FROM TV_series WHERE Episode = 'A Love of a Lifetime'
SELECT Weekly_Rank FROM TV_series WHERE Episode = 'A Love of a Lifetime'
SELECT TV_Channel.series_name FROM TV_series JOIN TV_Channel ON TV_series.Channel = TV_Channel.id WHERE TV_series.Episode = 'A Love of a Lifetime'
SELECT TV_Channel.series_name FROM TV_series JOIN TV_Channel ON TV_series.Channel = TV_Channel.id WHERE TV_series.Episode = 'A Love of a Lifetime'
SELECT T2.Episode FROM TV_Channel AS T1 JOIN TV_series AS T2 ON T2.Channel = T1.id WHERE T1.series_name = 'Sky Radio'
SELECT T2.Episode FROM TV_Channel AS T1 JOIN TV_series AS T2 ON T2.Channel = T1.id WHERE T1.series_name = 'Sky Radio'
SELECT directed_by, COUNT(*) AS cartoon_count FROM Cartoon GROUP BY directed_by
SELECT directed_by AS director, COUNT(*) AS cartoon_count FROM Cartoon GROUP BY directed_by
SELECT production_code, channel FROM Cartoon ORDER BY original_air_date DESC LIMIT 1
SELECT production_code, channel FROM Cartoon ORDER BY original_air_date DESC LIMIT 1
SELECT Package_Option, series_name FROM TV_Channel WHERE Hight_definition_TV = 'yes'
SELECT Package_Option, series_name FROM TV_Channel WHERE Hight_definition_TV = 'yes'
SELECT DISTINCT t.Country FROM TV_Channel t JOIN TV_series s ON t.id = s.Channel JOIN Cartoon c ON s.id = c.id WHERE c.Written_by = 'Todd Casey'
SELECT DISTINCT t.Country FROM TV_Channel t JOIN Cartoon c ON t.id = c.Channel WHERE c.Written_by = 'Todd Casey'
SELECT Country FROM TV_Channel WHERE id NOT IN (SELECT Channel FROM Cartoon WHERE Written_by = 'Todd Casey')
SELECT DISTINCT Country FROM TV_Channel WHERE id NOT IN (SELECT Channel FROM Cartoon WHERE Written_by = 'Todd Casey')
SELECT DISTINCT tc.series_name, tc.Country FROM TV_Channel tc JOIN Cartoon c ON tc.id = c.Channel WHERE c.Directed_by IN ('Ben Jones', 'Michael Chang')
SELECT DISTINCT tc.series_name, tc.Country FROM TV_Channel tc JOIN Cartoon c ON tc.id = c.Channel WHERE c.Directed_by IN ('Ben Jones', 'Michael Chang')
SELECT Pixel_aspect_ratio_PAR, Country FROM TV_Channel WHERE Language != 'English'
SELECT Pixel_aspect_ratio_PAR, Country FROM TV_Channel WHERE Language != 'English'
SELECT id FROM TV_Channel GROUP BY Country HAVING COUNT(*) > 2
SELECT id FROM TV_Channel GROUP BY id HAVING COUNT(*) > 2
SELECT id FROM TV_Channel WHERE id NOT IN (SELECT channel FROM Cartoon WHERE directed_by = 'Ben Jones')
SELECT id FROM TV_Channel WHERE id NOT IN (SELECT channel FROM Cartoon WHERE directed_by = 'Ben Jones')
SELECT Package_Option FROM TV_Channel WHERE id NOT IN (SELECT Channel FROM Cartoon WHERE Directed_by = 'Ben Jones')
SELECT Package_Option FROM TV_Channel WHERE id NOT IN (SELECT Channel FROM Cartoon WHERE Directed_by = 'Ben Jones')
SELECT COUNT(*) AS player_count FROM poker_player
SELECT COUNT(*) AS player_count FROM poker_player
SELECT Earnings AS earnings FROM poker_player ORDER BY Earnings DESC
SELECT Earnings AS player_earnings FROM poker_player ORDER BY player_earnings DESC
SELECT Final_Table_Made, Best_Finish FROM poker_player
SELECT Final_Table_Made, Best_Finish FROM poker_player
SELECT AVG(Earnings) AS average_earnings FROM poker_player
SELECT AVG(Earnings) AS average_earnings FROM poker_player
SELECT Money_Rank FROM poker_player ORDER BY Earnings DESC LIMIT 1
SELECT Money_Rank FROM poker_player ORDER BY Earnings DESC LIMIT 1
SELECT MAX(Final_Table_Made) AS max_final_tables FROM poker_player WHERE Earnings < 200000
SELECT MAX(Final_Table_Made) AS max_final_tables FROM poker_player WHERE Earnings < 200000
SELECT p.Name FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID
SELECT p.Name FROM poker_player pp JOIN people p ON pp.People_ID = p.People_ID
SELECT p.Name FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID WHERE pp.Earnings > 300000
SELECT p.Name FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID WHERE pp.Earnings > 300000
SELECT p.Name FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID ORDER BY pp.Final_Table_Made ASC
SELECT p.Name, pp.Final_Table_Made FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID ORDER BY pp.Final_Table_Made ASC
SELECT p.Birth_Date FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID ORDER BY pp.Earnings ASC LIMIT 1
SELECT p.Birth_Date FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID ORDER BY pp.Earnings ASC LIMIT 1
SELECT p.Money_Rank FROM poker_player p JOIN people pe ON pe.People_ID = p.People_ID ORDER BY pe.Height DESC LIMIT 1
SELECT p.Money_Rank FROM poker_player p JOIN people pe ON pe.People_ID = p.People_ID ORDER BY pe.Height DESC LIMIT 1
SELECT AVG(p.Earnings) AS average_earnings FROM poker_player p JOIN people pe ON pe.People_ID = p.People_ID WHERE pe.Height > 200
SELECT AVG(p.Earnings) AS avg_earnings FROM poker_player p JOIN people pe ON pe.People_ID = p.People_ID WHERE pe.Height > 200
SELECT p.Name FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID ORDER BY pp.Earnings DESC
SELECT p.Name FROM poker_player pp JOIN people p ON p.People_ID = pp.People_ID ORDER BY pp.Earnings DESC
SELECT Nationality, COUNT(*) AS Number_of_People FROM people GROUP BY Nationality
SELECT Nationality, COUNT(*) AS People_Count FROM people GROUP BY Nationality
SELECT Nationality, COUNT(*) AS count FROM people GROUP BY Nationality ORDER BY count DESC LIMIT 1
SELECT Nationality AS most_common_nationality FROM people GROUP BY Nationality ORDER BY COUNT(*) DESC LIMIT 1
SELECT Nationality FROM people GROUP BY Nationality HAVING COUNT(*) >= 2
SELECT Nationality FROM people GROUP BY Nationality HAVING COUNT(*) >= 2
SELECT Name, Birth_Date FROM people ORDER BY Name ASC
SELECT Name, Birth_Date FROM people ORDER BY Name
SELECT Name FROM people WHERE Nationality != 'Russia'
SELECT Name FROM people WHERE Nationality != 'Russia'
SELECT Name FROM people WHERE People_ID NOT IN (SELECT People_ID FROM poker_player)
SELECT Name FROM people WHERE People_ID NOT IN (SELECT People_ID FROM poker_player)
SELECT COUNT(DISTINCT Nationality) AS distinct_nationalities FROM people
SELECT COUNT(DISTINCT Nationality) AS nationality_count FROM people
SELECT COUNT(DISTINCT state) AS state_count FROM area_code_state
SELECT contestant_number, contestant_name FROM contestants ORDER BY contestant_name DESC
SELECT vote_id, phone_number, state FROM votes
SELECT MAX(area_code) AS max_area_code, MIN(area_code) AS min_area_code FROM area_code_state
SELECT MAX(created) AS last_date_created FROM votes WHERE state = 'CA'
SELECT contestant_name FROM contestants WHERE contestant_name != 'Jessie Alloway'
SELECT DISTINCT state, created FROM votes
SELECT c.contestant_number, c.contestant_name, COUNT(v.vote_id) AS vote_count FROM CONTESTANTS c JOIN VOTES v ON c.contestant_number = v.contestant_number GROUP BY c.contestant_number, c.contestant_name HAVING COUNT(v.vote_id) >= 2
SELECT c.contestant_number, c.contestant_name, COUNT(v.vote_id) AS vote_count FROM CONTESTANTS c JOIN VOTES v ON c.contestant_number = v.contestant_number GROUP BY c.contestant_number, c.contestant_name ORDER BY vote_count ASC LIMIT 1
SELECT COUNT(*) AS vote_count FROM votes WHERE state IN ('NY', 'CA')
SELECT COUNT(*) AS unvoted_contestants FROM CONTESTANTS WHERE contestant_number NOT IN (SELECT contestant_number FROM VOTES)
SELECT a.area_code, COUNT(v.vote_id) AS vote_count FROM VOTES v JOIN AREA_CODE_STATE a ON a.area_code = (SELECT area_code FROM AREA_CODE_STATE WHERE state = (SELECT state FROM VOTES WHERE vote_id = v.vote_id LIMIT 1)) GROUP BY a.area_code ORDER BY vote_count DESC LIMIT 1
SELECT v.created, v.state, v.phone_number FROM votes v JOIN contestants c ON c.contestant_number = v.contestant_number WHERE c.contestant_name = 'Tabatha Gehling'
SELECT DISTINCT a.area_code FROM area_code_state a JOIN votes v ON a.state = v.state JOIN contestants c ON c.contestant_number = v.contestant_number WHERE c.contestant_name = 'Tabatha Gehling' INTERSECT SELECT DISTINCT a.area_code FROM area_code_state a JOIN votes v ON a.state = v.state JOIN contestants c ON c.contestant_number = v.contestant_number WHERE c.contestant_name = 'Kelly Clauss'
SELECT contestant_name FROM contestants WHERE contestant_name LIKE '%Al%'
SELECT name FROM country WHERE indepyear > 1950
SELECT name FROM country WHERE indepyear > 1950
SELECT COUNT(*) AS republic_count FROM country WHERE GovernmentForm = 'Republic'
SELECT COUNT(*) AS republic_count FROM country WHERE GovernmentForm = 'Republic'
SELECT SUM(SurfaceArea) AS total_surface_area FROM country WHERE Region = 'Caribbean'
SELECT SUM(SurfaceArea) AS total_surface_area FROM country WHERE Region = 'Caribbean'
SELECT Continent FROM country WHERE Name = 'Anguilla'
SELECT continent FROM country WHERE name = 'Anguilla'
SELECT T2.Region FROM city AS T1 JOIN country AS T2 ON T1.CountryCode = T2.Code WHERE T1.Name = 'Kabul'
SELECT T1.Region FROM country AS T1 JOIN city AS T2 ON T1.Code = T2.CountryCode WHERE T2.Name = 'Kabul'
SELECT Language, Percentage FROM countrylanguage JOIN country ON country.Code = countrylanguage.CountryCode WHERE country.Name = 'Aruba' ORDER BY Percentage DESC LIMIT 1
SELECT Language FROM countrylanguage WHERE CountryCode = (SELECT Code FROM country WHERE Name = 'Aruba') AND IsOfficial = 'T' ORDER BY Percentage DESC LIMIT 1
SELECT Population, LifeExpectancy FROM country WHERE Name = 'Brazil'
SELECT Population, LifeExpectancy FROM country WHERE Name = 'Brazil'
SELECT region, population FROM country WHERE name = 'Angola'
SELECT region, population FROM country WHERE name = 'Angola'
SELECT AVG(LifeExpectancy) AS avg_life_expectancy FROM country WHERE Region = 'Central Africa'
SELECT AVG(LifeExpectancy) AS avg_life_expectancy FROM country WHERE Continent = 'Africa' AND Region = 'Central Africa'
SELECT name FROM country WHERE continent = 'Asia' ORDER BY lifeexpectancy ASC LIMIT 1
SELECT name FROM country WHERE continent = 'Asia' ORDER BY lifeexpectancy ASC LIMIT 1
SELECT SUM(Population) AS total_population, MAX(GNP) AS max_gnp FROM country WHERE Continent = 'Asia'
SELECT SUM(Population) AS total_population, MAX(GNP) AS largest_GNP FROM country WHERE Continent = 'Asia'
SELECT AVG(LifeExpectancy) AS avg_life_expectancy FROM country WHERE Continent = 'Africa' AND GovernmentForm = 'Republic'
SELECT AVG(LifeExpectancy) AS avg_life_expectancy FROM country WHERE Continent = 'Africa' AND GovernmentForm = 'Republic'
SELECT SUM(SurfaceArea) AS total_surface_area FROM country WHERE Continent IN ('Asia', 'Europe')
SELECT SUM(SurfaceArea) AS total_surface_area FROM country WHERE Continent IN ('Asia', 'Europe')
SELECT SUM(Population) AS total_population FROM city WHERE District = 'Gelderland'
SELECT SUM(Population) AS total_population FROM city WHERE District = 'Gelderland'
SELECT AVG(GNP) AS average_gnp, SUM(Population) AS total_population FROM country WHERE GovernmentForm = 'US Territory'
SELECT AVG(GNP) AS mean_gnp, SUM(Population) AS total_population FROM country WHERE GovernmentForm = 'US Territory'
SELECT COUNT(DISTINCT Language) AS unique_languages FROM countrylanguage
SELECT COUNT(DISTINCT Language) AS distinct_languages FROM countrylanguage
SELECT COUNT(DISTINCT GovernmentForm) AS government_count FROM country WHERE Continent = 'Africa'
SELECT COUNT(DISTINCT GovernmentForm) AS government_form_count FROM country WHERE Continent = 'Africa'
SELECT COUNT(*) AS language_count FROM countrylanguage WHERE CountryCode = 'ABW'
SELECT COUNT(*) AS language_count FROM countrylanguage WHERE CountryCode = (SELECT Code FROM country WHERE Name = 'Aruba')
SELECT COUNT(*) AS official_language_count FROM countrylanguage WHERE CountryCode = 'AFG' AND IsOfficial = 'T'
SELECT COUNT(*) AS official_language_count FROM countrylanguage WHERE CountryCode = 'AFG' AND IsOfficial = 'T'
SELECT c.Name AS country_name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Name ORDER BY COUNT(cl.Language) DESC LIMIT 1
SELECT c.Name AS nation_name FROM country c JOIN countrylanguage cl ON cl.CountryCode = c.Code GROUP BY c.Name ORDER BY COUNT(cl.Language) DESC LIMIT 1
SELECT c.Continent, COUNT(DISTINCT cl.Language) AS language_count FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Continent ORDER BY language_count DESC LIMIT 1
SELECT c.Continent, COUNT(DISTINCT cl.Language) AS language_count FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Continent ORDER BY language_count DESC LIMIT 1
SELECT COUNT(*) AS country_count FROM countrylanguage WHERE Language = 'English' AND CountryCode IN ( SELECT CountryCode FROM countrylanguage WHERE Language = 'Dutch' )
SELECT COUNT(*) AS nation_count FROM (SELECT CountryCode FROM countrylanguage WHERE Language IN ('English', 'Dutch') GROUP BY CountryCode HAVING COUNT(*) = 2)
SELECT c.Name FROM country c JOIN countrylanguage cl1 ON cl1.CountryCode = c.Code AND cl1.Language = 'English' JOIN countrylanguage cl2 ON cl2.CountryCode = c.Code AND cl2.Language = 'French' WHERE cl1.IsOfficial = 'T' AND cl2.IsOfficial = 'T'
SELECT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language = 'English' INTERSECT SELECT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language = 'French'
SELECT c.Name FROM country c JOIN countrylanguage cl1 ON c.Code = cl1.CountryCode AND cl1.Language = 'English' AND cl1.IsOfficial = 'T' JOIN countrylanguage cl2 ON c.Code = cl2.CountryCode AND cl2.Language = 'French' AND cl2.IsOfficial = 'T'
SELECT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language = 'English' AND cl.IsOfficial = 'T' INTERSECT SELECT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language = 'French' AND cl.IsOfficial = 'T'
SELECT COUNT(DISTINCT T1.Continent) AS distinct_continents FROM country AS T1 JOIN countrylanguage AS T2 ON T1.Code = T2.CountryCode WHERE T2.Language = 'Chinese'
SELECT COUNT(DISTINCT c.Continent) AS continent_count FROM country c JOIN countrylanguage cl ON cl.CountryCode = c.Code WHERE cl.Language = 'Chinese' AND cl.IsOfficial = 'T'
SELECT DISTINCT T2.Region FROM countrylanguage AS T1 JOIN country AS T2 ON T1.CountryCode = T2.Code WHERE T1.Language IN ('English', 'Dutch')
SELECT DISTINCT T1.Region FROM country AS T1 JOIN countrylanguage AS T2 ON T1.Code = T2.CountryCode WHERE T2.Language IN ('Dutch', 'English') AND T2.IsOfficial = 'T'
SELECT DISTINCT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language IN ('English', 'Dutch') AND cl.IsOfficial = 'T'
SELECT DISTINCT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.Language IN ('English', 'Dutch') AND cl.IsOfficial = 'T'
SELECT cl.Language, SUM(cl.Percentage) AS TotalPercentage FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE c.Continent = 'Asia' GROUP BY cl.Language ORDER BY TotalPercentage DESC LIMIT 1
SELECT c.Language, COUNT(*) AS nation_count FROM countrylanguage c JOIN country co ON co.Code = c.CountryCode WHERE co.Continent = 'Asia' GROUP BY c.Language ORDER BY nation_count DESC LIMIT 1
SELECT cl.Language FROM countrylanguage cl JOIN country c ON c.Code = cl.CountryCode WHERE c.GovernmentForm = 'Republic' GROUP BY cl.Language HAVING COUNT(*) = 1
SELECT cl.Language FROM countrylanguage cl JOIN country c ON c.Code = cl.CountryCode WHERE c.GovernmentForm = 'Republic' GROUP BY cl.Language HAVING COUNT(cl.CountryCode) = 1
SELECT c.Name AS city_name, c.Population FROM city c JOIN countrylanguage cl ON cl.CountryCode = c.CountryCode WHERE cl.Language = 'English' ORDER BY c.Population DESC LIMIT 1
SELECT c.Name, c.Population FROM city c JOIN countrylanguage cl ON cl.CountryCode = c.CountryCode WHERE cl.Language = 'English' ORDER BY c.Population DESC LIMIT 1
SELECT name, population, lifeexpectancy FROM country WHERE continent = 'Asia' ORDER BY surfacearea DESC LIMIT 1
SELECT name, population, lifeexpectancy FROM country WHERE continent = 'Asia' ORDER BY surfacearea DESC LIMIT 1
SELECT AVG(T1.LifeExpectancy) AS avg_life_expectancy FROM country AS T1 JOIN countrylanguage AS T2 ON T1.Code = T2.CountryCode WHERE T2.Language = 'English' AND T2.IsOfficial = 'F'
SELECT AVG(T1.LifeExpectancy) AS mean_life_expectancy FROM country AS T1 JOIN countrylanguage AS T2 ON T1.Code = T2.CountryCode WHERE T2.Language = 'English' AND T2.IsOfficial = 'F'
SELECT SUM(T1.Population) AS total_population FROM city AS T1 JOIN country AS T2 ON T1.CountryCode = T2.Code WHERE T2.Code NOT IN (SELECT CountryCode FROM countrylanguage WHERE Language = 'English')
SELECT SUM(Population) AS total_population FROM country WHERE Code NOT IN ( SELECT CountryCode FROM countrylanguage WHERE Language = 'English' )
SELECT cl.Language FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE c.HeadOfState = 'Beatrix' AND cl.IsOfficial = 'T'
SELECT cl.Language FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE c.HeadOfState = 'Beatrix' AND cl.IsOfficial = 'T'
SELECT COUNT(DISTINCT Language) AS total_official_languages FROM countrylanguage JOIN country ON country.Code = countrylanguage.CountryCode WHERE IndepYear < 1930 AND IsOfficial = 'T'
SELECT COUNT(DISTINCT Language) AS total_official_languages FROM countrylanguage JOIN country ON country.Code = countrylanguage.CountryCode WHERE IndepYear < 1930 AND IsOfficial = 'T'
SELECT name FROM country WHERE surfacearea > (SELECT MAX(surfacearea) FROM country WHERE continent = 'Europe')
SELECT name FROM country WHERE surfacearea > (SELECT MAX(surfacearea) FROM country WHERE continent = 'Europe')
SELECT name FROM country WHERE continent = 'Africa' AND population < (SELECT MIN(population) FROM country WHERE continent = 'Asia')
SELECT name FROM country WHERE continent = 'Africa' AND population < (SELECT MIN(population) FROM country WHERE continent = 'Asia')
SELECT name FROM country WHERE continent = 'Asia' AND population > (SELECT MAX(population) FROM country WHERE continent = 'Africa')
SELECT c.Name FROM country c WHERE c.Continent = 'Asia' AND c.Population > (SELECT MAX(Population) FROM country WHERE Continent = 'Africa')
SELECT CountryCode FROM countrylanguage WHERE Language != 'English'
SELECT CountryCode FROM countrylanguage WHERE Language != 'English'
SELECT CountryCode FROM countrylanguage WHERE Language != 'English'
SELECT CountryCode FROM countrylanguage WHERE Language != 'English'
SELECT Code FROM country WHERE Code NOT IN (SELECT CountryCode FROM countrylanguage WHERE Language = 'English') AND GovernmentForm != 'Republic'
SELECT Code FROM country WHERE Code NOT IN (SELECT CountryCode FROM countrylanguage WHERE Language = 'English') AND GovernmentForm != 'Republic'
SELECT c.Name FROM city c JOIN country co ON co.Code = c.CountryCode JOIN countrylanguage cl ON cl.CountryCode = co.Code WHERE co.Continent = 'Europe' AND cl.Language = 'English' AND cl.IsOfficial = 'F'
SELECT c.Name FROM city c JOIN country co ON co.Code = c.CountryCode JOIN countrylanguage cl ON cl.CountryCode = co.Code WHERE co.Continent = 'Europe' AND cl.Language = 'English' AND cl.IsOfficial = 'F'
SELECT DISTINCT c.Name FROM city c JOIN country co ON co.Code = c.CountryCode JOIN countrylanguage cl ON cl.CountryCode = co.Code WHERE co.Continent = 'Asia' AND cl.Language = 'Chinese' AND cl.IsOfficial = 'T'
SELECT DISTINCT c.Name FROM city c JOIN country co ON co.Code = c.CountryCode JOIN countrylanguage cl ON cl.CountryCode = co.Code WHERE co.Continent = 'Asia' AND cl.Language = 'Chinese' AND cl.IsOfficial = 'T'
SELECT name, indepyear, surfacearea FROM country ORDER BY population ASC LIMIT 1
SELECT name, indepyear, surfacearea FROM country ORDER BY population ASC LIMIT 1
SELECT population, name, headofstate FROM country ORDER BY surfacearea DESC LIMIT 1
SELECT name, population, headofstate FROM country ORDER BY surfacearea DESC LIMIT 1
SELECT c.Name, COUNT(cl.Language) AS language_count FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Name HAVING COUNT(cl.Language) >= 3
SELECT COUNT(*) AS country_count FROM ( SELECT c.Name FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode GROUP BY c.Name HAVING COUNT(cl.Language) > 2 )
SELECT District, COUNT(*) AS city_count FROM city WHERE Population > (SELECT AVG(Population) FROM city) GROUP BY District
SELECT District, COUNT(*) AS city_count FROM city WHERE Population > (SELECT AVG(Population) FROM city) GROUP BY District
SELECT c.GovernmentForm, SUM(c.Population) AS total_population FROM country c GROUP BY c.GovernmentForm HAVING AVG(c.LifeExpectancy) > 72
SELECT c.GovernmentForm, SUM(c.Population) AS total_population FROM country c GROUP BY c.GovernmentForm HAVING AVG(c.LifeExpectancy) > 72
SELECT continent, AVG(lifeexpectancy) AS avg_life_expectancy, SUM(population) AS total_population FROM country GROUP BY continent HAVING AVG(lifeexpectancy) < 72
SELECT continent, SUM(population) AS total_population, AVG(lifeexpectancy) AS avg_life_expectancy FROM country GROUP BY continent HAVING AVG(lifeexpectancy) < 72
SELECT name, surfacearea FROM country ORDER BY surfacearea DESC LIMIT 5
SELECT name, surfacearea FROM country ORDER BY surfacearea DESC LIMIT 5
SELECT name FROM country ORDER BY population DESC LIMIT 3
SELECT name FROM country ORDER BY population DESC LIMIT 3
SELECT name FROM country ORDER BY population ASC LIMIT 3
SELECT name FROM country ORDER BY population ASC LIMIT 3
SELECT COUNT(*) AS country_count FROM country WHERE Continent = 'Asia'
SELECT COUNT(*) AS country_count FROM country WHERE Continent = 'Asia'
SELECT Name FROM country WHERE Continent = 'Europe' AND Population = 80000
SELECT name FROM country WHERE continent = 'Europe' AND population = 80000
SELECT SUM(Population) AS total_population, AVG(SurfaceArea) AS average_area FROM country WHERE Continent = 'North America' AND SurfaceArea > 3000
SELECT SUM(Population) AS total_population, AVG(SurfaceArea) AS average_surface_area FROM country WHERE Continent = 'North America' AND SurfaceArea > 3000
SELECT name FROM city WHERE population BETWEEN 160000 AND 900000
SELECT Name FROM city WHERE Population BETWEEN 160000 AND 900000
SELECT Language, COUNT(CountryCode) AS country_count FROM countrylanguage GROUP BY Language ORDER BY country_count DESC LIMIT 1
SELECT Language AS most_spoken_language FROM countrylanguage GROUP BY Language ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.Name AS country, cl.Language AS language, cl.Percentage AS percentage FROM country c JOIN countrylanguage cl ON c.Code = cl.CountryCode WHERE cl.IsOfficial = 'T' ORDER BY c.Name, cl.Percentage DESC
SELECT cl.CountryCode, cl.Language, cl.Percentage FROM countrylanguage cl JOIN ( SELECT CountryCode, MAX(Percentage) AS MaxPercentage FROM countrylanguage GROUP BY CountryCode ) m ON cl.CountryCode = m.CountryCode AND cl.Percentage = m.MaxPercentage
SELECT COUNT(*) AS country_count FROM countrylanguage WHERE Language = 'Spanish' AND Percentage = (SELECT MAX(Percentage) FROM countrylanguage WHERE Language = 'Spanish')
SELECT COUNT(*) AS country_count FROM countrylanguage WHERE Language = 'Spanish' AND Percentage = (SELECT MAX(Percentage) FROM countrylanguage WHERE CountryCode = countrylanguage.CountryCode)
SELECT CountryCode FROM countrylanguage WHERE Language = 'Spanish' ORDER BY Percentage DESC LIMIT 1
SELECT CountryCode FROM countrylanguage WHERE Language = 'Spanish' AND Percentage = (SELECT MAX(Percentage) FROM countrylanguage WHERE Language = 'Spanish')
SELECT COUNT(*) AS conductor_count FROM conductor
SELECT COUNT(*) AS conductor_count FROM conductor
SELECT Name FROM conductor ORDER BY Age ASC
SELECT Name FROM conductor ORDER BY Age
SELECT Name FROM conductor WHERE Nationality != 'USA'
SELECT Name FROM conductor WHERE Nationality != 'USA'
SELECT Record_Company FROM orchestra ORDER BY Year_of_Founded DESC
SELECT Record_Company FROM orchestra ORDER BY Year_of_Founded DESC
SELECT AVG(Attendance) AS average_attendance FROM show
SELECT AVG(Attendance) AS average_attendance FROM show
SELECT MAX(Share) AS max_share, MIN(Share) AS min_share FROM performance WHERE Type != 'Live final'
SELECT MAX(Share) AS max_share, MIN(Share) AS min_share FROM performance WHERE Type != 'Live final'
SELECT COUNT(DISTINCT Nationality) AS nationality_count FROM conductor
SELECT COUNT(DISTINCT Nationality) AS nationality_count FROM conductor
SELECT Name FROM conductor ORDER BY Year_of_Work DESC
SELECT Name, Year_of_Work - (julianday('now') - julianday('1900-01-01')) / 365.25 AS years_worked FROM conductor ORDER BY years_worked DESC
SELECT Name FROM conductor ORDER BY Year_of_Work DESC LIMIT 1
SELECT Name FROM conductor ORDER BY Year_of_Work DESC LIMIT 1
SELECT c.Name AS Conductor, o.Orchestra AS Orchestra FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID
SELECT c.Name AS Conductor, o.Orchestra AS Orchestra FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID
SELECT c.Name AS conductor_name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name HAVING COUNT(o.Orchestra_ID) > 1
SELECT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name HAVING COUNT(o.Orchestra_ID) > 1
SELECT c.Name AS conductor_name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name ORDER BY COUNT(o.Orchestra_ID) DESC LIMIT 1
SELECT c.Name AS conductor_name, COUNT(o.Orchestra_ID) AS orchestra_count FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID GROUP BY c.Conductor_ID, c.Name ORDER BY orchestra_count DESC LIMIT 1
SELECT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID WHERE o.Year_of_Founded > 2008
SELECT c.Name FROM conductor c JOIN orchestra o ON c.Conductor_ID = o.Conductor_ID WHERE o.Year_of_Founded > 2008
SELECT Record_Company, COUNT(*) AS orchestra_count FROM orchestra GROUP BY Record_Company
SELECT Record_Company, COUNT(*) AS orchestra_count FROM orchestra GROUP BY Record_Company
SELECT Major_Record_Format, COUNT(*) AS count FROM orchestra GROUP BY Major_Record_Format ORDER BY count ASC
SELECT Major_Record_Format, COUNT(*) AS frequency FROM orchestra GROUP BY Major_Record_Format ORDER BY frequency DESC
SELECT Record_Company AS shared_company, COUNT(*) AS orchestra_count FROM orchestra GROUP BY Record_Company ORDER BY orchestra_count DESC LIMIT 1
SELECT Record_Company AS company, COUNT(*) AS orchestra_count FROM orchestra GROUP BY Record_Company ORDER BY orchestra_count DESC LIMIT 1
SELECT Orchestra FROM orchestra WHERE Orchestra_ID NOT IN (SELECT Orchestra_ID FROM performance)
SELECT orchestra FROM orchestra WHERE orchestra_id NOT IN (SELECT orchestra_id FROM performance)
SELECT Record_Company FROM orchestra WHERE Year_of_Founded < 2003 INTERSECT SELECT Record_Company FROM orchestra WHERE Year_of_Founded > 2003
SELECT Record_Company FROM orchestra WHERE Year_of_Founded < 2003 INTERSECT SELECT Record_Company FROM orchestra WHERE Year_of_Founded > 2003
SELECT COUNT(*) AS orchestra_count FROM orchestra WHERE Major_Record_Format IN ('CD', 'DVD')
SELECT COUNT(*) AS orchestra_count FROM orchestra WHERE Major_Record_Format IN ('CD', 'CD / LP', 'DVD')
SELECT DISTINCT o.Year_of_Founded FROM orchestra o JOIN performance p ON o.Orchestra_ID = p.Orchestra_ID GROUP BY o.Orchestra_ID, o.Year_of_Founded HAVING COUNT(p.Performance_ID) > 1
SELECT o.Year_of_Founded FROM orchestra o JOIN performance p ON o.Orchestra_ID = p.Orchestra_ID GROUP BY o.Orchestra_ID, o.Year_of_Founded HAVING COUNT(p.Performance_ID) > 1
SELECT COUNT(*) AS highschooler_count FROM Highschooler
SELECT COUNT(*) AS highschooler_count FROM Highschooler
SELECT name, grade FROM Highschooler
SELECT name, grade FROM Highschooler
SELECT DISTINCT grade FROM Highschooler
SELECT grade FROM Highschooler
SELECT grade FROM Highschooler WHERE name = 'Kyle'
SELECT grade FROM Highschooler WHERE name = 'Kyle'
SELECT name FROM Highschooler WHERE grade = 10
SELECT name FROM Highschooler WHERE grade = 10
SELECT ID FROM Highschooler WHERE name = 'Kyle'
SELECT ID FROM Highschooler WHERE name = 'Kyle'
SELECT COUNT(*) AS highschooler_count FROM Highschooler WHERE grade IN (9, 10)
SELECT COUNT(*) AS highschooler_count FROM Highschooler WHERE grade IN (9, 10)
SELECT grade, COUNT(*) AS student_count FROM Highschooler GROUP BY grade
SELECT grade, COUNT(*) AS student_count FROM Highschooler GROUP BY grade
SELECT grade AS most_students_grade, COUNT(*) AS student_count FROM Highschooler GROUP BY grade ORDER BY student_count DESC LIMIT 1
SELECT grade AS most_students_grade FROM Highschooler GROUP BY grade ORDER BY COUNT(*) DESC LIMIT 1
SELECT grade FROM Highschooler GROUP BY grade HAVING COUNT(*) >= 4
SELECT grade AS grade_number, COUNT(*) AS student_count FROM Highschooler GROUP BY grade HAVING COUNT(*) >= 4
SELECT student_id, COUNT(friend_id) AS friend_count FROM Friend GROUP BY student_id
SELECT student_id, COUNT(friend_id) AS friend_count FROM Friend GROUP BY student_id
SELECT h.name, COUNT(f.friend_id) AS friend_count FROM Highschooler h LEFT JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name
SELECT h.name, COUNT(f.friend_id) AS friend_count FROM Highschooler h LEFT JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name
SELECT h.name AS highschooler_name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name ORDER BY COUNT(f.friend_id) DESC LIMIT 1
SELECT h.name AS student_name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name ORDER BY COUNT(f.friend_id) DESC LIMIT 1
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 3
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 3
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id JOIN Highschooler k ON k.ID = f.friend_id WHERE k.name = 'Kyle'
SELECT h.name AS friend_name FROM Highschooler h JOIN Friend f ON f.student_id = h.ID JOIN Highschooler h2 ON h2.ID = f.friend_id WHERE h.name = 'Kyle'
SELECT COUNT(*) AS friend_count FROM Friend f JOIN Highschooler h ON h.ID = f.student_id WHERE h.name = 'Kyle'
SELECT COUNT(*) AS friend_count FROM Friend WHERE student_id = (SELECT ID FROM Highschooler WHERE name = 'Kyle')
SELECT ID FROM Highschooler WHERE ID NOT IN (SELECT student_id FROM Friend)
SELECT ID FROM Highschooler WHERE ID NOT IN (SELECT student_id FROM Friend)
SELECT name FROM Highschooler WHERE ID NOT IN (SELECT student_id FROM Friend)
SELECT name FROM Highschooler WHERE ID NOT IN (SELECT student_id FROM Friend)
SELECT ID FROM Highschooler WHERE ID IN (SELECT student_id FROM Friend) AND ID IN (SELECT liked_id FROM Likes)
SELECT student_id FROM Friend INTERSECT SELECT student_id FROM Likes
SELECT name FROM Highschooler WHERE ID IN (SELECT student_id FROM Friend) AND ID IN (SELECT liked_id FROM Likes)
SELECT name FROM Highschooler WHERE ID IN (SELECT student_id FROM Friend) AND ID IN (SELECT student_id FROM Likes)
SELECT student_id, COUNT(*) AS like_count FROM Likes GROUP BY student_id
SELECT student_id, COUNT(*) AS like_count FROM Likes GROUP BY student_id
SELECT h.name, COUNT(l.liked_id) AS like_count FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name
SELECT h.name, COUNT(l.liked_id) AS like_count FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name
SELECT h.name AS highschooler_name FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name ORDER BY COUNT(l.liked_id) DESC LIMIT 1
SELECT h.name AS student_name FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name ORDER BY COUNT(l.liked_id) DESC LIMIT 1
SELECT h.name FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name HAVING COUNT(l.liked_id) >= 2
SELECT h.name FROM Highschooler h JOIN Likes l ON h.ID = l.student_id GROUP BY h.ID, h.name HAVING COUNT(l.liked_id) >= 2
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id WHERE h.grade > 5 GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 2
SELECT h.name FROM Highschooler h JOIN Friend f ON h.ID = f.student_id WHERE h.grade > 5 GROUP BY h.ID, h.name HAVING COUNT(f.friend_id) >= 2
SELECT COUNT(*) AS like_count FROM Likes WHERE liked_id = (SELECT ID FROM Highschooler WHERE name = 'Kyle')
SELECT COUNT(*) AS like_count FROM Likes l JOIN Highschooler h ON h.ID = l.student_id WHERE h.name = 'Kyle'
SELECT AVG(h.grade) AS average_grade FROM Highschooler h JOIN Friend f ON h.ID = f.student_id
SELECT AVG(h.grade) AS average_grade FROM Highschooler h JOIN Friend f ON h.ID = f.student_id
SELECT MIN(grade) AS min_grade FROM Highschooler WHERE ID NOT IN (SELECT student_id FROM Friend)
SELECT MIN(grade) AS lowest_grade FROM Highschooler WHERE ID NOT IN (SELECT student_id FROM Friend)
SELECT state FROM Owners INTERSECT SELECT state FROM Professionals
SELECT state FROM Owners INTERSECT SELECT state FROM Professionals
SELECT AVG(age) AS average_age FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id
SELECT AVG(age) AS average_age FROM Dogs WHERE dog_id IN (SELECT dog_id FROM Treatments)
SELECT DISTINCT p.professional_id, p.last_name, p.cell_number FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id WHERE p.state = 'Indiana' OR (p.professional_id IN (SELECT professional_id FROM Treatments GROUP BY professional_id HAVING COUNT(*) > 2))
SELECT DISTINCT p.professional_id, p.last_name, p.cell_number FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id WHERE p.state = 'Indiana' OR (p.professional_id IN (SELECT professional_id FROM Treatments GROUP BY professional_id HAVING COUNT(*) > 2))
SELECT d.name FROM Dogs d WHERE d.dog_id NOT IN ( SELECT t.dog_id FROM Treatments t GROUP BY t.dog_id HAVING SUM(t.cost_of_treatment) > 1000 )
SELECT d.name FROM Dogs d JOIN Owners o ON o.owner_id = d.owner_id WHERE d.dog_id NOT IN ( SELECT t.dog_id FROM Treatments t JOIN Dogs d2 ON d2.dog_id = t.dog_id GROUP BY t.dog_id HAVING SUM(t.cost_of_treatment) > 1000 )
SELECT DISTINCT first_name FROM (SELECT first_name FROM Owners UNION SELECT first_name FROM Professionals) EXCEPT SELECT DISTINCT name FROM Dogs
SELECT DISTINCT first_name FROM (SELECT first_name FROM professionals UNION SELECT first_name FROM owners) WHERE first_name NOT IN (SELECT name FROM dogs)
SELECT professional_id, role_code, email_address FROM Professionals WHERE professional_id NOT IN (SELECT professional_id FROM Treatments)
SELECT professional_id, role_code, email_address FROM Professionals WHERE professional_id NOT IN (SELECT professional_id FROM Treatments)
SELECT o.owner_id, o.first_name, o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id GROUP BY o.owner_id, o.first_name, o.last_name ORDER BY COUNT(d.dog_id) DESC LIMIT 1
SELECT owner_id, first_name, last_name FROM Owners WHERE owner_id = ( SELECT owner_id FROM Dogs GROUP BY owner_id ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT p.professional_id, p.role_code, p.first_name FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.role_code, p.first_name HAVING COUNT(t.treatment_id) >= 2
SELECT p.professional_id, p.role_code, p.first_name, COUNT(t.treatment_id) AS treatment_count FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.role_code, p.first_name HAVING treatment_count >= 2
SELECT breed_name AS breed, COUNT(*) AS dog_count FROM Dogs d JOIN Breeds b ON b.breed_code = d.breed_code GROUP BY breed_name ORDER BY dog_count DESC LIMIT 1
SELECT breed_name AS most_common_breed FROM Breeds b JOIN Dogs d ON b.breed_code = d.breed_code GROUP BY breed_name ORDER BY COUNT(*) DESC LIMIT 1
SELECT o.owner_id, o.last_name, COUNT(t.treatment_id) AS treatment_count FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY o.owner_id, o.last_name ORDER BY treatment_count DESC LIMIT 1
SELECT o.owner_id, o.last_name, SUM(t.cost_of_treatment) AS total_spent FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Treatments t ON d.dog_id = t.dog_id GROUP BY o.owner_id, o.last_name ORDER BY total_spent DESC LIMIT 1
SELECT t.treatment_type_description FROM Treatment_Types t JOIN Treatments tr ON t.treatment_type_code = tr.treatment_type_code GROUP BY t.treatment_type_code ORDER BY SUM(tr.cost_of_treatment) ASC LIMIT 1
SELECT treatment_type_description FROM Treatment_Types WHERE treatment_type_code = (SELECT treatment_type_code FROM Treatments GROUP BY treatment_type_code ORDER BY SUM(cost_of_treatment) ASC LIMIT 1)
SELECT 'no query'
SELECT 'no query'
SELECT p.professional_id, p.cell_number FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.cell_number HAVING COUNT(DISTINCT t.treatment_type_code) >= 2
SELECT p.professional_id, p.cell_number FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id GROUP BY p.professional_id, p.cell_number HAVING COUNT(DISTINCT t.treatment_type_code) >= 2
SELECT p.first_name, p.last_name FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id WHERE t.cost_of_treatment < (SELECT AVG(cost_of_treatment) FROM Treatments)
SELECT p.first_name, p.last_name FROM Professionals p JOIN Treatments t ON t.professional_id = p.professional_id WHERE t.cost_of_treatment < (SELECT AVG(cost_of_treatment) FROM Treatments)
SELECT T1.date_of_treatment, T2.first_name FROM Treatments AS T1 JOIN Professionals AS T2 ON T2.professional_id = T1.professional_id
SELECT t.date_of_treatment, p.first_name FROM Treatments t JOIN Professionals p ON p.professional_id = t.professional_id
SELECT t.cost_of_treatment, tt.treatment_type_description FROM Treatments t JOIN Treatment_Types tt ON tt.treatment_type_code = t.treatment_type_code
SELECT t.cost_of_treatment, tt.treatment_type_description FROM Treatments t JOIN Treatment_Types tt ON tt.treatment_type_code = t.treatment_type_code
SELECT o.first_name, o.last_name, s.size_description FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Sizes s ON d.size_code = s.size_code
SELECT o.first_name, o.last_name, s.size_description FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id JOIN Sizes s ON d.size_code = s.size_code
SELECT o.first_name, d.name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id
SELECT o.first_name, d.name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id
SELECT d.name, t.date_of_treatment FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id WHERE d.breed_code = ( SELECT breed_code FROM Dogs GROUP BY breed_code ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT d.name, t.date_of_treatment FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id WHERE d.breed_code = (SELECT breed_code FROM Dogs GROUP BY breed_code ORDER BY COUNT(*) ASC LIMIT 1)
SELECT o.first_name, d.name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id WHERE o.state = 'Virginia'
SELECT o.first_name, d.name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id WHERE o.state = 'Virginia'
SELECT d.date_arrived, d.date_departed FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id
SELECT d.date_arrived, d.date_departed FROM Dogs d JOIN Treatments t ON d.dog_id = t.dog_id
SELECT o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id ORDER BY d.age ASC LIMIT 1
SELECT o.last_name FROM Owners o JOIN Dogs d ON o.owner_id = d.owner_id ORDER BY d.date_of_birth DESC LIMIT 1
SELECT email_address FROM professionals WHERE state IN ('Hawaii', 'Wisconsin')
SELECT email_address FROM professionals WHERE state IN ('Hawaii', 'Wisconsin')
SELECT date_arrived, date_departed FROM Dogs
SELECT date_arrived, date_departed FROM Dogs
SELECT COUNT(DISTINCT dog_id) AS dog_count FROM Treatments
SELECT COUNT(DISTINCT dog_id) AS treatment_dog_count FROM Treatments
SELECT COUNT(DISTINCT professional_id) AS professional_count FROM Treatments
SELECT COUNT(DISTINCT professional_id) AS professional_count FROM Treatments
SELECT role_code, street, city, state FROM Professionals WHERE city LIKE '%West%'
SELECT role_code, street, city, state FROM Professionals WHERE city LIKE '%West%'
SELECT first_name, last_name, email_address FROM Owners WHERE state LIKE '%North%'
SELECT first_name, last_name, email_address FROM Owners WHERE state LIKE '%North%'
SELECT COUNT(*) AS dog_count FROM Dogs WHERE age < (SELECT AVG(age) FROM Dogs)
SELECT COUNT(*) AS dog_count FROM Dogs WHERE age < (SELECT AVG(age) FROM Dogs)
SELECT MAX(cost_of_treatment) AS most_recent_treatment_cost FROM Treatments
SELECT cost_of_treatment AS most_recent_treatment_cost FROM Treatments ORDER BY date_of_treatment DESC LIMIT 1
SELECT COUNT(*) AS dog_count FROM Dogs WHERE dog_id NOT IN (SELECT dog_id FROM Treatments)
SELECT COUNT(*) AS dog_count FROM Dogs WHERE dog_id NOT IN (SELECT dog_id FROM Treatments)
SELECT COUNT(*) AS owner_count FROM Owners WHERE owner_id NOT IN (SELECT owner_id FROM Dogs WHERE abandoned_yn = '0')
SELECT COUNT(*) AS owner_count FROM Owners WHERE owner_id NOT IN (SELECT owner_id FROM Dogs WHERE abandoned_yn = '0')
SELECT COUNT(*) AS professional_count FROM Professionals WHERE professional_id NOT IN (SELECT professional_id FROM Treatments)
SELECT COUNT(*) AS professional_count FROM Professionals WHERE professional_id NOT IN (SELECT professional_id FROM Treatments)
SELECT name, age, weight FROM Dogs WHERE abandoned_yn = '1'
SELECT name, age, weight FROM Dogs WHERE abandoned_yn = '1'
SELECT AVG(age) AS average_age FROM Dogs
SELECT AVG(age) AS average_age FROM Dogs
SELECT MAX(age) AS oldest_age FROM Dogs
SELECT MAX(age) AS oldest_age FROM Dogs
SELECT charge_type, charge_amount FROM Charges
SELECT charge_type, charge_amount FROM Charges
SELECT MAX(charge_amount) AS max_charge_amount FROM Charges
SELECT charge_amount AS max_charge_amount FROM Charges ORDER BY charge_amount DESC LIMIT 1
SELECT email_address, cell_number, home_phone FROM Professionals
SELECT email_address, cell_number, home_phone FROM Professionals
SELECT 'no query'
SELECT DISTINCT breed_code, size_code FROM Dogs
SELECT p.first_name, tt.treatment_type_description FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id JOIN Treatment_Types tt ON t.treatment_type_code = tt.treatment_type_code
SELECT p.first_name, tt.treatment_type_description FROM Professionals p JOIN Treatments t ON p.professional_id = t.professional_id JOIN Treatment_Types tt ON t.treatment_type_code = tt.treatment_type_code
SELECT COUNT(*) AS singer_count FROM singer
SELECT COUNT(*) AS singer_count FROM singer
SELECT Name FROM singer ORDER BY Net_Worth_Millions ASC
SELECT Name FROM singer ORDER BY Net_Worth_Millions ASC
SELECT Birth_Year, Citizenship FROM singer
SELECT Birth_Year, Citizenship FROM singer
SELECT Name FROM singer WHERE Citizenship != 'France'
SELECT Name FROM singer WHERE Citizenship != 'France'
SELECT Name FROM singer WHERE Birth_Year IN (1948, 1949)
SELECT Name FROM singer WHERE Birth_Year IN (1948, 1949)
SELECT Name FROM singer ORDER BY Net_Worth_Millions DESC LIMIT 1
SELECT Name FROM singer ORDER BY Net_Worth_Millions DESC LIMIT 1
SELECT Citizenship, COUNT(*) AS singer_count FROM singer GROUP BY Citizenship
SELECT Citizenship, COUNT(*) AS Singer_Count FROM singer GROUP BY Citizenship
SELECT Citizenship AS most_common_citizenship, COUNT(*) AS count FROM singer GROUP BY Citizenship ORDER BY count DESC LIMIT 1
SELECT Citizenship AS most_common_citizenship FROM singer GROUP BY Citizenship ORDER BY COUNT(*) DESC LIMIT 1
SELECT Citizenship, MAX(Net_Worth_Millions) AS Max_Net_Worth FROM singer GROUP BY Citizenship
SELECT Citizenship, MAX(Net_Worth_Millions) AS Max_Net_Worth FROM singer GROUP BY Citizenship
SELECT s.Title, si.Name FROM song s JOIN singer si ON si.Singer_ID = s.Singer_ID
SELECT s.Title, si.Name FROM song s JOIN singer si ON si.Singer_ID = s.Singer_ID
SELECT DISTINCT s.Name FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID WHERE so.Sales > 300000
SELECT DISTINCT s.Name FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID WHERE so.Sales > 300000
SELECT s.Name FROM singer s JOIN song sg ON s.Singer_ID = sg.Singer_ID GROUP BY s.Singer_ID HAVING COUNT(sg.Song_ID) > 1
SELECT s.Name FROM singer s JOIN song sg ON s.Singer_ID = sg.Singer_ID GROUP BY s.Singer_ID HAVING COUNT(sg.Song_ID) > 1
SELECT s.Name, SUM(so.Sales) AS total_sales FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID GROUP BY s.Name
SELECT s.Name, SUM(so.Sales) AS total_sales FROM singer s JOIN song so ON s.Singer_ID = so.Singer_ID GROUP BY s.Name
SELECT Name FROM singer WHERE Singer_ID NOT IN (SELECT Singer_ID FROM song)
SELECT Name AS sname FROM singer WHERE Singer_ID NOT IN (SELECT Singer_ID FROM song)
SELECT Citizenship FROM singer WHERE Birth_Year < 1945 INTERSECT SELECT Citizenship FROM singer WHERE Birth_Year > 1955
SELECT Citizenship FROM singer WHERE Birth_Year < 1945 INTERSECT SELECT Citizenship FROM singer WHERE Birth_Year > 1955
SELECT COUNT(*) AS total_features FROM Other_Available_Features
SELECT feature_type_name FROM Ref_Feature_Types WHERE feature_type_code = (SELECT feature_type_code FROM Other_Available_Features WHERE feature_name = 'AirCon')
SELECT property_type_description FROM Ref_Property_Types WHERE property_type_code IN (SELECT property_type_code FROM Properties)
SELECT property_name FROM Properties WHERE (property_type_code = 'House' OR property_type_code = 'Apartment') AND room_count > 1
