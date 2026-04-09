def convert_minutes(total_minutes):
    """
    Convert total minutes into hours and minutes format.
    Examples:
    - 130 minutes -> '2 hrs 10 minutes'
    - 60 minutes -> '1 hr 0 minutes'
    - 45 minutes -> '45 minutes'
    - 0 minutes -> '0 minutes'
    """
    if total_minutes < 0:
        return "Invalid input: minutes cannot be negative"
    
    hours = total_minutes // 60
    minutes = total_minutes % 60
    
    if hours == 0:
        return f"{minutes} minutes"
    elif hours == 1:
        return f"{hours} hr {minutes} minutes"
    else:
        return f"{hours} hrs {minutes} minutes"

# Example usage
if __name__ == "__main__":
    # Test cases
    print(convert_minutes(130))  # Output: 2 hrs 10 minutes
    print(convert_minutes(60))   # Output: 1 hr 0 minutes
    print(convert_minutes(45))   # Output: 45 minutes
    print(convert_minutes(0))    # Output: 0 minutes