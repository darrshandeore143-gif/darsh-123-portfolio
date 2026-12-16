"""Sample application logic exercised by both CI pipelines."""


def add(a, b):
    return a + b


def subtract(a, b):
    return a - b


def multiply(a, b):
    return a * b


def divide(a, b):
    if b == 0:
        raise ValueError("division by zero")
    return a / b


if __name__ == "__main__":
    print("calculator service module OK")
