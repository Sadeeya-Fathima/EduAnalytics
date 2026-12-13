"""Sprint 10 R10-09: finite, non-negative optional study hours."""
from io import BytesIO

import pytest

from app.datasets.routes import _validate_csv


@pytest.mark.parametrize("value, accepted", [
    ("", True), ("0", True), ("2.5", True),
    ("-1", False), ("NaN", False), ("Infinity", False),
    ("-Infinity", False), ("inf", False), ("1e309", False),
    ("abc", False),
])
def test_studytime_requires_finite_non_negative_hours(value, accepted):
    metadata = {
        "grade_scale_max": 100,
        "columns": [
            ("Student Name *", "student_name"),
            ("Final Exam *", "g3"),
            ("Study Time", "studytime"),
            ("Absences", "absences"),
        ],
    }
    content = (
        "Student Name *,Final Exam *,Study Time,Absences\n"
        f"Student 001,75,{value},2\n"
    ).encode("utf-8")
    rows, errors = _validate_csv(BytesIO(content), metadata)
    assert len(rows) == 1
    assert (not errors) == accepted
    assert ("studytime" not in rows[0]["_invalid_fields"]) == accepted
    if accepted:
        assert rows[0]["studytime"] == (float(value) if value else "")
    else:
        assert any("non-negative number of hours per week" in e for e in errors)
