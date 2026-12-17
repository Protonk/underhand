'use strict';

const $ = id => document.getElementById(id);
const calendars = [[[2, 2], [1, 3]], [[2, 4], [3, 3]], [[4, 2], [1, 5]]];
const limit = Number($('depth').max);
let same = location.hash === '#twins', reset = false, streets;

// Send a letter down the street for half the trip. Each ordered pair
// arriving at a house gives one round trip, reversing the second leg.
function count(bits) {
  let v = [1n, ...bits.map(() => 0n)];
  const out = [1n];
  for (let step = 1; step <= bits.length; step++) {
    const next = v.map(() => 0n);
    bits.forEach((bit, i) => {
      const lanes = BigInt(1 + bit);
      next[i + 1] += lanes * v[i];
      next[i] += lanes * v[i + 1];
    });
    v = next;
    out.push(v.reduce((s, x) => s + x * x, 0n));
  }
  return out;
}

// One opening block, followed by a fixed two-group block forever.
// Each repeated block supplies an even number of doubles. Its outgoing
// report equals the incoming one, or is fixed in the reset experiment.
function street(index) {
  const sizes = same ? [2, 2] : calendars[Number($('calendar').value)][index];
  const block = sizes[0] + sizes[1] + 4;
  const bits = [], marks = [], slips = [], answers = [];
  let b = 0;
  for (let i = 0; i < 6; i++) {
    const group = Array(sizes[i % 2]).fill(same ? index : 1);
    if (i === 0) {
      if (same) group.splice(0, 2, 0, 1);
      else group[0] = Number($('first').value);
    }
    const slip = group.reduce((r, x) => r * (x ? 4 : 1) % 5, 1);
    b = (reset && !same ? 0 : b) ^ Number(slip === 4);
    slips.push(slip);
    answers.push(b);
    bits.push(...group, b, b);
    marks.push(...group.map(() => 0), 1, 2);
  }
  // If the repeated block contains a single, every run occurs in
  // the opening followed by at most two copies of the block.
  let longest = 0, run = 0;
  for (const bit of bits) {
    run = bit ? run + 1 : 0;
    longest = Math.max(longest, run);
  }
  if (bits.slice(block, 2 * block).every(Boolean)) longest = Infinity;
  const visible = bits.slice(0, limit);
  return {sizes, bits: visible, marks, longest, counts: count(visible),
          slips: slips.slice(0, 4), answers: answers.slice(0, 4)};
}

const fmt = n => n.toLocaleString('en-US');
function paint(s, id, n) {
  const track = $(id);
  const width = track.clientWidth;
  const dx = (width - 18) / limit;
  const x = i => 9 + dx * i;
  const size = Math.min(dx * 0.77, 15);
  const arc = Math.min(dx * 0.48, 13);
  let drawing = '';
  s.bits.forEach((b, i) => {
    const pos = x(i);
    const path = b ? 'M' + pos + ' 32 q' + dx / 2 + ' -' + 2 * arc + ' ' + dx + ' 0 q-' + dx / 2 + ' ' + 2 * arc + ' -' + dx + ' 0'
                   : 'M' + pos + ' 32 h' + dx;
    drawing += '<g class="' + (s.marks[i] ? 'answer' : 'supply') + '">' +
      '<path d="' + path + '" fill="none" stroke="currentColor" stroke-width="2"/>' +
      '<text x="' + x(i + .5) + '" y="65" text-anchor="middle" font-size="' + size + '" fill="currentColor">' + b + '</text>';
    if (s.marks[i] === 1) {
      const bracket = i === limit - 1 ? (dx + 4) : (2 * dx - 4) + ' v-3';
      drawing += '<path d="M' + (pos + 2) + ' 69 v3 h' + bracket + '" fill="none" stroke="currentColor"/>';
    }
    drawing += '</g>';
  });
  for (let j = 0; j <= limit; j++) {
    drawing += '<circle cx="' + x(j) + '" cy="32" r="3" fill="#fff9e8"/>';
  }
  drawing += '<path d="M' + x(n) + ' 7 V76" stroke="#acf1cf" stroke-width="2"/>' +
    '<circle cx="' + x(n) + '" cy="32" r="6" fill="#112f2d" stroke="#acf1cf" stroke-width="3"/>';
  const bounded = Number.isFinite(s.longest);
  const word = s.bits.map((b, i) => (s.marks[i] === 1 ? ' (' : '') + b + (s.marks[i] === 2 ? ') ' : s.marks[i] && i === limit - 1 ? '…)' : '')).join('');
  track.innerHTML = '<div class="trackTitle"><h3>' + id.toUpperCase() + ' · Groups of ' + s.sizes.join(' and ') +
    '</h3><span class="verdict' + (bounded ? '' : ' zero') + '">' + (bounded ? 'Positive gap' : 'No gap') + '</span></div>' +
    '<svg role="img" aria-label="First widths, with Dido’s reports in parentheses. ' + word + '. Reach ' + n +
    '." class="map" style="font-family:var(--mono)" viewBox="0 0 ' + width + ' 82">' + drawing + '</svg>' +
    '<div class="live"><span>Longest run · ' + (bounded ? s.longest : 'unbounded') +
    '</span><strong>' + fmt(s.counts[n]) + (n === 0 ? ' at start' : ' back') + '</strong></div>';
  track.querySelector('svg').onclick = event => {
    setDepth(Math.round((event.clientX - event.currentTarget.getBoundingClientRect().left - 9) / dx));
  };
}

function setDepth(n) {
  $('depth').value = n;
  n = Number($('depth').value);
  $('prev').disabled = !n;
  $('next').disabled = n === limit;
  $('steps').textContent = 2 * n + ' moves';
  paint(streets[0], 'a', n);
  paint(streets[1], 'b', n);
  const [a, b] = streets;
  const first = 1 + a.bits.findIndex((bit, i) => bit !== b.bits[i]);
  const difference = a.counts[first] - b.counts[first];
  const more = difference > 0n ? 'A' : 'B';
  let reading;
  if (n < first) {
    reading = 'The office has the same count on both streets. At ' + 2 * first +
      ' moves a letter can just reach house ' + first + ' and get home. Try it.';
  } else {
    reading = 'The first difference comes at ' + 2 * first + ' moves. At that count, street ' + more + ' brings back ' +
      fmt(difference < 0n ? -difference : difference) + ' extra letters. Each went straight to house ' +
      first + ' and straight home.';
  }
  $('reading').textContent = reading;
}

function prepare() {
  $('switches').hidden = same;
  for (const [id, on] of Object.entries({compare: !same, same, cumulative: !reset, reset})) {
    $(id).setAttribute('aria-pressed', String(on));
  }
  streets = [street(0), street(1)];
  const allDouble = $('first').value === '1';
  $('premise').textContent = same
    ? 'Both begin with 01. After that, A supplies only singles and B only doubles. Dido counts from the office. Her receipts and every report agree forever.'
    : (allDouble ? 'Supply only doubles. ' : 'Supply one single and then doubles forever. ') +
      'Repeat the two group sizes. ' + (reset ? 'Dido counts doubles just in the new group.' : 'Dido counts every double from the office.');
  $('receipts').innerHTML = streets.map((s, i) =>
    '<tr><th scope="row">' + (i ? 'B' : 'A') + '</th><td>' + s.slips.join(' ') +
    '</td><td>' + s.answers.map(b => b ? '11' : '00').join(' ') + '</td></tr>').join('');
  $('explainTitle').textContent = same ? 'Where did the difference go?' : 'Why write twice?';
  $('explain').textContent = same
    ? 'The group 00 sends one letter back. The group 11 sends sixteen. Both leave remainder one. Dido keeps writing doubles, even when the road that delivered her receipt was single all the way.'
    : 'Both copies must tell the truth when we count the copies too. Two doubles leave the parity alone. With just one place to write, sometimes either answer would do and sometimes neither would.';
  setDepth(Number($('depth').value));
}
$('compare').onclick = () => { same = false; prepare(); };
$('same').onclick = () => { same = true; $('depth').value = 4; prepare(); };
$('cumulative').onclick = () => { reset = false; prepare(); };
$('reset').onclick = () => { reset = true; prepare(); };
$('calendar').onchange = $('first').onchange = prepare;
$('prev').onclick = () => setDepth(Number($('depth').value) - 1);
$('next').onclick = () => setDepth(Number($('depth').value) + 1);
$('depth').oninput = () => setDepth(Number($('depth').value));
window.addEventListener('resize', () => setDepth(Number($('depth').value)));
prepare();
