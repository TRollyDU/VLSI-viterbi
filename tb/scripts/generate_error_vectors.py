"""Encode every 8-bit message, flip every exact-weight 0..3 mask, then decode."""
import argparse
from functools import cache
from itertools import combinations
import json
from math import comb
from pathlib import Path

from generate_oracle import decode as integer_decode, encode

decode = cache(integer_decode)


def error_masks(weight):
    """Each selected position is flipped once; position zero is the LSB."""
    for positions in combinations(range(16), weight):
        yield sum(1 << position for position in positions)


def generate(folder):
    folder = Path(folder)
    folder.mkdir(parents=True, exist_ok=True)
    codebook = [encode(source) for source in range(256)]
    checked_received = set()
    groups = []
    for weight in range(4):
        masks = tuple(error_masks(weight))
        assert len(masks) == comb(16, weight)
        assert len(set(masks)) == len(masks)
        counts = dict(errors=weight, masks_per_source=len(masks), vectors=0,
                      decoded_source_matches=0, decoded_source_mismatches=0)
        input_path = folder / f'input_{weight}errors.txt'
        output_path = folder / f'output_{weight}errors.txt'
        with input_path.open('w', encoding='ascii', newline='\n') as inputs, \
                output_path.open('w', encoding='ascii', newline='\n') as outputs:
            for source, encoded in enumerate(codebook):
                for mask in masks:
                    received = encoded ^ mask
                    assert mask.bit_count() == weight
                    expected, distance, _ = decode(received)
                    # Nearest-codeword check is independent of the trellis model.
                    # Tie priority comes from Viterbi, not ascending source bytes.
                    if received not in checked_received:
                        assert (received ^ codebook[expected]).bit_count() == distance
                        assert distance == min((received ^ code).bit_count() for code in codebook)
                        checked_received.add(received)
                    inputs.write(f'{received:016b}\n')
                    outputs.write(f'{expected:08b}\n')
                    counts['vectors'] += 1
                    key = 'decoded_source_matches' if expected == source else 'decoded_source_mismatches'
                    counts[key] += 1
        assert counts['vectors'] == 256 * comb(16, weight)
        groups.append(counts)
    return dict(source_messages=256, information_bits=8, codeword_bits=16,
                start_state=0, tail_required=False, errors='exact bit-flip weight',
                order='source 0..255; lexicographic combinations of LSB-indexed positions',
                expected='integer Viterbi; ACS tie A; endpoint tie S0/S1/S2/S3',
                unique_received_checked=len(checked_received), groups=groups,
                total_vectors=sum(group['vectors'] for group in groups))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    summary = generate(args.directory)
    text = json.dumps(summary, indent=2) + '\n'
    if args.report:
        args.report.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(text, encoding='utf-8')
    print(text, end='')


if __name__ == '__main__':
    main()
