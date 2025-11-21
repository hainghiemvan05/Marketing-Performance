SELECT xyz_campaign_id AS company_id,
  age, gender, interest,
  SUM(fb_campaign_id) AS total_ads,
  SUM(Impressions)    AS impressions,
  SUM(Clicks)         AS clicks,
  SUM(Spent)          AS spent,
  SUM(Total_Conversion)     AS leads,
  SUM(Approved_Conversion)  AS sales,
  -- KPI
  (SUM(clicks)/ NULLIF(SUM(Impressions),0))                 AS ctr,
  SUM(spent)/ NULLIF(SUM(clicks),0)                         AS cpc,
  (SUM(spent)/ NULLIF(SUM(Impressions),0)) * 1000           AS cpm,
  SUM(spent)/ NULLIF(SUM(Total_Conversion),0)               AS cpl
FROM dbo.KAG_conversion_data
GROUP BY xyz_campaign_id, age, gender, interest;
