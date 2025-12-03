from datetime import datetime

def convert_time(input_time):
    try:
        dt = datetime.strptime(input_time, "%Y-%m-%d %H:%M:%S")
        return dt.strftime("%d-%m-%Y %I:%M %p")
    except ValueError:
        return "Invalid format"

# Test
time_value = "2021-08-21 13:26:00"
converted = convert_time(time_value)
print("Original:", time_value)
print("Converted:", converted)
