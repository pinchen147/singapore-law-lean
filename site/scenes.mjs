// The six drawings on the home page, on a 960 by 600 canvas with 120 more units of the field on each side. Each is one subject on a plain field, drawn as it looks when
// everything has happened; stage.css plays how it got there. A phone shows the middle 600 units, x 180 to 780.
// Main outlines are 6 units wide and details 3. No numbers here: those are in the panel under the drawing.
import { g, move, shape, limb, flat, pen, box, disc, times } from './ink.mjs';

const field = (colour) => flat(box(-270, -20, 1500, 640), colour);
const shadow = (x, y, rx) => flat(disc(x, y, rx, 15), 'shade');
/** A tag that hangs from a hook at x, y. Its words are laid over it by stage.mjs. */
const tag = (x, y, colour, cls) => g(pen(`M${x} ${y}V${y + 54}`, 4, 'pen') + shape(`M${x - 98} ${y + 34}h196q14 0 14 14v84q0 14 -14 14h-196q-14 0 -14 -14v-84q0 -14 14 -14z`, colour, 5) + shape(disc(x, y + 54, 8), 'night2', 2) + shape(disc(x, y, 8), 'mango', 3), cls);

// ---- 1. The candy goes to jail, and the cigarettes do not ----------------------------------------------------------
const pack = (x, body, band, tips, badge) => {
  const stick = (dx, top) => shape(box(dx - 13, top, 26, 300 - top, 4), 'paper', 4) + flat(box(dx - 12, top + 1, 24, 24, 3), tips);
  return move(x, 0, stick(-40, 196) + stick(0, 170) + stick(40, 204) + shape(box(-76, 264, 152, 206, 8), body, 6) + flat(box(-75, 320, 149, 86), band) + badge);
};
const candy = () => field('mango') + flat(box(-270, 470, 1500, 150), 'wood') + pen('M-270 470h1500', 6)
  + pen('M330 146q-26 -24 0 -48t0 -50', 9, 'pen smoke')
  + pack(330, 'paper', 'night2', 'wood', limb('M-32 363H14', 13, 'paper', 0) + limb('M26 363h8', 13, 'wood', 0))
  + pack(630, 'chilli', 'cream', 'chilli', shape('M-22 363l-26 -19v38zM22 363l26 -19v38z', 'chilli', 3) + shape(disc(0, 363, 24), 'chilli', 3) + pen('M-10 377q-6 -20 10 -30M4 381q-4 -20 10 -30', 5, 'gleam'))
  + g(shape(disc(630, 92, 17), 'mango', 5) + shape(box(516, 106, 228, 26, 8), 'steel', 6) + times(4, (i) => limb(`M${[536, 586, 674, 724][i]} 136V446`, 10, 'steel', 4)) + shape(box(506, 446, 248, 26, 8), 'steel', 6), 'cage');

// ---- 2. Day 61: every step is what is left after tax -----------------------------------------------------------------
/** [left, top, width] of each step. The heights are the take-home pay that Lean calculated. */
export const stairs = (points, plot = 2) => {
  const low = Math.min(...points.map((p) => p[plot])), high = Math.max(...points.map((p) => p[plot])), wide = 1040 / points.length;
  return points.map((p, i) => [+(i * wide - 40).toFixed(1), +(488 - ((p[plot] - low) / (high - low || 1)) * 288).toFixed(1), +wide.toFixed(1)]);
};
/** Where the briefcase leans on each day: on the edges of the steps, and clear of the cliff once it has gone over. */
const HALF = 74, slope = (steps) => (steps.at(-2)[1] - steps.at(-1)[1]) / steps[0][2];
export const stand = (steps, drop) => steps.map(([x, y, w], i) => { const cx = Math.max(x + w / 2, i >= drop ? steps[drop][0] + HALF : 0); return [+cx.toFixed(1), +(y - slope(steps) * (cx - x) - 5).toFixed(1)]; });
const note = (x, y, r, cls) => g(move(x, y, shape('M-38 -18q19 -9 38 0t38 0v36q-19 9 -38 0t-38 0z', 'pandan', 4) + shape(disc(0, 0, 9), 'paper', 3), { r }), cls);
const payday = ({ points, drop }) => {
  // The stairs go on past both edges of the picture, however wide it is.
  const steps = stairs(points), step = steps.at(-2)[1] - steps.at(-1)[1], more = Math.ceil(290 / steps[0][2]);
  const past = (from, way) => Array.from({ length: more }, (_, i) => [+(from[0] + way * (i + 1) * from[2]).toFixed(1), +(from[1] - way * (i + 1) * step).toFixed(1), from[2]]);
  const before = past(steps[0], -1).reverse(), after = past(steps.at(-1), 1), edge = (list) => list.map(([x, y, w]) => `L${x} ${y}h${w}`).join('');
  const [, last, wide] = steps[drop[0]], [at, low] = steps[drop[1]];
  return field('sky') + shape(`M${before[0][0]} 640${edge([...before, ...steps, ...after])}V640z`, 'cream', 6)
    + pen(`M${at + 6} ${last}h${wide * 8}`, 5, 'pen red dashed') + pen(`M${at} ${last + 2}V${low}`, 9, 'pen red')
    + g(move(at + HALF, low, note(-150, -206, -18, 'n0') + note(-62, -282, 14, 'n1') + note(70, -262, 24, 'n2')), 'notes')
    + g(move(0, 0, g(times(4, (i) => shape(box(-42 + [0, 5, -4, 2][i], -112 - i * 17, 84, 17, 3), 'pandan', 4) + flat(box(-9 + [0, 5, -4, 2][i], -111 - i * 17, 18, 15), 'paper'))
      + pen('M-20 -86v-10q0 -8 8 -8h24q8 0 8 8v10', 8) + shape(box(-54, -88, 108, 86, 10), 'chilli', 6) + pen('M-52 -50h104', 3) + shape(box(-11, -60, 22, 20, 4), 'mango', 3), 'case-in'), { r: +(-Math.atan(slope(steps)) * 180 / Math.PI).toFixed(1) }), 'case');
};

// ---- 3. One kidney, two tags -----------------------------------------------------------------------------------------
const kidney = () => {
  const bean = 'M474 62C396 56 346 118 346 190C346 264 398 322 474 316C526 311 550 272 536 236C529 217 520 208 520 190C520 172 529 162 536 144C550 107 526 66 474 62Z';
  const ice = (x, y, s, r) => move(x, y, shape('M-34 6l8 -34l34 -8l28 20l-4 34l-34 16z', 'sky', 3) + flat('M-24 -26l32 -7l25 17l-30 11z', 'paper'), { s, r });
  return field('plum') + shadow(480, 560, 310)
    + g(shape('M228 262L256 42q3 -18 22 -18h404q19 0 22 18l28 220z', 'paper', 6) + flat('M262 262L284 62q2 -12 14 -12h364q12 0 14 12l22 200z', 'lid'), 'lid-in')
    + shape('M228 258h504l34 48h-572z', 'night2', 6)
    + ice(286, 302, 1.1, 8) + ice(690, 300, 1.1, -12)
    + g(limb('M512 176C574 176 602 226 604 330', 19, 'chilli', 5) + limb('M512 193C558 194 576 240 577 330', 19, 'sky', 5) + limb('M512 208C540 210 554 250 554 330', 10, 'cream', 5)
      + shape(bean, 'organ', 6) + flat('M474 316C526 311 550 272 536 236C530 219 522 210 520 198C520 262 470 292 424 284C386 278 358 252 347 206C352 272 402 322 474 316Z', 'organ2') + pen('M380 164q12 -46 54 -60', 13, 'gleam'), 'organ-in')
    + ice(352, 316, 1.1, -20) + ice(436, 322, 1.15, 14) + ice(524, 322, 1.1, -34) + ice(608, 312, 1.25, 30)
    + shape('M206 330h548l-26 210q-3 18 -21 18h-454q-18 0 -21 -18z', 'sea', 6) + shape('M198 302h564q14 0 14 15t-14 15h-564q-14 0 -14 -15t14 -15z', 'paper', 6)
    + tag(352, 356, 'cream', 'tag-a') + tag(608, 356, 'red', 'tag-b');
};

// ---- 4. The fourth letter --------------------------------------------------------------------------------------------
const envelope = (x, y, r, colour, cls) => g(move(x, y, shape(box(-50, -34, 100, 68, 4), colour, 4) + pen('M-48 -31l48 37l48 -37', 4), { r }), cls);
const letters = () => {
  const wheel = (x) => pen(disc(x, 420, 76), 17) + pen(disc(x, 420, 76), 5, 'pen light') + times(4, (i) => { const c = 68 * Math.cos(i * 0.785 + 0.3), s = 68 * Math.sin(i * 0.785 + 0.3); return pen(`M${(x - c).toFixed(1)} ${(420 - s).toFixed(1)}L${(x + c).toFixed(1)} ${(420 + s).toFixed(1)}`, 3); }) + shape(disc(x, 420, 10), 'mango', 3);
  return field('pandan') + shadow(470, 512, 250)
    + move(-72, 0, g(g(wheel(286) + wheel(576)
      + limb('M286 420L382 296M406 420H286M406 420L380 276M382 296L526 286M406 420L532 312', 14, 'chilli', 5) + limb('M518 226L576 420', 14, 'chilli', 5) + pen('M520 230q-26 -20 -52 -6', 15)
      + shape('M340 262q38 -14 78 -2q6 16 -14 17h-48q-18 -2 -16 -15z', 'night2', 5) + shape(disc(406, 420, 17), 'mango', 4)
      + envelope(570, 196, -16, 'paper') + envelope(646, 192, 14, 'paper') + envelope(608, 178, -2, 'paper')
      + shape('M536 214h148l-16 96h-116z', 'wood', 6) + pen('M543 246h134M548 278h124M585 216l6 92M635 216l-6 92', 3), 'bike')
      + envelope(640, 112, 9, 'red', 'fourth'), 'ride'));
};

// ---- 5. One more tonne: the bill comes out of the chimney ------------------------------------------------------------
const BILL = 'M330 330V200C330 48 620 48 620 200V506';
const factory = () => {
  const strip = (cls, w) => `<path class="strip ${cls}" stroke-width="${w}" d="${BILL}"/>`;
  const rows = [66, 48, 74, 40, 60, 74, 52].map((w, i) => flat(box(583, 214 + i * 29, w, 9), 'steel2')).join('');
  return `<mask id="unrolled" maskUnits="userSpaceOnUse" x="0" y="0" width="960" height="600"><path class="strip reveal" stroke-width="150" pathLength="1" d="${BILL}v14"/></mask>` + field('chilli') + shadow(480, 560, 310)
    + g(strip('edge', 142) + strip('sheet', 130) + rows + flat(box(583, 430, 74, 36), 'red') + pen('M552 508l17 -15l17 15l17 -15l17 15l17 -15l17 15l17 -15l17 15', 6), { mask: 'url(#unrolled)' })
    + g(shape('M262 262h136l22 178h-180z', 'cream', 6) + flat('M257 306h146l6 44h-158z', 'sea') + pen('M257 306h146M251 350h158', 3) + shape(box(246, 236, 168, 30, 8), 'cream', 6), 'stack')
    + shape('M196 556V440l76 -44v44l76 -44v44l76 -44v44h38v116z', 'night2', 6) + times(3, (i) => shape(box(232 + i * 68, 476, 40, 38, 3), 'mango', 3));
};

// ---- 6. The 31st egg -------------------------------------------------------------------------------------------------
const EGG = 'M0 -27c12 0 20 18 20 30a20 20 0 0 1 -40 0c0 -12 8 -30 20 -30z';
const eggs = () => field('sea') + shadow(470, 552, 300)
  + shape('M226 262V74q0 -26 26 -26h412q26 0 26 26v188z', 'chilli', 6) + shape('M250 262V86q0 -14 14 -14h388q14 0 14 14v176z', 'cream', 3) + pen('M252 78L664 250M664 78L252 250', 5, 'pen strap')
  + shape('M214 254h488v80h-488z', 'night2', 6)
  + times(3, (row) => times(10, (i) => move(251 + i * 46 + 0.01, 262 + row * 34, shape(EGG, (row * 7 + i * 3) % 4 ? 'cream' : 'tan', 3))))
  + shape('M206 344h504v160q0 28 -28 28h-448q-28 0 -28 -28z', 'chilli', 6) + pen('M209 376h498', 3)
  + pen('M412 440v-14q0 -14 14 -14h64q14 0 14 14v14', 13) + shape(box(270, 360, 42, 34, 5), 'mango', 4) + shape(box(604, 360, 42, 34, 5), 'mango', 4)
  + g(shape('M632 556q-4 -22 26 -24q8 -18 38 -12q26 -12 42 6q30 2 28 22q2 18 -30 18h-72q-30 2 -32 -10z', 'paper', 5) + shape(disc(696, 540, 19, 15), 'mango', 4) + pen('M686 535q5 -5 12 -5', 4, 'gleam')
    + move(752, 516, shape('M-26 0a26 27 0 0 0 52 -4l-11 8l-10 -12l-11 12l-10 -11z', 'cream', 4), { r: 24 }), 'splat')
  + move(0, 0, g(shape(EGG, 'cream', 4), 'faller'));

// ---- The symbols under the picture: one small joke each, drawn for 80 by 64 units and shown about 52 px tall -----------
const SYMBOLS = {
  // A pack of candy sticks behind bars, with one stick out over the top.
  candy: () => times(2, (i) => shape(box(27 + i * 18, 11, 7, 14), 'paper', 2) + flat(box(27 + i * 18, 11, 6, 4), 'chilli')) + shape(box(36, -1, 8, 24), 'paper', 2) + flat(box(36, -1, 7, 5), 'chilli')
    + shape(box(23, 21, 34, 36, 3), 'chilli', 2.4) + flat(box(24, 31, 31, 14), 'cream') + flat('M35 38l-6 -4.500v9zM45 38l6 -4.500v9z', 'red') + shape(disc(40, 38, 5), 'red', 1.4)
    + times(4, (i) => limb(`M${[14, 30, 50, 66][i]} 10v48`, 3, 'steel', 1.7)) + shape(box(9, 7, 23, 5, 2), 'steel', 1.8) + shape(box(48, 7, 23, 5, 2), 'steel', 1.8) + shape(box(9, 56, 62, 6, 2), 'steel', 1.8),
  // A briefcase, shut, and one banknote leaving anyway.
  payday: () => move(56, 18, shape('M-9 -17q9 -4 18 0v32h-18z', 'pandan', 2.2) + shape(disc(0, -4, 4.5), 'paper', 1.4), { r: 24 }) + pen('M31 25v-6q0 -5 5 -5h6q5 0 5 5v6', 4)
    + shape(box(11, 25, 56, 34, 5), 'chilli', 2.6) + pen('M12 40h54', 2) + shape(box(34, 35, 10, 10, 2), 'mango', 1.8),
  // A plump kidney with a plaster on it.
  kidney: () => pen('M50 33q17 -3 20 19', 8) + pen('M50 33q17 -3 20 19', 3.6, 'pen light')
    + shape('M40 4C20 3 8 17 8 33C8 50 21 61 39 60C52 59 59 49 55 40C52 34 50 35 50 31C50 27 53 28 56 22C60 12 53 5 40 4Z', 'organ', 2.6) + pen('M17 26q3 -10 13 -14', 3.6, 'gleam')
    + move(33, 41, shape(box(-14, -5.5, 28, 11, 5), 'cream', 1.8) + flat(box(-5, -5, 9, 9), 'paper') + pen('M-9.500 -.5h.1M9 -.5h.1', 2), { r: -28 }),
  // The fourth letter, with wings.
  letters: () => move(40, 32, shape('M-19 2C-31 3 -38 -8 -37 -22C-26 -23 -16 -15 -15 -4z', 'sky', 2.2) + shape('M19 2C31 3 38 -8 37 -22C26 -23 16 -15 15 -4z', 'sky', 2.2) + pen('M-31 -15q3 8 11 11M31 -15q-3 8 -11 11', 1.8)
    + shape(box(-21, -9, 42, 30, 3), 'paper', 2.4) + pen('M-19.500 -7L0 8L19.500 -7', 2.2) + shape(disc(0, 8, 5.2), 'red', 1.6), { r: -9 }),
  // A chimney that puffs out a coin.
  factory: () => shape('M22 34h26l5 27h-36z', 'cream', 2.6) + flat('M21 43h28l1.500 8h-31z', 'sea') + shape(box(17, 27, 36, 8, 2.5), 'chilli', 2.4)
    + shape('M29 24q-8 -1 -5 -8q2 -5 8 -3q4 -6 10 -1q7 -1 6 6q-1 6 -7 6z', 'paper', 2) + shape(disc(59, 11, 9.5), 'mango', 2.2) + pen(disc(59, 11, 5.6), 1.4) + pen('M59 8v6', 2),
  // An egg with a crack, one leg over the edge of its cup.
  eggs: () => shape('M38 2C50 2 57 17 57 28A19 17 0 0 1 19 28C19 17 26 2 38 2Z', 'cream', 2.6) + pen('M21 21l7 5l6 -7l7 8l6 -7l8 5', 2.2) + pen('M28 14q2 -5 6 -7', 2.4, 'gleam')
    + shape('M16 35h44q-2 14 -16 17v4h7v5h-26v-5h7v-4q-14 -3 -16 -17z', 'sea', 2.4) + limb('M50 33q14 -6 14 6v8', 4, 'cream', 2) + shape('M60 47h8q7 1 7 7h-15z', 'red', 2),
};
export const symbol = (name) => `<svg class="mini" viewBox="0 -4 80 68" aria-hidden="true">${SYMBOLS[name]()}</svg>`;

export const SCENES = {
  'B12-01': { name: 'candy', draw: candy },
  'B01-01': { name: 'payday', draw: payday },
  'B15-02': { name: 'kidney', draw: kidney },
  'B27-03': { name: 'letters', draw: letters },
  'B23-04': { name: 'factory', draw: factory },
  'B09-01': { name: 'eggs', draw: eggs },
};
