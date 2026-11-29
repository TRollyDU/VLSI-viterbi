"""Independent checks of the eight-file exact-weight error campaign."""
import importlib.util
from pathlib import Path
import unittest
import uuid

SCRIPT = Path(__file__).with_name('generate_error_vectors.py')


class ErrorVectorTests(unittest.TestCase):
    def test_all_source_mask_pairs_and_python_expected_results(self):
        spec = importlib.util.spec_from_file_location('error_vectors', SCRIPT)
        generator = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(generator)
        folder = SCRIPT.resolve().parents[2] / 'experiment/error_vectors_20261129' / ('generator_test_' + uuid.uuid4().hex[:8])
        folder.mkdir(parents=True)
        if folder.is_dir():
            summary = generator.generate(folder)
            expected_counts = [256, 4096, 30720, 143360]
            self.assertEqual(len(list(folder.iterdir())), 8)
            for errors, count in enumerate(expected_counts):
                inputs = (folder / f'input_{errors}errors.txt').read_text().splitlines()
                outputs = (folder / f'output_{errors}errors.txt').read_text().splitlines()
                self.assertEqual(len(inputs), count)
                self.assertEqual(len(outputs), count)
                per_source = count // 256
                for source in range(256):
                    received = inputs[source * per_source:(source + 1) * per_source]
                    encoded = generator.encode(source)
                    self.assertEqual(len(set(received)), per_source)
                    for text in received:
                        self.assertEqual(len(text), 16)
                        self.assertEqual(set(text) - {'0', '1'}, set())
                        self.assertEqual((int(text, 2) ^ encoded).bit_count(), errors)
                for received, answer in zip(inputs, outputs):
                    self.assertEqual(len(answer), 8)
                    self.assertEqual(int(answer, 2), generator.decode(int(received, 2))[0])
                self.assertEqual(summary['groups'][errors]['vectors'], count)
            self.assertEqual(summary['total_vectors'], 178432)


if __name__ == '__main__':
    unittest.main()
