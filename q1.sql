DELIMITER $$

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subName VARCHAR(100);

    DECLARE cur CURSOR FOR SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    CREATE TEMPORARY TABLE IF NOT EXISTS TempSubscribers(Name VARCHAR(100));
    TRUNCATE TABLE TempSubscribers;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO subName;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO TempSubscribers VALUES (subName);
    END LOOP;
    CLOSE cur;

    -- Show results
    SELECT Name AS Subscriber FROM TempSubscribers;
END$$

DELIMITER ;
