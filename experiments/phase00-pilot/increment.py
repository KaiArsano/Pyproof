def increment(x):
    if type(x) is int:
        return x + 1
    else:
        raise TypeError("increment expects an int")
