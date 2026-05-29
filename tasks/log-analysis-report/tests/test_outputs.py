import pathlib


def test_report_exists():
    report_path = pathlib.Path("/app/output/report.txt")
    assert report_path.exists(), "report.txt was not created"


def _read_report():
    report_path = pathlib.Path("/app/output/report.txt")
    return report_path.read_text(encoding="utf-8").strip().splitlines()


def test_report_counts():
    lines = _read_report()
    assert "ERROR_COUNT=3" in lines
    assert "WARNING_COUNT=2" in lines


def test_report_ips():
    lines = _read_report()
    assert "UNIQUE_IPS=192.168.1.1,192.168.1.2,192.168.1.3,192.168.1.4" in lines
