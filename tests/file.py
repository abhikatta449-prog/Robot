import openpyxl

# Create a new Excel workbook
wb = openpyxl.Workbook()
ws = wb.active
ws.title = "LoginData"

# Add headers
ws.append(["username", "password"])

# Add sample login data
ws.append(["student", "Password123"])
ws.append(["student", "wrongpass"])
ws.append(["wronguser", "Password123"])
ws.append(["wronguser", "wrongpass"])

# Save the Excel file
file_path = "C:/Users/Abhilsh/Downloads/user_credentials.xlsx"
wb.save(file_path)
print(f"Excel file created at {file_path}")
