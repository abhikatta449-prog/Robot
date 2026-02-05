from datetime import datetime, timedelta

class DateLibrary:
    def get_future_date(self, days):
        future_date = datetime.now() + timedelta(days=int(days))
        return future_date.strftime("%Y-%m-%d")
