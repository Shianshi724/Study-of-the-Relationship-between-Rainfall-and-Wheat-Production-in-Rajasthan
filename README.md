# Study-of-the-Relationship-between-Rainfall-and-Wheat-Production-in-Rajasthan
The study examined the relationship between rainfall variability and wheat production across selected districts of Rajasthan. The analysis used percent deviation of seasonal rainfall from the Long Period Average (LPA) as the independent variable and wheat production as the dependent variable. District-wise regressions was estimated using Ordinary Least Squares (OLS) in Stata, while data processing and spatial aggregation were carried out using Python and GIS tools, including the creation of a district-level location map of the study area using QGIS.
Study Area and Time Period
	Region: Rajasthan, India
	Units of analysis: 10 major wheat-producing districts of Rajasthan (selected based on recent production levels)
	Time period: 1998–2023 (26 years)
Data Sources
1. Wheat Production Data
	Source: Directorate of Economics and Statistics, Ministry of Agriculture
	Website: https://data.desagri.gov.in/website/crops-apy-report-web
	Crop: Wheat
	Spatial unit: District-level data for Rajasthan
	Time period: 1998–2023
2. Rainfall Data
	Source: India Meteorological Department (IMD), Government of India
	Dataset: 0.25° × 0.25° gridded daily rainfall data
	Temporal aggregation: Daily → Monthly → Seasonal (March–May)
	Spatial processing: Grid-to-district aggregation using district boundaries
IMD Citation (as suggested):
Pai, D. S., Sridhar, L., Rajeevan, M., Sreejith, O. P., Satbhai, N. S., & Mukhopadhyay, B. (2014). Development of a new high spatial resolution (0.25° × 0.25°) long period (1901–2010) daily gridded rainfall dataset over India and its comparison with existing datasets MAUSAM, 65(1): 1–18.
3. District Boundaries
	Source: GADM (Global Administrative Areas)
	Website: https://gadm.org/download_country.html
	Purpose: Accurate district-level spatial aggregation of rainfall data
Data Processing and Calculations
	IMD rainfall .GRD files were extracted and processed using Python.
	Daily rainfall data were aggregated to monthly totals.
	Long Period Average (LPA) rainfall was computed using 30 years of historical rainfall data.
	The LPA serves as a benchmark to measure rainfall anomalies.
	Rainfall deviation was calculated following IMD conventions: 
Percentage Departure = (Observed Rainfall-LPA)/LPA *100
	Seasonal rainfall deviation (March–May) was computed for each district and year.
Econometric Methodology
	Method: Ordinary Least Squares (OLS)
	Model: District-wise regressions
	Dependent variable: Wheat production
	Independent variable: Percentage departure of March–May rainfall from LPA
	Software: Stata
Each district was analysed separately to capture spatial heterogeneity in rainfall–production relationships.
Regression Results and Interpretation
The regression results indicate heterogeneous rainfall effects across districts.
	For Kota, Jhalawar, Hanumangarh, Ganganagar, Chittorgarh, Bundi, Bhilwara, and Baran the estimated coefficients are not statistically different from zero, suggesting weak or no evidence of a rainfall–production relationship during the March–May season.
	Bharatpur shows a statistically significant positive effect at the 5% level.
	Alwar shows a statistically significant positive effect at the 1% level.
These results suggest that rainfall deviations during the harvesting season play a more consistent role in influencing wheat production in Bharatpur and Alwar compared to other districts.
Tools and Technologies Used
	Python: Data extraction, temporal aggregation, LPA computation
	QGIS: Spatial processing and district-level aggregation
	Stata: Econometric analysis and regression estimation
Conclusion
This project demonstrates a structured empirical approach to analyse climate and agricultural relationships using administrative and gridded climate data. By integrating Python-based data processing, GIS-based spatial mapping and Stata-based econometric analysis. The study attempts to study district-level rainfall heterogeneity impact on wheat production in Rajasthan.

