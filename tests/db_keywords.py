# db_keywords.py
import pymysql

def connect_mysql(db_name, user, password, host, port):
    port = int(port)  # ensure integer
    conn = pymysql.connect(db=db_name, user=user, passwd=password, host=host, port=port)
    return conn
# Run query
def run_query(conn, query):
    with conn.cursor() as cursor:
        cursor.execute(query)
        result = cursor.fetchall()
    return result

# Disconnect
def disconnect_mysql(conn):
    conn.close()
