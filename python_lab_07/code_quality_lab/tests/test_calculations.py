import pytest

from calculations import analyze, calculate_average, count_positive, find_max


def test_average_positive():
    assert calculate_average([10, 20, 30]) == 20


def test_average_single():
    assert calculate_average([5]) == 5


def test_average_negative():
    assert calculate_average([-10, 0, 10]) == 0


def test_average_empty_list():
    with pytest.raises(ValueError):
        calculate_average([])


def test_max_positive():
    assert find_max([3, 8, 1]) == 8


def test_max_negative():
    assert find_max([-10, -5, -20]) == -5


def test_count_positive_mixed():
    assert count_positive([-1, 0, 1]) == 1


def test_count_positive_none():
    assert count_positive([-3, -1, 0]) == 0


def test_count_positive_all():
    assert count_positive([2, 4, 6]) == 3


# Задание 14: тесты analyze


def test_analyze_mixed():
    assert analyze([4, -2, 7, 1]) == (-2, 7, 2.5)


def test_analyze_all_negative():
    assert analyze([-5, -1, -9]) == (-9, -1, -5)


def test_analyze_all_positive():
    assert analyze([3, 9, 6]) == (3, 9, 6)


def test_analyze_single():
    assert analyze([42]) == (42, 42, 42)


def test_analyze_floats():
    low, top, avg = analyze([0.1, 0.2, 0.3])
    assert low == 0.1
    assert top == 0.3
    assert avg == pytest.approx(0.2)


def test_analyze_empty_list():
    with pytest.raises(ValueError):
        analyze([])
