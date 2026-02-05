import openpyxl

path ="C:\\Users\\Abhilsh\\Downloads\\robot_ddt_datadriver\\testdata\\Testdata.xlsx"

wb = openpyxl.load_workbook(path)

sh1= wb['Sheet1']
maxcol=sh1.max_column
maxrow=sh1.max_row

print(maxcol)
print(maxrow)

for i in range(1,maxcol+1):
    for j in range(1,maxrow+1):
      cell_obj=sh1.cell(row=j,column=i)
      print(cell_obj.value, end="\t")
    print()

