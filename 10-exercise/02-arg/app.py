import getpass, os
print(f"Current user: {getpass.getuser()}")
print(f"Do you really drive a {os.environ['VEHICLE']}?")
