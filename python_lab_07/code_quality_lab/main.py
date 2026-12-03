from calculations import analyze, calculate_average, count_positive, find_max


def main():
    print("Среднее [10, 20, 30]:", calculate_average([10, 20, 30]))
    print("Максимум [-10, -5, -20]:", find_max([-10, -5, -20]))
    print("Положительных в [-1, 0, 1]:", count_positive([-1, 0, 1]))
    print("Анализ [4, -2, 7, 1]:", analyze([4, -2, 7, 1]))

    assert calculate_average([10, 20, 30]) == 20
    assert find_max([-10, -5, -20]) == -5
    assert count_positive([-1, 0, 1]) == 1
    print("Все проверки assert пройдены")


if __name__ == "__main__":
    main()
