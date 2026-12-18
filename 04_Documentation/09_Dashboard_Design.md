# Dashboard Design

## 1. Design Objective

The Retail Business Performance Intelligence report was designed to provide a clean, interactive, and business-focused reporting experience.

The design emphasizes readability, consistency, analytical clarity, and ease of use while allowing users to explore historical retail business performance across multiple analytical dimensions.

## 2. Design Principles

The report follows these design principles:

- Maintain a consistent layout across analytical report pages.
- Use a limited and consistent colour palette.
- Position important KPIs prominently for immediate visibility.
- Select visualizations according to their analytical purpose.
- Maintain consistent typography, spacing, and alignment.
- Minimize unnecessary visual clutter.
- Present information in a logical analytical sequence.
- Support interactive data exploration through slicers and visual interactions.

## 3. Visual Theme

The report uses a professional business reporting theme with blue-based styling and light backgrounds.

The visual theme emphasizes:

- Consistent page headers.
- Clear separation between KPI cards and analytical visuals.
- Readable chart titles and data labels.
- Appropriate colour contrast.
- Consistent formatting across related visualizations.
- Clear presentation of positive and negative growth where applicable.

Colours are used to support analytical interpretation rather than purely decorative purposes.

## 4. Typography and Layout

Typography and layout are designed to establish a clear visual hierarchy.

The report distinguishes between:

- Page titles.
- KPI titles.
- KPI values.
- Visual titles.
- Axis labels.
- Data labels.
- Table headers and values.

Consistent spacing and alignment help users identify important information and compare related metrics.

## 5. Report Page Organization

The report contains seven pages organized in the following analytical sequence:

1. Executive Overview
2. Customer Intelligence
3. Customer Segmentation
4. Customer Spending Contribution
5. Product Intelligence
6. Time Intelligence
7. Insights and Recommendations

The report progresses from overall business performance to detailed customer, product, and time-based analysis before presenting key findings and business recommendations.

Detailed page objectives, KPIs, visualizations, and business value are documented in 08_Report_Pages.md.

## 6. Slicers and Filtering

The report provides three main filtering options.

| Filter | Applicable Report Pages |
|---|---|
| Country | All six analytical pages |
| Year | Executive Overview, Customer Spending Contribution, and Time Intelligence |
| Product Search | Product Intelligence |

Country slicers are synchronized across the six analytical pages to maintain a consistent geographical reporting context.

Year slicers are synchronized across the three applicable report pages.

Customer Intelligence and Customer Segmentation provide customer analysis across the complete historical analysis period.

The Insights and Recommendations page presents overall project findings and remains independent of interactive slicers.

## 7. Visual Interactions

Visual interactions are configured according to the analytical requirements of each report page.

The interaction design supports:

- Filtering related visualizations when appropriate.
- Maintaining KPI context where necessary.
- Preventing unintended changes to unrelated visuals.
- Supporting detailed customer and product exploration.
- Preserving meaningful analytical comparisons.

On the Customer Spending Contribution page, chart and table selections do not modify other analytical visuals.

This preserves the complete spending distribution and concentration metrics within the selected country and year context.

## 8. KPI Card Design

KPI cards provide a concise summary of important business metrics.

The card design emphasizes:

- Clear metric titles.
- Prominent numerical values.
- Consistent alignment and spacing.
- Appropriate currency and percentage formatting.
- Readable numerical display units.

KPI values respond to applicable filters according to the underlying DAX calculations and configured visual interactions.

## 9. Chart Selection

Visualizations were selected according to the analytical purpose of each report page.

| Chart Type | Analytical Purpose |
|---|---|
| Line Chart | Historical spending trends and cumulative spending contribution. |
| Column Chart | Spending group, decile, month-over-month growth, and quarterly performance comparisons. |
| Bar Chart | Customer, product, country, and segment comparisons. |
| Donut Chart | Customer purchase classifications and RFM segment distributions. |
| Table | Detailed customer, product, monthly spending, and decile-level analysis. |
| KPI Card | Summary of important business performance metrics. |

Chart selection prioritizes readability, comparison, and analytical interpretation.

The month-over-month growth chart uses dark blue for positive growth and red for negative growth to distinguish increases and decreases in monthly gross spending.

## 10. Table Design

Tables provide detailed analytical information where individual values and comparisons are required.

Table design considers:

- Clear column headers.
- Appropriate column widths.
- Consistent numerical formatting.
- Readable text alignment.
- Meaningful sorting.
- Top-N filtering where applicable.
- Alternate row shading.
- Conditional formatting based on analytical requirements.
- Appropriate presentation of detailed analytical results.

The customer spending decile table presents customer counts, gross spending, spending contribution percentages, and cumulative contribution percentages.

### 10.1 Conditional Formatting

Conditional formatting is applied selectively to highlight important values, support comparisons, and improve analytical readability.

| Report Page | Column | Formatting |
|---|---|---|
| Customer Intelligence | Gross Spending | Light blue data bars |
| Customer Intelligence | Customer Type | Conditional font colour |
| Customer Segmentation | Segment | Conditional background colour |
| Customer Segmentation | Lifetime Gross Spending | Light blue data bars |
| Customer Segmentation | RFM Scores | Conditional background colours |
| Customer Spending Contribution | Gross Spending | Light blue data bars |
| Customer Spending Contribution | Cumulative Spending % | Light green data bars |
| Product Intelligence | Gross Spending | Green background colour scale |
| Product Intelligence | Units Sold | Blue background colour scale |
| Product Intelligence | Total Orders | Orange background colour scale |
| Time Intelligence | Gross Spending | Light blue data bars |

### 10.2 Data Bar Configuration

Gross spending data bars use a zero-based minimum and a dynamic maximum based on the highest value within the applicable visual context.

Cumulative spending percentage data bars use a fixed scale from 0% to 100% to represent cumulative spending contribution accurately.

Numerical values remain visible alongside data bars.

Conditional formatting is applied only where it provides meaningful analytical or visual value, avoiding unnecessary formatting and visual clutter.

## 11. Numerical Formatting

Numerical formatting is applied according to the type and purpose of each metric.

| Metric Type | Formatting Approach |
|---|---|
| Monetary Values | British Pounds (GBP) |
| Customer Counts | Whole numbers |
| Order Counts | Whole numbers |
| Stock Code Counts | Whole numbers |
| Transaction Quantities | Whole numbers |
| Average Values | Appropriate decimal precision |
| Contribution Percentages | Percentage formatting |
| Growth Percentages | Percentage formatting |

Abbreviated display units such as K and M are used where appropriate to improve visual readability.

Detailed tables provide greater numerical precision where required.

The Total Sales measure represents gross spending from retained transactions rather than net revenue.

## 12. Analytical Presentation Decisions

Several presentation decisions were implemented to maintain analytical accuracy.

### Customer Segmentation

RFM segment assignments remain based on the original SQL-generated classifications.

Country filtering changes the displayed customer population without recalculating RFM scores.

### Customer Spending Contribution

Customer spending groups and deciles are dynamically recalculated according to the selected country and year.

Empty deciles are excluded from the detailed decile table and cumulative spending chart where applicable.

### Time Intelligence

December 2011 is excluded from the monthly growth chart because it contains incomplete monthly data.

Its recorded gross spending remains available in the monthly comparison table.

Incomplete calendar quarters are excluded from the quarterly spending chart.

### Insights and Recommendations

The final page presents findings and recommendations based on the complete historical analysis period rather than dynamically filtered results.

## 13. User Experience

The report is designed to help users:

- Understand overall business performance quickly.
- Navigate between analytical report pages.
- Explore data using applicable slicers.
- Identify high-value customers and customer segments.
- Understand customer spending concentration.
- Compare product performance.
- Explore historical spending trends.
- Interpret analytical findings and business recommendations.

The design prioritizes meaningful information and clear analytical communication.

## 14. Conclusion

The dashboard combines consistent visual design, structured report organization, interactive filtering, appropriate chart selection, and analytical presentation decisions.

The overall design supports business intelligence reporting by making historical retail transaction analysis accessible, understandable, and useful for informed business decision-making.