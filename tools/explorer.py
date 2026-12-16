"""Build a standalone, offline viewer for strategy.txt."""
import argparse
from pathlib import Path
from preflight import check

tools = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('output', nargs='?', type=Path, default=tools.parent / 'explore.html')
out = parser.parse_args().output
check()
template = (tools / 'explorer.html.in').read_text(encoding='utf-8')
assert template.count('@@CERT@@') == 1
out.write_text(template.replace('@@CERT@@', (tools.parent / 'strategy.txt').read_text('ascii')), encoding='utf-8')
print('Wrote', out)
