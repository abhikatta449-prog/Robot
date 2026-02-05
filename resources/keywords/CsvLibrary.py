import csv

class CsvLibrary:
    """Custom library to read CSV data for Robot Framework"""

    def __init__(self):
        self.data = []

    def read_csv_file(self, file_path: str):
        """Reads a CSV file and stores rows in memory"""
        self.data = []
        with open(file_path, newline='', encoding='utf-8') as csvfile:
            reader = csv.DictReader(csvfile)
            for row in reader:
                self.data.append(row)
        return len(self.data)

    def get_row(self, index: int):
        """Returns a row as a dictionary"""
        if not self.data:
            raise ValueError("CSV data is empty. Please call Read CSV File first.")
        if index < 0 or index >= len(self.data):
            raise IndexError("Row index out of range")
        return self.data[index]

    def get_value(self, index: int, column: str):
        """Returns a single cell value from the CSV"""
        row = self.get_row(index)
        if column not in row:
            raise ValueError(f"Column '{column}' not found in CSV")
        return row[column]
