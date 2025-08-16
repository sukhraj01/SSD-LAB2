DELIMITER $$
CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_title VARCHAR(100);
    DECLARE v_watchtime INT;

    DECLARE cur CURSOR FOR
        SELECT s.Title, w.WatchTime
        FROM WatchHistory w
        JOIN Shows s ON w.ShowID = s.ShowID
        WHERE w.SubscriberID = sub_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    CREATE TEMPORARY TABLE IF NOT EXISTS WatchHistoryList (
        Title VARCHAR(100),
        WatchTime INT
    );

    TRUNCATE TABLE WatchHistoryList;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_title, v_watchtime;
        IF done THEN LEAVE read_loop;
        END IF;

        INSERT INTO WatchHistoryList VALUES (v_title, v_watchtime);

    END LOOP;

    CLOSE cur;

    SELECT Title AS ShowTitle, WatchTime 
    FROM WatchHistoryList;

END $$
DELIMITER ;
