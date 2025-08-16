DELIMITER $$
CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE subscriber_name VARCHAR(100);

    DECLARE cur CURSOR FOR
        SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS SubscriberList (
        Name VARCHAR(100)
    );

    TRUNCATE TABLE SubscriberList;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO subscriber_name;
        IF done THEN LEAVE read_loop;
        END IF;

        INSERT INTO SubscriberList VALUES (subscriber_name);

    END LOOP;

    CLOSE cur;

    SELECT Name as Subscribers FROM SubscriberList;

END $$
DELIMITER ;
