import pandas as pd, numpy as np
def read(f):return pd.read_excel(f,engine_kwargs={'ignore_workbook_corruption':True} if f.endswith('.xls') else {})
d=read('trade_open.xlsx').set_index(['country','year'])[['trade_open']]
def wide(a):
 a.columns=a.columns.astype(int)
 return a.apply(pd.to_numeric,errors='coerce').rename_axis('country').rename_axis('year',axis=1).stack()
d['fdi']=wide(read('FDI_DATA.xlsx').set_index('COUNTRIES').rename(index={'PHIL':'PHL'}))
d['gpr']=wide(read('GPR_CLEAN.xlsx').set_index('YEAR').T)
codes='ARG BRA CHL CHN COL EGY HUN IND IDN KOR MYS MEX PER PHL POL RUS ZAF THA TUN TUR UKR VNM'.split()
for f,n in [('GDP per country.xls','gdp'),('Inflation Rate.xls','inflation')]:
 a=read(f).iloc[1:23,1:-1].copy();a.index=codes;d[n]=wide(a)
d['logGDP']=np.log(d.pop('gdp')*1000)
v=pd.read_csv('democracy.csv').iloc[:,:4];v.columns=['name','country','year','polyarchy']
d['polyarchy']=v.dropna(subset=["country"]).set_index(['country','year']).polyarchy
g=read('monthly.xls');g=g[g.month.dt.year.between(2004,2024)].set_index('month').filter(regex='^GPRC_');g.columns=g.columns.str[5:]
g=g.groupby(g.index.year)
d['vol']=wide(g.std().T)
print('max mean difference',abs(d.gpr-wide(g.mean().T)).max())
print(d.isna().sum(),d.dropna().describe().T.iloc[:,[0,1,2,3,7]])
print(d[d.vol>.5158])
d.to_csv('panel.csv')
