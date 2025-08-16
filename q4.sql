DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_subscriber_id INT;

    DECLARE cur CURSOR FOR
        SELECT DISTINCT SubscriberID FROM WatchHistory;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS WatchTimeReport (
        SubscriberID INT,
        ShowTitle VARCHAR(100),
        WatchTime INT
    );

    TRUNCATE TABLE WatchTimeReport;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_subscriber_id;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO WatchTimeReport (SubscriberID, ShowTitle, WatchTime)
        SELECT w.SubscriberID, s.Title, w.WatchTime
        FROM WatchHistory w
        JOIN Shows s ON w.ShowID = s.ShowID
        WHERE w.SubscriberID = v_subscriber_id;

    END LOOP;

    CLOSE cur;

    SELECT * FROM WatchTimeReport;

END$$

DELIMITER ;
