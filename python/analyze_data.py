"""Reproducible analysis of the supplied Excel file; not Tableau output."""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt
ROOT=Path(__file__).resolve().parents[1]
df=pd.read_excel(ROOT/'data/LittleLemon_data.xlsx',sheet_name='Orders')
df.columns=df.columns.str.strip()
df['Year']=pd.to_datetime(df['Order Date']).dt.year
df['Calculated Profit']=df['Sales']-df['Cost']-df['Delivery Cost']
reports={
 'customer_sales':df.groupby('Customer Name')['Sales'].sum().nlargest(10),
 'annual_sales':df.groupby('Year')['Sales'].sum(),
 'cuisine_sales':df.groupby('Cuisine Name')['Sales'].sum().sort_values(),
 'annual_profit':df.groupby('Year')['Calculated Profit'].sum()}
for name,series in reports.items():
    fig,ax=plt.subplots(figsize=(10,5))
    series.plot(kind='barh' if name in ('customer_sales','cuisine_sales') else 'bar',ax=ax)
    ax.set_title(name.replace('_',' ').title()); ax.set_xlabel('Amount' if name in ('customer_sales','cuisine_sales') else 'Year');ax.grid(axis='both',alpha=.2)
    fig.tight_layout();fig.savefig(ROOT/'images'/f'{name}.png',dpi=150);plt.close(fig)
summary=f'# Dataset analysis (Python)\n\nRows: {len(df):,}\n\nTotal sales: {df.Sales.sum():,.2f}\n\nTotal quantity: {df.Quantity.sum():,.0f}\n\nCalculated profit: {df["Calculated Profit"].sum():,.2f}\n\nProfit is defined here as Sales minus Cost minus Delivery Cost; confirm this assumption with the course. Currency not specified in the source.\n'
for name,series in reports.items():
    summary+=f'\n## {name.replace("_"," ").title()}\n\n'+ '\n'.join(f'- {k}: {v:,.2f}' for k,v in series.items())+'\n'
(ROOT/'tableau'/'analysis_results.md').write_text(summary,encoding='utf-8')
print(summary[:350])
