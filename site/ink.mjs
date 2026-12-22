// The hand the six scenes are drawn in: flat colour under a bold ink line that is heavier on the lower right.
// Colours are the names in theme.css, used as classes. Everything here returns SVG text.
const at = (o) => Object.entries(o).filter(([, v]) => v != null && v !== '').map(([k, v]) => ` ${k}="${v}"`).join('');

export const g = (inner, o = {}) => `<g${at(typeof o === 'string' ? { class: o } : o)}>${inner}</g>`;
export const move = (x, y, inner, { s = 1, r = 0, cls } = {}) => `<g${at({ class: cls, transform: `translate(${x} ${y})${r ? ` rotate(${r})` : ''}${s !== 1 ? ` scale(${Array.isArray(s) ? s.join(' ') : s})` : ''}` })}>${inner}</g>`;
/** A filled shape. The ink lies under it and the colour is nudged up and left, so the line swells on one side. */
export const shape = (d, fill, w = 4, extra = '') => `<path class="ink" stroke-width="${w * 2}" d="${d}"/><path class="${fill}" transform="translate(-1 -1.3)" d="${d}"/>${extra}`;
/** An arm, a leg, a stick: a line with a thickness and an outline. */
export const limb = (d, width, colour, w = 4) => `<path class="tube" stroke-width="${width + w * 2}" d="${d}"/><path class="tube on-${colour}" transform="translate(-.8 -1)" stroke-width="${width}" d="${d}"/>`;
/** Flat colour without a line. */
export const flat = (d, fill) => `<path class="${fill}" d="${d}"/>`;
/** A pen stroke. */
export const pen = (d, w = 4, cls = 'pen') => `<path class="${cls}" stroke-width="${w}" d="${d}"/>`;
export const box = (x, y, w, h, r = 0) => (r ? `M${x + r} ${y}h${w - 2 * r}q${r} 0 ${r} ${r}v${h - 2 * r}q0 ${r} ${-r} ${r}h${2 * r - w}q${-r} 0 ${-r} ${-r}v${2 * r - h}q0 ${-r} ${r} ${-r}z` : `M${x} ${y}h${w}v${h}h${-w}z`);
export const disc = (x, y, rx, ry = rx) => `M${x - rx} ${y}a${rx} ${ry} 0 1 0 ${2 * rx} 0a${rx} ${ry} 0 1 0 ${-2 * rx} 0z`;
export const times = (n, f) => Array.from({ length: n }, (_, i) => f(i)).join('');
