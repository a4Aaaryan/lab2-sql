DELIMITER //

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subID INT;

    DECLARE cur CURSOR FOR SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    CREATE TEMPORARY TABLE IF NOT EXISTS TempReport (
        SubscriberID INT,
        ShowTitle VARCHAR(100),
        WatchTime INT
    );
    TRUNCATE TABLE TempReport;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO subID;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        IF EXISTS (SELECT 1 FROM WatchHistory WHERE SubscriberID = subID) THEN

            CALL GetWatchHistoryBySubscriber(subID);

            INSERT INTO TempReport (SubscriberID, ShowTitle, WatchTime)
            SELECT w.SubscriberID, s.Title, w.WatchTime
            FROM WatchHistory w
            JOIN Shows s ON w.ShowID = s.ShowID
            WHERE w.SubscriberID = subID;

        END IF;
    END LOOP;
    CLOSE cur;

    SELECT * FROM TempReport;
END//

DELIMITER ;
