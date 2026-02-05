import json
class JsonLibrary:
    def get_value_from_json_file(self, file_path, key):
        with open(file_path, 'r') as file:
            data = json.load(file)
        return data[key]

    def get_nested_value_from_json_file(self, file_path):
        with open(file_path, 'r') as file:
            data = json.load(file)
        return data["address"]["city"]