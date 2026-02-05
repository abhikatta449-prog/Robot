import openpyxl

class ExcelLibrary:
    def __init__(self):
        self.wb = None
        self.sheet = None
        self.headers = None

    def load_excel(self, path, sheet_name="Sheet1"):
        self.wb = openpyxl.load_workbook(path)
        print(type(self.wb))
        print(self.wb.sheetnames)
        self.sheet = self.wb[sheet_name]
        self.headers = [cell.value for cell in self.sheet[1]]
        print("Headers:", self.headers)

    def get_all_data(self):
        """
        Returns list of dictionaries (row data) with keys as headers.
        """
        data = []
        for row in self.sheet.iter_rows(min_row=2, values_only=True):
            # Unpack row as username, password, expected_result assuming fixed columns
            username, password, expected_result = row
            print(f"Username: {username}, Password: {password}, Expected Result: {expected_result}")

            # Or return as dictionary using headers dynamically:
            row_dict = dict(zip(self.headers, row))
            data.append(row_dict)
        return data
