CREATE DATABASE snapchat_analytics;

USE snapchat_analytics;
select * from snapchat_data;
-- Q.1 Total Record
SELECT COUNT(*) AS Total_Records from snapchat_data;
-- q.2  Total Views & Engagement
SELECT
    SUM(Views) AS Total_Views,
    SUM(Likes) AS Total_Likes,
    SUM(Shares) AS Total_Shares,
    SUM(Comments) AS Total_Comments
FROM snapchat_data;
-- q.3 CONTENT PARFORMANCE 
SELECT
    Content_Type,
    SUM(Views) AS Total_Views,
    SUM(Likes) AS Total_Likes
FROM snapchat_data
GROUP BY Content_Type
ORDER BY Total_Views DESC;
-- MONTHLY PERFORMANCE 
SELECT
    MONTHNAME(Date) AS Month,
    SUM(Views) AS Total_Views
FROM snapchat_data
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date);