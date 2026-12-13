# Tableau workbook — remaining manual steps
The Python charts in images/ are real dataset-derived charts, NOT Tableau screenshots or a Tableau workbook.
1. Open Tableau Desktop, Connect > Microsoft Excel > data/LittleLemon_data.xlsx. Select Orders.
2. Customer Sales: Customer Name on Rows, SUM(Sales) on Columns, descending sort; Top 10 filter by SUM(Sales).
3. Annual Profit: create calculated field `SUM([Sales])-SUM([ Cost])-SUM([Delivery Cost])` (use the actual Cost field name displayed by Tableau). YEAR(Order Date) on Columns; calculated profit on Rows. Confirm the course's profit formula before use.
4. Sales Bubble Chart: select Cuisine Name and SUM(Sales); Show Me > packed bubbles. Add labels.
5. Cuisine Sales: Cuisine Name on Rows, SUM(Sales) on Columns; add Year filter.
6. Create dashboard; drag the worksheets onto it, show filters, apply relevant filters to worksheets.
7. Save As tableau/LittleLemonAnalysis.twbx (packaged workbook). Export dashboard PNG into images/.
8. To demonstrate the separate MySQL connection in Tableau Desktop, Connect > MySQL, localhost, credentials, LittleLemonDB; select Orders and join Menus on MenuID. Create a small quantity/cuisine view and save. MySQL driver may be required. Tableau Public may not support this live connector.
