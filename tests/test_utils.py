from src.utils import greet_intern


def test_greet_intern():
    result = greet_intern("Nishant")
    assert result == "Welcome to Cynaris, Nishant!"
