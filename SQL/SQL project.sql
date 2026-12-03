USE sales_db;
SELECT * FROM `project update` ;
USE sales_db;
-- 1) Num
select Num , count(*) AS cnt
From `project update`
WHERE Num IS NOT NULL
GROUP BY Num 
Having COUNT(*)>1;

-- 2) Time
SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Time` IS NULL OR TRIM(`Time`) = '' THEN 1 ELSE 0 END) AS null_time_count
FROM `project update`;

-- Add column 'Day Type'
ALTER TABLE `project update` ADD COLUMN `Day_Type` VARCHAR(20);

UPDATE `project update`
SET `Day_Type` = CASE 
    WHEN `Day_of_week` IN ('Friday', 'Saturday') THEN 'Weekend'
    ELSE 'Weekday'
END;

SET SQL_SAFE_UPDATES=0;
SELECT * FROM `project update` ;

-- Add column 'Time period'
ALTER TABLE `project update`
ADD COLUMN `Time_Period` VARCHAR(20);

UPDATE `project update`
SET `Time_Period` = 'Morning'
WHERE HOUR(`Time`) >= 6 AND HOUR(`Time`) < 12;

UPDATE `project update`
SET `Time_Period` = 'Midday'
WHERE HOUR(`Time`) >= 12 AND HOUR(`Time`) < 18;

UPDATE `project update`
SET `Time_Period` = 'Evening'
WHERE HOUR(`Time`) >= 18 AND HOUR(`Time`) < 24;

UPDATE `project update`
SET `Time_Period` = 'Midnight'
WHERE HOUR(`Time`) >= 0 AND HOUR(`Time`) < 6;


-- 3) 'Day_of_week'
SELECT 
    'Day_of_week' AS column_name,
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Day_of_week` IS NULL OR TRIM(`Day_of_week`) = '' THEN 1 ELSE 0 END) AS null_count
FROM `project update`;

SELECT `Day_of_week` , 
    COUNT(*) AS cnt 
    FROM `project update` 
    GROUP BY `Day_of_week` 
    ORDER BY cnt DESC;


-- 4)'Age_band_of_driver'
SELECT 'Age_band_of_driver' AS column_name, COUNT(*) AS total_rows,
       SUM(CASE WHEN `Age_band_of_driver` IS NULL OR TRIM(`Age_band_of_driver`) = '' THEN 1 ELSE 0 END) AS null_count
FROM `project update`;

SELECT `Age_band_of_driver` , 
    COUNT(*) AS cnt 
    FROM `project update` 
    GROUP BY `Age_band_of_driver`
    ORDER BY cnt DESC;


-- 5)'Sex_of_driver'
SELECT 'Sex_of_driver' AS column_name, COUNT(*) AS total_rows,
       SUM(CASE WHEN `Sex_of_driver` IS NULL OR TRIM(`Sex_of_driver`) = '' THEN 1 ELSE 0 END) AS null_count
FROM `project update`;

SELECT `Sex_of_driver`, 
    COUNT(*) AS cnt 
    FROM `project update` 
    GROUP BY  `Sex_of_driver`
    ORDER BY cnt DESC;
    
SELECT * FROM `project update` ;


-- 6)'Educational_level'
SELECT 'Educational_level' AS column_name, COUNT(*) AS total_rows,
       SUM(CASE WHEN `Educational_level` IS NULL OR TRIM(`Educational_level`) = '' THEN 1 ELSE 0 END) AS null_count
FROM `project update`;


SELECT 
    `Educational_level`, 
    COUNT(*) AS frequency_count
FROM `project update`
GROUP BY `Educational_level`
ORDER BY frequency_count DESC;

SET SQL_SAFE_UPDATES = 0;

UPDATE `project update`
SET `Educational_level` = 'unknown'
WHERE `Educational_level` IS NULL 
   OR TRIM(`Educational_level`) = '' 
   OR LOWER(TRIM(`Educational_level`)) IN ('null', 'other');

-- 7)'Vehicle_driver_relation'
SELECT 'Vehicle_driver_relation' AS column_name, COUNT(*) AS total_rows,
       SUM(CASE WHEN `Vehicle_driver_relation` IS NULL OR TRIM(`Vehicle_driver_relation`) = '' THEN 1 ELSE 0 END) AS null_count
FROM `project update`;

SELECT 
   `Vehicle_driver_relation`, 
    COUNT(*) AS frequency_count
FROM `project update`
GROUP BY `Vehicle_driver_relation`
ORDER BY frequency_count DESC;

UPDATE `project update`
SET `Vehicle_driver_relation` = 'unknown'
WHERE `Vehicle_driver_relation` IS NULL 
   OR TRIM(`Vehicle_driver_relation`) = '' 
   OR LOWER(TRIM(`Vehicle_driver_relation`)) IN ('null');
   
   SELECT * FROM `project update` ;
   
   -- 8)'Driving_experience'
   SELECT 'Driving_experience' AS column_name, COUNT(*) AS total_rows,
       SUM(CASE WHEN `Driving_experience` IS NULL OR TRIM(`Driving_experience`) = '' THEN 1 ELSE 0 END) AS null_count
FROM `project update`;

SELECT `Driving_experience`, COUNT(*) AS cnt 
FROM `project update`
 GROUP BY `Driving_experience` 
 ORDER BY cnt DESC;

UPDATE `project update` 
SET `Driving_experience` = 'unknown' 
WHERE `Driving_experience` IS NULL 
OR TRIM(`Driving_experience`) = '' 
OR LOWER(TRIM(`Driving_experience`)) IN ('null', 'other');



-- 9) Type_of_vehicle
SELECT 'Type_of_vehicle' AS column_name, COUNT(*) AS total_rows,
       SUM(CASE WHEN `Type_of_vehicle` IS NULL OR TRIM(`Type_of_vehicle`) = '' THEN 1 ELSE 0 END) AS null_count
FROM `project update`;

SELECT `Type_of_vehicle`, 
COUNT(*) AS cnt 
FROM `project update` 
GROUP BY `Type_of_vehicle` 
ORDER BY cnt DESC;

UPDATE `project update` 
SET `Type_of_vehicle` = 'unknown' 
WHERE `Type_of_vehicle` IS NULL 
OR TRIM(`Type_of_vehicle`) = '' 
OR LOWER(TRIM(`Type_of_vehicle`)) IN ('null');


-- 10)'Owner_of_vehicle'
SELECT 'Owner_of_vehicle' AS col, COUNT(*) AS total_rows,
     SUM(CASE WHEN `Owner_of_vehicle` IS NULL OR TRIM(`Owner_of_vehicle`) = '' THEN 1 ELSE 0 END) AS null_count 
     FROM `project update`;
     
SELECT `Owner_of_vehicle`,
     COUNT(*) AS cnt 
     FROM `project update` 
     GROUP BY `Owner_of_vehicle`
     ORDER BY cnt DESC;

UPDATE `project update` SET `Owner_of_vehicle` = 'unknown'
 WHERE `Owner_of_vehicle` IS NULL 
 OR TRIM(`Owner_of_vehicle`) = '' 
 OR LOWER(TRIM(`Owner_of_vehicle`)) IN ('null', 'other');

select * from `project update`;

-- 11)'Defect_of_vehicle'
SELECT 'Defect_of_vehicle' AS col, COUNT(*) AS total_rows,
         SUM(CASE WHEN `Defect_of_vehicle` IS NULL 
         OR TRIM(`Defect_of_vehicle`) = '' THEN 1 ELSE 0 END) AS null_count 
         FROM `project update`;
         
SELECT `Defect_of_vehicle`, 
         COUNT(*) AS cnt 
         FROM `project update` 
         GROUP BY `Defect_of_vehicle` 
         ORDER BY cnt DESC;

UPDATE `project update` 
   SET `Defect_of_vehicle` = 'null'
   WHERE `Defect_of_vehicle` IS NULL 
   OR TRIM(`Defect_of_vehicle`) = '' 
   OR LOWER(TRIM(`Defect_of_vehicle`)) IN ('none');
   
-- 12)'Area_accident_occured'
SELECT 'Area_accident_occured' AS col, COUNT(*) AS total_rows,
      SUM(CASE WHEN `Area_accident_occured` IS NULL 
      OR TRIM(`Area_accident_occured`) = '' THEN 1 ELSE 0 END) AS null_count 
      FROM `project update`;
      
SELECT `Area_accident_occured`,
      COUNT(*) AS cnt
      FROM `project update` 
      GROUP BY `Area_accident_occured` 
      ORDER BY cnt DESC;

UPDATE `project update` SET `Area_accident_occured` = 'unknown'
      WHERE `Area_accident_occured` IS NULL 
      OR TRIM(`Area_accident_occured`) = '' 
      OR LOWER(TRIM(`Area_accident_occured`)) IN ('null','other');
	
UPDATE `project update`
SET `Area_accident_occured` = 'Rural areas'
WHERE TRIM(`Area_accident_occured`) = 'Rural village areasOffice areas';

UPDATE `project update`
SET `Area_accident_occured` = 'Rural areas'
WHERE TRIM(`Area_accident_occured`) = 'Rural village areas';

-- 13)'Lanes_or_Medians'
SELECT 'Lanes_or_Medians' AS col, COUNT(*) AS total_rows, 
     SUM(CASE WHEN `Lanes_or_Medians` IS NULL 
     OR TRIM(`Lanes_or_Medians`) = '' THEN 1 ELSE 0 END) 
     AS null_count FROM `project update`;
     
     
SELECT `Lanes_or_Medians`,
       COUNT(*) AS cnt
       FROM `project update` 
       GROUP BY `Lanes_or_Medians`
       ORDER BY cnt DESC;

UPDATE `project update` SET `Lanes_or_Medians` = 'unknown'
      WHERE `Lanes_or_Medians` IS NULL 
      OR TRIM(`Lanes_or_Medians`) = '' 
      OR LOWER(TRIM(`Lanes_or_Medians`)) IN ('null', 'other');
      
-- 14)'Road_allignment'
SELECT 'Road_allignment' AS col, COUNT(*) AS total_rows,
        SUM(CASE WHEN `Road_allignment` IS NULL 
        OR TRIM(`Road_allignment`) = '' THEN 1 ELSE 0 END) AS null_count
        FROM `project update`;
        
SELECT `Road_allignment`, 
     COUNT(*) AS cnt 
     FROM `project update` 
     GROUP BY `Road_allignment` 
     ORDER BY cnt DESC;

UPDATE `project update` 
   SET `Road_allignment` = 'unknown' 
   WHERE `Road_allignment` IS NULL 
   OR TRIM(`Road_allignment`) = '' 
   OR LOWER(TRIM(`Road_allignment`)) IN ('null');
   
 -- 15)'Types_of_Junction'
SELECT 'Types_of_Junction' AS col, COUNT(*) AS total_rows,
      SUM(CASE WHEN `Types_of_Junction` IS NULL 
      OR TRIM(`Types_of_Junction`) = '' THEN 1 ELSE 0 END) AS null_count 
      FROM `project update`;
      
SELECT `Types_of_Junction`, 
     COUNT(*) AS cnt 
     FROM `project update` 
     GROUP BY `Types_of_Junction` 
     ORDER BY cnt DESC;

UPDATE `project update` 
   SET `Types_of_Junction` = 'unknown' 
   WHERE `Types_of_Junction` IS NULL 
   OR TRIM(`Types_of_Junction`) = '' 
   OR LOWER(TRIM(`Types_of_Junction`)) IN ('null', 'other');
   
-- 16)'Light_conditions'
SELECT 'Light_conditions' AS col, COUNT(*) AS total_rows, 
    SUM(CASE WHEN `Light_conditions` IS NULL 
    OR TRIM(`Light_conditions`) = '' THEN 1 ELSE 0 END) AS null_count 
    FROM `project update`;
    
SELECT `Light_conditions`,
   COUNT(*) AS cnt 
   FROM `project update` 
   GROUP BY `Light_conditions` 
   ORDER BY cnt DESC;

-- 17)'Weather_conditions'
SELECT 'Weather_conditions' AS col, COUNT(*) AS total_rows, 
    SUM(CASE WHEN `Weather_conditions` IS NULL 
    OR TRIM(`Weather_conditions`) = '' THEN 1 ELSE 0 END) AS null_count 
    FROM `project update`;
    
SELECT `Weather_conditions`,
     COUNT(*) AS cnt
     FROM `project update` 
     GROUP BY `Weather_conditions` 
     ORDER BY cnt DESC;


-- 18)'Type_of_collision' 
SELECT 'Type_of_collision' AS col, COUNT(*) AS total_rows, 
     SUM(CASE WHEN `Type_of_collision` IS NULL 
     OR TRIM(`Type_of_collision`) = '' THEN 1 ELSE 0 END) 
     AS null_count FROM `project update`;
     
SELECT `Type_of_collision`,
     COUNT(*) AS cnt 
     FROM `project update` 
     GROUP BY `Type_of_collision` 
     ORDER BY cnt DESC;

UPDATE `project update` 
   SET `Type_of_collision` = 'unknown' 
   WHERE `Type_of_collision` IS NULL 
   OR TRIM(`Type_of_collision`) = '' 
   OR LOWER(TRIM(`Type_of_collision`)) IN ('null', 'other');
   
   -- 19)'Number_of_casualties'
   SELECT 'Number_of_casualties' AS col, COUNT(*) AS total_rows, 
    SUM(CASE WHEN `Number_of_casualties`IS NULL 
    OR TRIM(`Number_of_casualties`) = '' THEN 1 ELSE 0 END) AS null_count 
    FROM `project update`;
    
select * from`project update`;

-- 20)'Vehicle_movement'
SELECT 'Vehicle_movement' AS col, COUNT(*) AS total_rows,
     SUM(CASE WHEN `Vehicle_movement` IS NULL 
     OR TRIM(`Vehicle_movement`) = '' THEN 1 ELSE 0 END) AS null_count 
     FROM `project update`;
     
SELECT `Vehicle_movement`, 
    COUNT(*) AS cnt 
    FROM `project update` 
    GROUP BY `Vehicle_movement` 
    ORDER BY cnt DESC;

UPDATE `project update` 
   SET `Vehicle_movement` = 'unknown'
   WHERE `Vehicle_movement` IS NULL 
   OR TRIM(`Vehicle_movement`) = '' 
   OR LOWER(TRIM(`Vehicle_movement`)) IN ('null', 'other');

-- 21)'Casualty_class'
SELECT 'Casualty_class' AS col, COUNT(*) AS total_rows,
    SUM(CASE WHEN `Casualty_class` IS NULL 
    OR TRIM(`Casualty_class`) = '' THEN 1 ELSE 0 END) AS null_count 
    FROM `project update`;
    
SELECT `Casualty_class`, 
     COUNT(*) AS cnt 
     FROM `project update` 
     GROUP BY `Casualty_class`
     ORDER BY cnt DESC;

UPDATE `project update`
    SET `Casualty_class` = 'unknown' 
    WHERE `Casualty_class` IS NULL 
    OR TRIM(`Casualty_class`) = '' 
    OR LOWER(TRIM(`Casualty_class`)) IN ('null');
    
-- 22)'Sex_of_casualty'
SELECT 'Sex_of_casualty' AS col, COUNT(*) AS total_rows, 
     SUM(CASE WHEN `Sex_of_casualty` IS NULL 
     OR TRIM(`Sex_of_casualty`) = '' THEN 1 ELSE 0 END) AS null_count 
     FROM `project update`;
     
SELECT `Sex_of_casualty`,
     COUNT(*) AS cnt 
     FROM `project update` 
     GROUP BY `Sex_of_casualty` 
     ORDER BY cnt DESC;

UPDATE `project update` 
     SET `Sex_of_casualty` = 'null'
     WHERE `Sex_of_casualty` IS NULL 
     OR TRIM(`Sex_of_casualty`) = '' 
     OR LOWER(TRIM(`Sex_of_casualty`)) IN ('na');
	
-- 23)'Age_band_of_casualty' 
SELECT 'Age_band_of_casualty' AS col, COUNT(*) AS total_row, 
     SUM(CASE WHEN `Age_band_of_casualty` IS NULL 
     OR TRIM(`Age_band_of_casualty` ) = '' THEN 1 ELSE 0 END) AS null_count 
     FROM `project update`;
     
SELECT `Age_band_of_casualty`, 
     COUNT(*) AS cnt 
     FROM `project update` 
     GROUP BY `Age_band_of_casualty` 
     ORDER BY cnt DESC;

UPDATE `project update` 
    SET `Age_band_of_casualty` = 'unknown' 
    WHERE `Age_band_of_casualty` IS NULL 
    OR TRIM(`Age_band_of_casualty`) = '' 
    OR LOWER(TRIM(`Age_band_of_casualty`)) IN ('na');

-- 24)'Work_of_casuality' 
SELECT 'Work_of_casuality' AS col, COUNT(*) AS total_rows,
      SUM(CASE WHEN `Work_of_casuality` IS NULL
      OR TRIM(`Work_of_casuality`) = '' THEN 1 ELSE 0 END) AS null_count 
      FROM `project update`;
      
SELECT `Work_of_casuality`, 
     COUNT(*) AS cnt FROM `project update` 
     GROUP BY `Work_of_casuality` 
     ORDER BY cnt DESC;

UPDATE `project update` 
   SET `Work_of_casuality` = 'unknown' 
   WHERE `Work_of_casuality` IS NULL 
   OR TRIM(`Work_of_casuality`) = '' 
   OR LOWER(TRIM(`Work_of_casuality`)) IN ('null', 'other');
   
-- 25)'Cause_of_accident'
SELECT 'Cause_of_accident' AS col, COUNT(*) AS total_rows, 
      SUM(CASE WHEN `Cause_of_accident` IS NULL 
      OR TRIM(`Cause_of_accident`) = '' THEN 1 ELSE 0 END) AS null_count 
      FROM `project update`;
      
SELECT `Cause_of_accident`, 
    COUNT(*) AS cnt FROM `project update` 
    GROUP BY `Cause_of_accident` 
    ORDER BY cnt DESC;

UPDATE `project update` 
    SET `Cause_of_accident` = 'unknown' 
    WHERE `Cause_of_accident` IS NULL 
    OR TRIM(`Cause_of_accident`) = '' 
    OR LOWER(TRIM(`Cause_of_accident`)) IN ('other');

-- 26) `Accident_Severity`
ALTER TABLE `project update` 
 ADD COLUMN  `Accident_Severity` VARCHAR(50);
UPDATE `project update`
SET `Accident_Severity` = CASE 
    WHEN `Number_of_casualties` >= 4 THEN 'Fatal injury'
    WHEN `Number_of_casualties` BETWEEN 2 AND 3 THEN 'Serious injury'
    ELSE 'Slight injury'
END;

SELECT 
    `Accident_Severity`, 
    COUNT(*) AS frequency_count
FROM `project update`
GROUP BY `Accident_Severity`
ORDER BY frequency_count DESC;
-- =============================================================================================================================
select * from `project update`;

-- 1)`dim_driver`
CREATE TABLE IF NOT EXISTS `dim_driver` (
    `driver_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Age_band_of_driver` VARCHAR(50),
    `Driving_experience` VARCHAR(50),
    `Educational_level` VARCHAR(50),
    `Vehicle_driver_relation` VARCHAR(50),
    `Sex_of_driver` VARCHAR(20)
) ENGINE=InnoDB COMMENT='Driver dimension table';


-- 2)`dim_location`
CREATE TABLE IF NOT EXISTS `dim_location` (
    `location_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Area_accident_occured` VARCHAR(100),
    `Lanes_or_Medians` VARCHAR(50),
    `Road_allignment` VARCHAR(50),
    `Types_of_Junction` VARCHAR(50)
) ENGINE=InnoDB COMMENT='Location dimension table';


-- 3)`dim_severity`
CREATE TABLE IF NOT EXISTS `dim_severity` (
    `severity_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Accident_Severity` VARCHAR(50) NOT NULL
) ENGINE=InnoDB COMMENT='Accident severity dimension table';


-- 4)`dim_collision`
CREATE TABLE IF NOT EXISTS `dim_collision` (
    `collision_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Type_of_collision` VARCHAR(50),
    `Vehicle_movement` VARCHAR(50)
) ENGINE=InnoDB COMMENT='Collision and vehicle movement dimension table';
 

-- 5)`dim_casualty` 
CREATE TABLE IF NOT EXISTS `dim_casualty` (
    `casualty_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Casualty_class` VARCHAR(50),
    `Sex_of_casualty` VARCHAR(20),
    `Age_band_of_casualty` VARCHAR(50),
    `Work_of_casuality` VARCHAR(50)
) ENGINE=InnoDB COMMENT='Casualty dimension table';


-- 6)`dim_vehicle` 
CREATE TABLE IF NOT EXISTS `dim_vehicle` (
    `vehicle_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Type_of_vehicle` VARCHAR(50),
    `Owner_of_vehicle` VARCHAR(50),
    `Defect_of_vehicle` VARCHAR(50)
) ENGINE=InnoDB COMMENT='Vehicle dimension table';


-- 7)`dim_time`
DROP TABLE IF EXISTS `dim_time`;
CREATE TABLE IF NOT EXISTS `dim_time` (
    `time_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Time` TIME,
    `Time_Period` VARCHAR(30)
) ENGINE=InnoDB COMMENT='Time and time period dimension table';


-- 8)`dim_day`
CREATE TABLE IF NOT EXISTS `dim_day` (
    `day_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Day_Type` VARCHAR(30),
    `Day_of_week` VARCHAR(30)
) ENGINE=InnoDB COMMENT='Day dimension table';


-- 9)`dim_conditions`
CREATE TABLE IF NOT EXISTS `dim_conditions` (
    `condition_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Light_conditions` VARCHAR(50),
    `Weather_conditions` VARCHAR(50)
) ENGINE=InnoDB COMMENT='Light and weather conditions dimension table';

-- 10) `dim_cause`
CREATE TABLE IF NOT EXISTS `dim_cause` (
    `cause_id` INT AUTO_INCREMENT PRIMARY KEY,
    `Cause_of_accident` VARCHAR(100)
) ENGINE=InnoDB COMMENT='Accident cause dimension table';

-- ================================================================================================
USE sales_db;

-- 1. تعبئة Dim_Driver
INSERT INTO `dim_driver` (`Age_band_of_driver`, `Driving_experience`, `Educational_level`, `Vehicle_driver_relation`, `Sex_of_driver`)
SELECT DISTINCT `Age_band_of_driver`, `Driving_experience`, `Educational_level`, `Vehicle_driver_relation`, `Sex_of_driver`
FROM `project update`;

-- 2. تعبئة Dim_Location
INSERT INTO `dim_location` (`Area_accident_occured`, `Lanes_or_Medians`, `Road_allignment`, `Types_of_Junction`)
SELECT DISTINCT `Area_accident_occured`, `Lanes_or_Medians`, `Road_allignment`, `Types_of_Junction`
FROM `project update`;

-- 3. تعبئة Dim_Severity
INSERT INTO `dim_severity` (`Accident_Severity`)
SELECT DISTINCT `Accident_Severity`
FROM `project update`;

-- 4. تعبئة Dim_Collision
INSERT INTO `dim_collision` (`Type_of_collision`, `Vehicle_movement`)
SELECT DISTINCT `Type_of_collision`, `Vehicle_movement`
FROM `project update`;

-- 5. تعبئة Dim_Casualty
INSERT INTO `dim_casualty` (`Casualty_class`, `Sex_of_casualty`, `Age_band_of_casualty`, `Work_of_casuality`)
SELECT DISTINCT `Casualty_class`, `Sex_of_casualty`, `Age_band_of_casualty`, `Work_of_casuality`
FROM `project update`;

-- 6. تعبئة Dim_Vehicle
INSERT INTO `dim_vehicle` (`Type_of_vehicle`, `Owner_of_vehicle`, `Defect_of_vehicle`)
SELECT DISTINCT `Type_of_vehicle`, `Owner_of_vehicle`, `Defect_of_vehicle`
FROM `project update`;

-- 7. تعبئة Dim_Time
INSERT INTO `dim_time` (`Time`, `Time_Period`)
SELECT DISTINCT `Time`, `Time_Period`
FROM `project update`;

-- 8. تعبئة Dim_Day
INSERT INTO `dim_day` (`Day_Type`, `Day_of_week`)
SELECT DISTINCT `Day_Type`, `Day_of_week`
FROM `project update`;

-- 9. تعبئة Dim_Conditions
INSERT INTO `dim_conditions` (`Light_conditions`, `Weather_conditions`)
SELECT DISTINCT `Light_conditions`, `Weather_conditions`
FROM `project update`;

-- 10. تعبئة Dim_Cause
INSERT INTO `dim_cause` (`Cause_of_accident`)
SELECT DISTINCT `Cause_of_accident`
FROM `project update`;

select * from `dim_cause`;
-- =====================================================================================================
-- Fact_Accidents 
CREATE TABLE IF NOT EXISTS `fact_accidents` (
    `Num` INT PRIMARY KEY,
    `Number_of_casualties` INT NOT NULL,
    `Owner_of_vehicle` VARCHAR(50),
    `Work_of_casuality` VARCHAR(50),
    
    -- الـ Keys الخاصة بالـ Dimensions
    `driver_id` INT,
    `location_id` INT,
    `severity_id` INT,
    `collision_id` INT,
    `casualty_id` INT,
    `vehicle_id` INT,
    `time_id` INT,
    `day_id` INT,
    `condition_id` INT,
    `cause_id` INT,
    
    FOREIGN KEY (`driver_id`) REFERENCES `dim_driver`(`driver_id`),
    FOREIGN KEY (`location_id`) REFERENCES `dim_location`(`location_id`),
    FOREIGN KEY (`severity_id`) REFERENCES `dim_severity`(`severity_id`),
    FOREIGN KEY (`collision_id`) REFERENCES `dim_collision`(`collision_id`),
    FOREIGN KEY (`casualty_id`) REFERENCES `dim_casualty`(`casualty_id`),
    FOREIGN KEY (`vehicle_id`) REFERENCES `dim_vehicle`(`vehicle_id`),
    FOREIGN KEY (`time_id`) REFERENCES `dim_time`(`time_id`),
    FOREIGN KEY (`day_id`) REFERENCES `dim_day`(`day_id`),
    FOREIGN KEY (`condition_id`) REFERENCES `dim_conditions`(`condition_id`),
    FOREIGN KEY (`cause_id`) REFERENCES `dim_cause`(`cause_id`)
) ENGINE=InnoDB COMMENT='Fact table for traffic accidents with specified columns';





-- إدخال البيانات في جدول الـ Fact مع الأعمدة المحددة والـ Keys
INSERT INTO `fact_accidents` (
    `Num`,
    `Number_of_casualties` ,
    `Owner_of_vehicle` ,
    `Work_of_casuality` ,
    `driver_id`,
    `location_id`,
    `severity_id`,
    `collision_id`,
    `casualty_id`,
    `vehicle_id`,
    `time_id`,
    `day_id`,
    `condition_id`,
    `cause_id`
)
SELECT 
    p.`Num`,
    p.`Number_of_casualties`,
    p.`Owner_of_vehicle`,
    p.`Work_of_casuality`,
    d.`driver_id`,
    l.`location_id`,
    s.`severity_id`,
    c.`collision_id`,
    cas.`casualty_id`,
    v.`vehicle_id`,
    t.`time_id`,
    day.`day_id`,
    cond.`condition_id`,
    cause.`cause_id`
FROM `project update` p
LEFT JOIN `dim_driver` d 
    ON p.`Age_band_of_driver` = d.`Age_band_of_driver` 
    AND p.`Driving_experience` = d.`Driving_experience` 
    AND p.`Educational_level` = d.`Educational_level` 
    AND p.`Vehicle_driver_relation` = d.`Vehicle_driver_relation` 
    AND p.`Sex_of_driver` = d.`Sex_of_driver`
LEFT JOIN `dim_location` l 
    ON p.`Area_accident_occured` = l.`Area_accident_occured` 
    AND p.`Lanes_or_Medians` = l.`Lanes_or_Medians` 
    AND p.`Road_allignment` = l.`Road_allignment` 
    AND p.`Types_of_Junction` = l.`Types_of_Junction`
LEFT JOIN `dim_severity` s 
    ON p.`Accident_Severity` = s.`Accident_Severity`
LEFT JOIN `dim_collision` c 
    ON p.`Type_of_collision` = c.`Type_of_collision` 
    AND p.`Vehicle_movement` = c.`Vehicle_movement`
LEFT JOIN `dim_casualty` cas 
    ON p.`Casualty_class` = cas.`Casualty_class` 
    AND p.`Sex_of_casualty` = cas.`Sex_of_casualty` 
    AND p.`Age_band_of_casualty` = cas.`Age_band_of_casualty` 
    AND p.`Work_of_casuality` = cas.`Work_of_casuality`
LEFT JOIN `dim_vehicle` v 
    ON p.`Type_of_vehicle` = v.`Type_of_vehicle` 
    AND p.`Owner_of_vehicle` = v.`Owner_of_vehicle` 
    AND p.`Defect_of_vehicle` = v.`Defect_of_vehicle`
LEFT JOIN `dim_time` t 
    ON p.`Time` = t.`Time` 
    AND p.`Time_Period` = t.`Time_Period`
LEFT JOIN `dim_day` day 
    ON p.`Day_Type` = day.`Day_Type` 
    AND p.`Day_of_week` = day.`Day_of_week`
LEFT JOIN `dim_conditions` cond 
    ON p.`Light_conditions` = cond.`Light_conditions` 
    AND p.`Weather_conditions` = cond.`Weather_conditions`
LEFT JOIN `dim_cause` cause 
    ON p.`Cause_of_accident` = cause.`Cause_of_accident`;
select * from `fact_accidents`;




