# Intermediate SQL - Sales Analysis

## Overview
This project mainly focused on customer behaviours, retention and lifetime vlaue (LTV) for analyzing the current results and analyzing which critical values we need pay attention from the perspective of active customers in order to make decision about target marketing points. 

## Business Questions

1. **Customer Segmentation:** Who are our most valueable customers according to customer LTV? 
2. **Cohort Analysis:** How do different customer groups generate revenue?
3. **Retention Analysis** Who has not purchased recently?

## Analysis Approach
### 1. Customer Segmentation
- Categorized customers based on total lifetime value (LTV)
- Assigned customers Low, Mid and High value according to LTV
- What is the percentages of this segments
- Which customers are High value customers?

Query: [1_customer_segmentation](/1_customer_segmentation.sql)

**Result:**

**Customer Segmentation**
| index | customerkey | full_name          |       customer_ltv | customer_segment |
| ----: | ----------: | ------------------ | -----------------: | ---------------- |
|     0 |          15 | Julian McGuigan    |       2217.4064388 | 2 - Mid-Value    |
|     1 |         180 | Gabriel Bosanquet  | 2510.2152567999997 | 2 - Mid-Value    |
|     2 |         185 | Gabrielle Castella |       1395.5234436 | 2 - Mid-Value    |
|     3 |         243 | Maya Atherton      | 287.66755741500003 | 1 - Low-Value    |
|     4 |         387 | Tahlia Underwood   |    4655.8375651564 | 2 - Mid-Value    |
|     5 |         406 | Oliver Corrie      | 2193.4154119823997 | 2 - Mid-Value    |
|     6 |         545 | Jordan Batt        | 3551.4730731599993 | 2 - Mid-Value    |
|     7 |         649 | Katie Clint        | 4063.0876314986003 | 2 - Mid-Value    |
|     8 |         668 | Elijah Culpin      | 162.29184400000003 | 1 - Low-Value    |
|     9 |         688 | Tahlia Fergusson   | 16909.040928714003 | 3 - High-Value   |
|    10 |         864 | Jake McGahey       |     11367.18651432 | 3 - High-Value   |



**Segment Analysis**
| customer_segment |          total_ltv |          ltv_percent | customer_count |            avg_ltv |
| ---------------- | -----------------: | -------------------: | -------------: | -----------------: |
| 3 - High-Value   | 135429277.26549852 |   0.6561256347377364 |          12372 | 10946.433661938128 |
| 2 - Mid-Value    |  66636451.78723873 |   0.3228392346793615 |          24743 | 2693.1435875697666 |
| 1 - Low-Value    |  4341809.527328142 | 0.021035130582907364 |          12372 |  350.9383711063807 |


**Visualization:**

![Customer Segmentation Analyse](/Diagrams/Question_1_img1)

**Key Findings and Business Insights:**
- Firstly we categorized customers into 3 groups including High, Mid and Low value customers according to their LTV which give us total net revenue from per customer.
- We perform cateogry borders as a box plot and below 25th percentile called low and above 75th percentile called high value customers and middles 50 percent of customers called mid value.
- High-Value Customers: 65.6% of revenue come from 12372 customers with average ltv $10950 and total ltv $135.5 million.
- Mid-Value Customers: 32.3% of revenue come from 24743 customers with average ltv $2700 and total ltv $67 million.
- Low-Value Customers: 2.1% of revenue come from 12372 customers with average ltv $350 and total ltv $4.3 million.

### 2. Cohort Analysis
- Tracked customer count and revenue per cohort
- Cohorts were grouped by year of first purchase 
- Analyzed customer retention at a cohort level

Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)

**Result:**
| Cohort Year | Cohort Revenue | Customer Count | Avg Customer Revenue |
|------------:|---------------:|---------------:|---------------------:|
| 2015 | 7,245,612.98 | 2,825 | 2,564.82 |
| 2016 | 9,839,134.34 | 3,397 | 2,896.42 |
| 2017 | 11,771,496.31 | 4,068 | 2,893.68 |
| 2018 | 19,773,770.56 | 7,446 | 2,655.62 |
| 2019 | 22,245,058.22 | 7,755 | 2,868.48 |
| 2020 | 7,058,614.52 | 3,031 | 2,328.81 |
| 2021 | 11,974,082.36 | 4,663 | 2,567.89 |
| 2022 | 21,507,554.55 | 9,010 | 2,387.08 |
| 2023 | 12,890,580.84 | 5,890 | 2,188.55 |
| 2024 | 2,764,779.66 | 1,402 | 1,972.03 |


**Visualization:**

![Customer count by cohort year](/Diagrams/Question_2_img1)

![Revenue by cohort year](/Diagrams/Question_2_img2)

![Average customer revenue by cohort year](/Diagrams/Question_2_img3)


**Key Findings and Business Insights:**

- When we analyse the total revenue and customer count per cohort year we can notice from starting beginning year of 2015 we have dramatically increasing trend till the covid-19 pandemic occure.
- After pandemic the sales incresing as well till the 2022 with picking up the highest point according to new-coming customer count approximately 9000, as well as near to the highest revenue per cohort year.
- Between 2022 and 2024 we can see drammatic decrease both total revenue and customer count.
- When we want to analyse average customer revenue means total revenue divided by customer count per cohort year we can see decreasing trend with some fluctuation 2017 and 2019.
- As a result of this analyse we can see that after pandemic there is so drammatic loss both finanncial and reputational. The fewer customer the fewer sales and the fewer revenue.

### 3. Retention Analysis
- Identified customers at the risk of churning
- Totally retention view of Contoso
- Retention status by cohort year

Query: [3_retention_analysis](/3_retention_analysis.sql)

**Result:**

**Customers Retention Status**
| customerkey | full_name            | last_purchase_date | customer_status |
|-------------|----------------------|--------------------|-----------------|
| 405151      | Dirk Krause          | 2019-05-04         | Churned         |
| 759671      | Stefano Fallaci      | 2017-09-01         | Churned         |
| 1399549     | Calvin Blanton       | 2020-03-12         | Churned         |
| 1688668     | Joseph Fitzgerald    | 2020-05-09         | Churned         |
| 219905      | Siobhan Little       | 2023-11-09         | Active          |
| 1265846     | Curtis Twigg         | 2022-09-27         | Churned         |
| 441911      | Katja Achen          | 2018-03-15         | Churned         |
| 1819698     | David Sims           | 2023-11-25         | Active          |
| 742876      | Cristiano Lettiere   | 2019-05-30         | Churned         |
| 1576954     | Kimberly Caldwell    | 2023-03-09         | Churned         |
| 1626988     | Jennifer Suiter      | 2017-08-10         | Churned         |

**Active and Churned Customers Percentage**
| customer_status | customer_count | percentage |
|-----------------|----------------|------------|
| Active          | 4441           | 9.47       |
| Churned         | 42472          | 90.53      |

**Retention Status By Cohort Year**
| cohort_year | customer_status | customer_count | percentage |
|-------------|-----------------|----------------|------------|
| 2015        | Active          | 237            | 8.39       |
| 2015        | Churned         | 2588           | 91.61      |
| 2016        | Active          | 311            | 9.16       |
| 2016        | Churned         | 3086           | 90.84      |
| 2017        | Active          | 385            | 9.46       |
| 2017        | Churned         | 3683           | 90.54      |
| 2018        | Active          | 704            | 9.45       |
| 2018        | Churned         | 6742           | 90.55      |
| 2019        | Active          | 687            | 8.86       |
| 2019        | Churned         | 7068           | 91.14      |
| 2020        | Active          | 283            | 9.34       |
| 2020        | Churned         | 2748           | 90.66      |
| 2021        | Active          | 442            | 9.48       |
| 2021        | Churned         | 4221           | 90.52      |
| 2022        | Active          | 937            | 10.40      |
| 2022        | Churned         | 8073           | 89.60      |
| 2023        | Active          | 455            | 9.64       |
| 2023        | Churned         | 4263           | 90.36      |


**Visualization:**

![Customer Status Distribution](/Diagrams/Question_3_img1)

![Customer Status by Cohort Year](/Diagrams/Question_3_img2)

**Key Findings and Business Insightes:**

- The perspective of Contoso company which is the e-commerce churn rate should be maximum 20% in the worst cases as result of the analysis we can see that above 90% churning make huge risk for the company with only 9.5% customers active within last 6 months.
- According to analyses from the view of cohort distribution we can see activity rate under 10% in all calculations.
- From the perspective of business years from cohort analysis we can see that in 2019 activity level go the worst percentage the slightly increasing rate we can notice till the end of calculated data reaching the best percents in 2022 and 2023.
- AS a result of analysis we can say that target marketing should focus on last 2 year period customers in order to re engagement with market values. 


## 4. Active Customers Target Analysis
- In the Third Question - Retention Analysis we come decision that we mainly focus on last years active customers in order to perform target marketing activities.
- We find customers and main factors we should focus on like customers country, stores and products
- For customers in which countries in which stores and in which product categories mainly focus on target marketing.

Query: [4_active_customers_target_analysis](/4_active_customers_target_analysis.sql)

**Result:**

**Active Customers and Target Values**
| customerkey | full_name        | countryfull    | storekey | countryname   | productkey | categoryname                         |
|-------------|------------------|----------------|----------|---------------|------------|--------------------------------------|
| 1319115     | Gerald Sexton    | United States  | 999999   | Online        | 502        | Computers                            |
| 446541      | Lucas Koehler    | Germany        | 999999   | Online        | 1557       | Cell phones                          |
| 386488      | Evelyn McCune    | Canada         | 999999   | Online        | 1662       | Games and Toys                       |
| 511217      | Leah Shuster     | Germany        | 240      | Germany       | 1420       | Cell phones                          |
| 1330002     | Ann Courson      | United States  | 440      | United States | 1460       | Cell phones                          |
| 585007      | Tanja Schulze    | Germany        | 240      | Germany       | 1537       | Cell phones                          |
| 1962040     | John Trapp       | United States  | 610      | United States | 1611       | Music, Movies and Audio Books        |
| 192443      | Isabel Turley    | Australia      | 999999   | Online        | 2495       | Cell phones                          |
| 187742      | Ruby McCann      | Australia      | 40       | Australia     | 1619       | Music, Movies and Audio Books        |
| 1930112     | Jessika Freytag  | United States  | 610      | United States | 1478       | Cell phones                          |


**TOP Countries with Most Customers**
| rank | countryfull      | customer_count | percentage |
|------|------------------|----------------|------------|
| 1    | United States    | 630            | 0.45       |
| 2    | Germany          | 221            | 0.16       |
| 3    | Canada           | 183            | 0.13       |
| 4    | Australia        | 111            | 0.08       |
| 5    | Netherlands      | 106            | 0.08       |
| 6    | United Kingdom   | 67             | 0.05       |
| 7    | France           | 55             | 0.04       |
| 8    | Italy            | 19             | 0.01       |


**TOP-10 Store locations with Most Customers**
| rank | storekey | countryname   | customer_count | percentage |
|------|----------|---------------|----------------|------------|
| 1    | 999999   | Online        | 1188           | 0.48       |
| 2    | 100      | Canada        | 47             | 0.02       |
| 3    | 590      | United States | 43             | 0.02       |
| 4    | 80       | Canada        | 41             | 0.02       |
| 5    | 90       | Canada        | 38             | 0.02       |
| 6    | 74       | Canada        | 37             | 0.02       |
| 7    | 430      | United States | 34             | 0.01       |
| 8    | 450      | United States | 34             | 0.01       |
| 9    | 270      | Germany       | 33             | 0.01       |
| 10   | 510      | United States | 33             | 0.01       |



**Product Categories Distribution**
| rank | categoryname                         | customer_count | percentage |
|------|-------------------------------------|----------------|------------|
| 1    | Cell phones                         | 1052           | 0.21       |
| 2    | Computers                           | 1015           | 0.20       |
| 3    | Music, Movies and Audio Books       | 848            | 0.17       |
| 4    | Games and Toys                      | 569            | 0.11       |
| 5    | Home Appliances                     | 491            | 0.10       |
| 6    | TV and Video                        | 442            | 0.09       |
| 7    | Cameras and camcorders              | 340            | 0.07       |
| 8    | Audio                               | 311            | 0.06       |

**Visualization:**

![Customer Distribution by Country](/Diagrams/Question_4_img1)

![Customer Distribution by Stores](/Diagrams/Question_4_img3)

![Customer Distribution by Product Category](/Diagrams/Question_4_img2)



**Key Findings and Business Insights**
- We find that in 2022 and 2023 analysis we find precisly 7911 customers we shoul pay attention.
- Then we find that 45% of customers are from United States, then with 16% Germany and with 13% Canada.  
- When we analyse the stores we can see that approxaimately the half of the all customers come from online store.
- According to product categories we can see that Cell phones, Computers and Music, Movie, Audio Books category share first second and third places with 21%, 20% and 17% accordingly. 
- As a result of this additional analysis on the 2022-2023 Active customers details we can come final decision that we should pay  attention from the perspective of target marketing mostly online stores and phisical stores in the region of United States, Germany and Canada mosstly products in the category of Cell Phones, Computers and Music, Movie, Audio Books.


## Technical Details
- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQL pgAdmin4, DBeaver, Google Colab
- **Visualization:** ChatGPT 