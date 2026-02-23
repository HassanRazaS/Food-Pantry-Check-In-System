#####################################
###
### Hassan Shah | CS-270
### 
### PantryApp Web Server
###
#####################################

from flask import Flask, jsonify, request       # Imprting libraries that help flask
from flask_cors import CORS
import psycopg2                                 # library for postgress connection
import os

from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)
CORS(app)

conn = psycopg2.connect(                                # goes to the .env file and then connects to db using those values
    dbname= os.environ['DBNAME'],
    user= os.environ['DBUSER'],
    password= os.environ['DBPWD'],
    host= os.environ['DBHOST'],
    port= os.environ['DBPORT'],
)

cur = conn.cursor()                                     # initializes a cursor, which corresponds to a specific point in the database and makes queries in the database

@app.route('/')                                         # main route of the webserver
def index():
    return 'This is the main page for pantryapp web server'

@app.route('/resetdb')                                  # this is the reset db route
def reset():

    sql = 'DROP TABLE IF EXISTS public."loginDetails";'
    cur.execute(sql)                                    # These DROP Tables, delete the current tables if they exist
    sql = 'DROP TABLE IF EXISTS public."user";'
    cur.execute(sql)
    sql = 'CREATE TABLE public."user" (id SERIAL PRIMARY KEY, login VARCHAR(255), employee INT);'
    cur.execute(sql)                                                                                            # Then creates new tables for the database, rest of the data in the database stays the same
    sql = 'CREATE TABLE public."loginDetails" (id SERIAL PRIMARY KEY, username VARCHAR(255), password VARCHAR(255), userid INT, date TIMESTAMP);'
    cur.execute(sql)

    conn.commit()

    return 'Reset Successful'

#the user's login is being sent via post, in json
@app.route('/login', methods=['POST'])
def login():

    json = request.get_json()                       # Initializing JSON request
    user = json['user']
    psd = json['psd']                                  # These vales are passed in the server

    # First, check if this user already exists
    sql = 'select "id" from public."user" where "login"=%s;'
    cur.execute(sql, (user,))
    print('returned ' + str(cur.rowcount) + ' rows')                    # Some console printouts to hekp the coder to debug
    if cur.rowcount == 0:
        print('adding ' + user)
        cur.execute('insert into public."user" (login) values (%s);', (user,))                      # If the user is not present in the database, the user is added to the database via his username
        print('adding ' + str(cur.rowcount) + ' user')                                              # User is also assigned a unique if that can be used anywhere
        conn.commit()
        print('re-executing ' + sql)
        cur.execute(sql, (user,))
    res = cur.fetchone()
    userid = res[0]
    print(res[0])
    # # Now, add the login information
    # Note, CURRENT_TIMESTAMP is built into MySQL to get the current time
    sql = 'insert into public."loginDetails" ("userid","username","password","date") values (%s,%s,%s, CURRENT_TIMESTAMP);' # loginDetails is all the login activity that happens in the app, each time anyone logs in, userid, username, and password of that person are inserted and the timestamp is also inserted
    cur.execute(sql, (userid,user,psd))

    conn.commit()

    # # Finally, get the user's login count and the total login count
    sql = 'select count(*) as logins from public."loginDetails" where userid=%s'
    cur.execute(sql, (userid,))
    res = cur.fetchone()
    usercount = res[0]
    print(usercount)
    sql = 'select "password" from public."loginDetails" where userid=%s'          # fetches the password of the user who logged in, from the database to initiate a comparasion
    cur.execute(sql, (userid,))
    _passwordinDB = cur.fetchone()
    passwordinDB = _passwordinDB[0]
    print(passwordinDB)

    sql = 'select "employee" from "public"."user" where "user"."id"=%s;'          # this checks if the user logs in is a employee or not 
    cur.execute(sql, (userid,))
    _employee = cur.fetchone()
    employee = _employee[0]
    print('Is Employee?')
    print(employee)

    # returns the jsonified username, password, usercount, and is Employee
    return jsonify({'user': user, 'user count': usercount, 'psd': passwordinDB, 'employee': employee})        

if __name__ == '__main__':      # runs the server app in debug mode
    app.run(debug=True)
