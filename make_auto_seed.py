import random
from datetime import date, timedelta

random.seed(42)

cities = ["Ahmedabad", "Surat", "Vadodara", "Rajkot"]

driver_cities = (
    ["Ahmedabad"] * 8 +
    ["Surat"] * 8 +
    ["Vadodara"] * 7 +
    ["Rajkot"] * 7
)

drivers = []

for i in range(1, 31):
    drivers.append({
        "driver_id": i,
        "driver_name": f"Driver_{i:02d}",
        "city": driver_cities[i - 1]
    })

trips = []

start_date = date(2026, 1, 1)

for i in range(1, 901):

    driver_id = random.randint(1, 30)
    distance = random.randint(1, 25)

    trip_date = start_date + timedelta(days=(i - 1) % 90)

    fare = 30 + 14 * distance

    trips.append({
        "trip_id": i,
        "driver_id": driver_id,
        "trip_date": trip_date,
        "distance_km": distance,
        "fare_inr": fare
    })

with open("auto_seed.sql", "w") as file:

    file.write("CREATE DATABASE IF NOT EXISTS auto_db;\n")
    file.write("USE auto_db;\n\n")

    file.write("""
CREATE TABLE drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE trips (
    trip_id INT PRIMARY KEY,
    driver_id INT,
    trip_date DATE,
    distance_km INT,
    fare_inr INT,
    FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);

""")

    for driver in drivers:
        file.write(
            f"INSERT INTO drivers VALUES "
            f"({driver['driver_id']}, "
            f"'{driver['driver_name']}', "
            f"'{driver['city']}');\n"
        )

    file.write("\n")

    for trip in trips:
        file.write(
            f"INSERT INTO trips VALUES "
            f"({trip['trip_id']}, "
            f"{trip['driver_id']}, "
            f"'{trip['trip_date']}', "
            f"{trip['distance_km']}, "
            f"{trip['fare_inr']});\n"
        )

print("SQL file created successfully!")
print("Total Drivers:", len(drivers))
print("Total Trips:", len(trips))
