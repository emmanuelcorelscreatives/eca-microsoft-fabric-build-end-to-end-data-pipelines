from pathlib import Path
import shutil
import tempfile
import sqlite3
import unittest

from check_retail import INPUTS, PRACTICE, build_reports, differences, route_batch, run


class SourceToReportTests(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.addCleanup(self.db.close)

    def test_b001_all_report_rows(self):
        clean = run()[0]
        self.assertEqual((clean["status"], clean["source_lines"], clean["valid_lines"],
                          clean["rejected_lines"]), ("eligible", 3, 3, []))
        self.assertEqual(clean["reports_in_cents"], {
            "gold_daily_sales": [("2026-10-20", 3, 2, 4, 4550)],
            "gold_product_performance": [("2026-10-20", "P10", 2, 2, 3, 3750),
                                         ("2026-10-20", "P20", 1, 1, 1, 800)],
            "gold_store_performance": [("2026-10-20", "S01", 2, 1, 3, 3300),
                                        ("2026-10-20", "S02", 1, 1, 1, 1250)],
        })

    def test_b002_all_occurrences_and_reasons(self):
        defective = run()[1]
        self.assertEqual((defective["status"], defective["source_lines"], defective["valid_lines"]),
                         ("quality_blocked", 4, 0))
        rejected = defective["rejected_lines"]
        self.assertEqual([(r["line_id"], r["reasons"]) for r in rejected], [
            ("L2001", ["duplicate_line_id"]), ("L2002", ["unknown_product"]),
            ("L2003", ["invalid_order_date", "invalid_quantity"]), ("L2001", ["duplicate_line_id"]),
        ])
        self.assertEqual(len({r["source_line_key"] for r in rejected}), 4)
        self.assertNotIn("reports_in_cents", defective)

    def test_b003_missing_is_not_zero_sales(self):
        self.assertEqual(run()[2], {"batch": "B003", "status": "incomplete",
                                    "missing": ["B003/order_lines.csv"]})

    def test_blocked_batches_cannot_build_reports(self):
        for name in ("B002", "B003"):
            with self.subTest(name=name), self.assertRaisesRegex(ValueError, "Do not build"):
                build_reports(self.db, route_batch(INPUTS, name))
        self.assertEqual(self.db.execute("PRAGMA database_list").fetchall(), [(0, "main", "")])

    def test_source_mutations_fail_closed(self):
        cases = [
            ("order_lines.csv", "L1002,O1001,P20,1,8.00", "L1002,O1001,P20,1,NaN", "invalid_unit_price"),
            ("orders.csv", "2026-10-20,S01", "2026-13-20,S01", "invalid_order_date"),
            ("order_lines.csv", "P20,1,8.00", "P99,1,8.00", "unknown_product"),
        ]
        for filename, old, new, reason in cases:
            with self.subTest(reason=reason), tempfile.TemporaryDirectory(prefix="fabric-offline-") as tmp:
                root = Path(tmp) / "inputs"
                shutil.copytree(INPUTS, root)
                target = root / "B001" / filename
                text = target.read_text()
                self.assertIn(old, text)
                target.write_text(text.replace(old, new))
                batch = route_batch(root, "B001")
                self.assertEqual(batch["status"], "quality_blocked")
                self.assertTrue(any(reason in r["reasons"] for r in batch["rejected"]))
                with self.assertRaises(ValueError):
                    build_reports(self.db, batch)

    def test_duplicate_reference_is_not_silently_collapsed(self):
        with tempfile.TemporaryDirectory(prefix="fabric-offline-") as tmp:
            root = Path(tmp) / "inputs"
            shutil.copytree(INPUTS, root)
            target = root / "B001/products.csv"
            target.write_text(target.read_text() + "P10,Duplicate,Stationery\n")
            with self.assertRaisesRegex(ValueError, "duplicate product_id"):
                route_batch(root, "B001")

    def test_writer_excludes_cancelled_line_from_all_three_reports(self):
        source = route_batch(INPUTS, "B001")
        source["valid"].append(("test-cancelled", "2026-10-20", "T1", "P10", "S01", 1, 10000, "Cancelled"))
        build_reports(self.db, source)
        self.assertEqual(self.db.execute("SELECT SUM(net_amount) FROM dbo.validated_order_lines").fetchone(),
                         (14550,))
        results = self.db.execute((PRACTICE / "compare-lesson44-schema.sql").read_text()).fetchall()
        self.assertEqual([amount for _, _, amount in results], [4550] * 4)
        self.assertEqual(differences(self.db), [])

    def test_offsetting_changes_pass_totals_but_fail_grains(self):
        build_reports(self.db, route_batch(INPUTS, "B001"))
        totals = (PRACTICE / "compare-lesson44-schema.sql").read_text()
        before = self.db.execute(totals).fetchall()
        self.db.execute("""UPDATE dbo.gold_product_performance
                           SET net_sales = net_sales + CASE product_id WHEN 'P10' THEN 100 ELSE -100 END""")
        self.assertEqual(self.db.execute(totals).fetchall(), before)
        anomalies = differences(self.db)
        self.assertEqual(len(anomalies), 4)
        self.assertEqual({(row[0], row[2]) for row in anomalies}, {("product", "P10"), ("product", "P20")})

    def test_duplicate_identical_gold_signature_is_detected(self):
        build_reports(self.db, route_batch(INPUTS, "B001"))
        self.db.execute("""INSERT INTO dbo.gold_store_performance
                           SELECT * FROM dbo.gold_store_performance WHERE store_id = 'S02'""")
        self.assertEqual(differences(self.db), [("store", "2026-10-20", "S02", 1, 1, 1, 1250, 1, 2)])

    def test_wrong_distinct_count_is_detected(self):
        build_reports(self.db, route_batch(INPUTS, "B001"))
        self.db.execute("UPDATE dbo.gold_daily_sales SET orders = order_lines")
        self.assertEqual({(row[4], row[-2], row[-1]) for row in differences(self.db)}, {(2, 1, 0), (3, 0, 1)})


if __name__ == "__main__":
    unittest.main()
