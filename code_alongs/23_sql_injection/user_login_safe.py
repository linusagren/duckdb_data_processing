import duckdb
from constants import DB_PATH

username = input("Användarnamn: ") #"alice"
password = input("Lösenord: ") #"supersecret1"

# ';DROP TABLE users;--
# ' OR '1'='1' --

with duckdb.connect(DB_PATH) as conn:
    results = conn.sql("""--sql
        SELECT * 
        FROM users 
        WHERE username = ? 
        AND password = ?
    """, params = [username, password])

    if results:
        print("You have logged in.")
        print("Eat all the ice creams you want!")
    else:
        print("FAILED login")
    print(results)