"""Reference-model validation for Swynex Task 01.
Run: python validation/validate_logic.py
This checks the truth-table rule and required input constraints.
"""
def controller(reset, enable, input_a, input_b):
    values = {"reset": reset, "enable": enable, "input_a": input_a, "input_b": input_b}
    for name, value in values.items():
        if value is None:
            raise ValueError(f"{name} is missing")
        if value not in (0, 1):
            raise ValueError(f"{name}={value} is not binary")
    return int((reset == 0) and (enable == 1) and (input_a == 1) and (input_b == 1))

tests = [
    ("V01 normal", lambda: controller(0, 1, 1, 1), 1),
    ("V02 missing input", lambda: controller(0, 1, 1, None), "REJECT"),
    ("V03 invalid binary", lambda: controller(0, 1, 2, 1), "REJECT"),
]
failed = False
for name, fn, expected in tests:
    try:
        observed = fn()
        actual = observed
    except ValueError as e:
        actual = "REJECT"
        print(f"{name}: {e}")
    status = "PASS" if actual == expected else "FAIL"
    print(f"{name}: expected={expected}, observed={actual}, {status}")
    failed |= status != "PASS"

if failed:
    raise SystemExit(1)
print("Validation summary: 3/3 tests passed.")
