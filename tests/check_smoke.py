# Reads result.json written by the app's self-test (--smoke) and fails if anything did not work.
import json, sys
r = json.load(open(sys.argv[1] if len(sys.argv) > 1 else 'result.json'))
bad = []
for k in ['player_ok', 'first_frame', 'seek_ok', 'step_ok', 'fullscreen_open', 'play_ok', 'cross_file_seek_ok', 'copy_problem_mixed']:
    if r.get(k) is not True: bad.append(k)
if r.get('cut_pieces') != 2: bad.append('cut_pieces')
if r.get('copy_error') or r.get('exact_error') or r.get('error'): bad.append('export or other error')
if abs(r.get('exact_duration', 0) - r.get('expected_exact_duration', -9)) > 0.3: bad.append('exact_duration')
d = r.get('copy_duration', 0) - r.get('expected_copy_duration', -9)
if not (-0.3 <= d <= 1.5): bad.append('copy_duration')
if not (0.02 <= r.get('step_delta', 0) <= 0.06): bad.append('step_delta')
if not (0 <= r.get('time_at_start', 9) <= 0.1): bad.append('time_at_start')
print('FAILED:', bad) if bad else print('SELF-TEST PASSED')
sys.exit(1 if bad else 0)
