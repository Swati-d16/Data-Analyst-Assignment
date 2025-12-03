def convert_minutes(minutes):
    hours = minutes // 60
    mins = minutes % 60

    if hours > 1:
        hour_str = f"{hours} hrs"
    else:
        hour_str = f"{hours} hr"

    if mins > 1:
        min_str = f"{mins} minutes"
    else:
        min_str = f"{mins} minute"

    return f"{hour_str} {min_str}"


# Test examples
print(convert_minutes(130))   # 2 hrs 10 minutes
print(convert_minutes(110))   # 1 hr 50 minutes
print(convert_minutes(68))    # 1 hr 8 minutes
