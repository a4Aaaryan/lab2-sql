DELIMITER //

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Subscribers WHERE SubscriberName = subName) THEN
        INSERT INTO Subscribers(SubscriberID, SubscriberName, SubscriptionDate)
        SELECT IFNULL(MAX(SubscriberID), 0) + 1, subName, CURDATE()
        FROM Subscribers;
    ELSE
        SELECT CONCAT(subName, ' already exists!') AS Message;
    END IF;
END//

DELIMITER ;
