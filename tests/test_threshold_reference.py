import unittest

from software_reference.threshold_reference import flag_dark_pixels


class ThresholdReferenceTests(unittest.TestCase):
    def test_dark_pixel_flags_and_count(self):
        flags, count = flag_dark_pixels([150, 50, 99, 100, 200], 100)
        self.assertEqual(flags, [False, True, True, False, False])
        self.assertEqual(count, 2)

    def test_threshold_must_be_8_bit(self):
        with self.assertRaises(ValueError):
            flag_dark_pixels([1, 2], 256)

    def test_pixels_must_be_8_bit_integers(self):
        with self.assertRaises(ValueError):
            flag_dark_pixels([0, 256], 100)


if __name__ == "__main__":
    unittest.main()
