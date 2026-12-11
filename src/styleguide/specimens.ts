export interface Specimen {
  id: string;
  title: string;
  html: string;
  row?: boolean;
}

export const specimens: Specimen[] = [
  {
    id: 'text',
    title: 'Text',
    html: `<h1>Heading 1</h1>
<h2>Heading 2</h2>
<h3>Heading 3</h3>
<p>Body text.</p>
<p class="muted">// a comment</p>
<p><a href="#text">A link</a></p>`,
  },
  {
    id: 'buttons',
    title: 'Buttons',
    row: true,
    html: `<button>+ add</button>
<button disabled>disabled</button>`,
  },
  {
    id: 'inputs',
    title: 'Inputs',
    row: true,
    html: `<input placeholder="symbol" />
<select>
  <option>stock</option>
  <option>etf</option>
</select>
<label><input type="checkbox" /> remember me</label>`,
  },
  {
    id: 'tags',
    title: 'Tags',
    row: true,
    html: `<span class="tag">stock</span>
<span class="tag">crypto</span>`,
  },
  {
    id: 'table',
    title: 'Table',
    html: `<table>
  <thead>
    <tr><th>symbol</th><th>type</th><th class="num">price</th></tr>
  </thead>
  <tbody>
    <tr><td>NVDA</td><td><span class="tag">stock</span></td><td class="num">125.57</td></tr>
    <tr><td>BTC-USD</td><td><span class="tag">crypto</span></td><td class="num">98,412.10</td></tr>
  </tbody>
</table>`,
  },
  {
    id: 'panel',
    title: 'Panel',
    html: `<section class="panel">
  <h2 class="panel-title">// watchlist</h2>
  <p>Panel content.</p>
</section>`,
  },
];
