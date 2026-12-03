import os
import unittest

import app


class ApplicationTests(unittest.TestCase):

    def test_version_is_not_empty(self):
        self.assertTrue(app.get_version())

    def test_version_file_exists(self):
        self.assertTrue(
            os.path.isfile(app.VERSION_FILE)
        )

    def test_default_port_is_valid(self):
        self.assertGreater(app.PORT, 0)
        self.assertLessEqual(app.PORT, 65535)


if __name__ == "__main__":
    unittest.main()
