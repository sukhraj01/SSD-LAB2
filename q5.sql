DELIMITER $$

CREATE PROCEDURE PrintAllSubscribersWatchHistory()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_id INT;

    DECLARE cur CURSOR FOR
        SELECT SubscriberID FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS FullWatchHistory (
        SubscriberID INT,
        ShowTitle VARCHAR(100),
        WatchTime INT
    );


    TRUNCATE TABLE FullWatchHistory;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO FullWatchHistory (SubscriberID, ShowTitle, WatchTime)
        SELECT wh.SubscriberID, s.Title, wh.WatchTime
        FROM WatchHistory wh
        JOIN Shows s ON wh.ShowID = s.ShowID
        WHERE wh.SubscriberID = sub_id;

    END LOOP;

    CLOSE cur;

    SELECT * FROM FullWatchHistory;

END $$

DELIMITER ;
