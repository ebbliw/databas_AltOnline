
import mimerpy
import getpass
from sshtunnel import SSHTunnel

group_name = "ht26_2_1dl305_group_10"
group_password = "pasSWd_10"

def program_1(mydb):
	mycursor = mydb.cursor()
	dept_id = input("Enter department id")

	mycursor.execute(
		"SELECT dept_id, title FROM department WHERE child_of = ?",
		(int(dept_id))
	)
	if not mycursor.fetchall():
		mycursor.execute(
			"SELECT p.product_id, p.title, (p.price_without_tax * (100 - p.discount))/100 * (1 + VAT) AS retail_price FROM product p " \
			"INNER JOIN leaf_dept_contains_product ldp ON p.product_id = ldp.product_id WHERE ldp.dept_id = ?",
			(int(dept_id))
		)
	for x in mycursor:
		print(x)
	mycursor.close()

def program_2(mydb):
	mycursor = mydb.cursor()
	product_id = input("Enter product id")

	#get product id
	#show current discount
	#allow user to change it
	mycursor.execute(
		"SELECT discount FROM product WHERE product_id = ?",
		(int(product_id))
	)

	print("current discount is: " + str(mycursor.fetchone()[0]))

	new_discount = -1
	firstloop = True
	while new_discount < 0 or new_discount > 100:	
		if firstloop:
			firstloop = False
		else:
			print("invalid input must be between 0 - 100")
		new_discount = input("Enter new discount: ")
		if not new_discount.isdigit():
			new_discount = -1
		else:
			new_discount = int(new_discount)

	mycursor.execute(
		"UPDATE product SET discount = ? WHERE product_id = ?",
		(new_discount, int(product_id))
	)

	mycursor.close()

def db_connect():
	mydb = mimerpy.connect(
		dsn="DBIP22024",
		user=group_name,
		password=group_password
	)
	program_2(mydb)
	program_1(mydb)

	mydb.close()

if __name__ == '__main__':
	ssh_username = input("Enter your Studium username: ")
	ssh_password = getpass.getpass("Enter your Studium password A: ")


# 	Create a Python program which connects to the database, asks the user for a department ID (i.e., the
# value of the primary key) and lists all its products (outputting the ID, the title and the retail price after the
# discount) if the given department is a leaf department, otherwise lists all its child departments (outputting
# the ID and the title).

	
	tunnel = SSHTunnel(ssh_username, ssh_password, 'groucho.it.uu.se', 22)
	tunnel.start(local_host='127.0.0.1', local_port=13600, remote_host='127.0.0.1', remote_port=1360)
	db_connect()






	

	# Now the tunnel is ready, connect to DB

	# Stop the tunnel
	tunnel.stop()
