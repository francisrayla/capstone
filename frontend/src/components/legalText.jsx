import { Bullets } from "@/components/LegalPage";

/**
 * Turns the text a Super Admin writes into the sections of a legal page.
 *   # 1. Title          starts a section
 *   a blank line        ends a paragraph
 *   - item              a bullet (consecutive lines make one list)
 *   **word**            bold
 */
function inline(text) {
  return text.split(/(\*\*[^*]+\*\*)/g).map((part, i) =>
    part.startsWith("**") && part.endsWith("**") ? <strong key={i}>{part.slice(2, -2)}</strong> : part
  );
}

function blocks(lines) {
  const out = [];
  let paragraph = [];
  let bullets = [];
  const flush = () => {
    if (paragraph.length) out.push(<p key={`p${out.length}`}>{inline(paragraph.join(" "))}</p>);
    if (bullets.length) out.push(<Bullets key={`b${out.length}`} items={bullets.map(inline)} />);
    paragraph = [];
    bullets = [];
  };
  for (const raw of lines) {
    const line = raw.trim();
    if (!line) {
      flush();
    } else if (line.startsWith("- ")) {
      if (paragraph.length) flush();
      bullets.push(line.slice(2).trim());
    } else {
      if (bullets.length) flush();
      paragraph.push(line);
    }
  }
  flush();
  return out;
}

/** [{ id, title, content }] for LegalPage. A leading "1." / "2)" in a title is dropped: the page numbers sections itself. */
export function sectionsFromText(text) {
  const sections = [];
  let current = null;
  for (const line of String(text ?? "").replace(/\r\n/g, "\n").split("\n")) {
    const heading = line.match(/^#\s+(.*\S)\s*$/);
    if (heading) {
      current = { title: heading[1].replace(/^\d+[.)]\s*/, ""), lines: [] };
      sections.push(current);
    } else if (current) {
      current.lines.push(line);
    }
  }
  return sections.map((s, i) => ({ id: `s${i + 1}`, title: s.title, content: <>{blocks(s.lines)}</> }));
}
