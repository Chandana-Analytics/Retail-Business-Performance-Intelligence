# Dataset Information



This project uses the **Online Retail II** dataset from the UCI Machine Learning Repository.



- **Dataset:** Online Retail II

- **Source:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii)

- **Format used:** CSV

- **Analysis period:** 1 December 2009 to 9 December 2011

- **Original records:** 1,067,371

- **Excluded records:** 261,822

- **Cleaned records:** 805,549

- **Distinct customers:** 5,878

- **Currency:** British Pound Sterling (GBP)



## Cleaned Dataset



This project builds upon the same cleaned transaction dataset prepared using Snowflake SQL in the [Retail Customer Behavior Analysis](https://github.com/Chandana-Analytics/Retail-Customer-Behavior-Analysis) project.



The cleaned dataset was used to develop five Snowflake reporting views. These views and the customer-level RFM segmentation results from the SQL project were exported as six CSV files and imported into Power BI.



## Data Availability



The raw and cleaned CSV files are not included in this repository because of their large file sizes.



The CSV exports used for Power BI are located in the `05_Outputs/04_Power_BI_Exports` folder.



To reproduce the data preparation process, download the original dataset from the UCI source linked above and refer to the SQL project for the data profiling, cleaning, and validation scripts.


