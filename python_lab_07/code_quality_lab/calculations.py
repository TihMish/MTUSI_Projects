def calculate_average(numbers):
    if not numbers:
        raise ValueError("Список пуст")
    return sum(numbers) / len(numbers)


def find_max(numbers):
    if not numbers:
        raise ValueError("Список пуст")
    top = numbers[0]
    for num in numbers:
        top = max(top, num)
    return top


def find_min(numbers):
    if not numbers:
        raise ValueError("Список пуст")
    low = numbers[0]
    for num in numbers:
        low = min(low, num)
    return low


def count_positive(numbers):
    count = 0
    for num in numbers:
        if num > 0:
            count += 1
    return count


def analyze(numbers):
    return find_min(numbers), find_max(numbers), calculate_average(numbers)
