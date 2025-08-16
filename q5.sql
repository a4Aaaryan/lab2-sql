DELIMITER //

CREATE PROCEDURE PrintEachSubscriberHistory()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE subID INT;
    DECLARE subName VARCHAR(100);

    DECLARE cur CURSOR FOR SELECT SubscriberID, SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO subID, subName;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        IF EXISTS (SELECT 1 FROM WatchHistory WHERE SubscriberID = subID) THEN
            SELECT CONCAT("Watch history for ", subName, ":") AS Header;
            CALL GetWatchHistoryBySubscriber(subID);
        END IF;
    END LOOP;
    CLOSE cur;
END//

DELIMITER ;
