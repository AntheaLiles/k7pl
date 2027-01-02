// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

/** Additional C5 corpus check. The K readers still own delimiter faults
 * and syntactic crossings. Never interpret a parenthesis inside a string
 * as a layer boundary, even when reporting an unescaped character. */
export function l3TextProblem(code: string): string | undefined {
  let depth = 0;
  let quotes = 0;
  for (let i = 0; i < code.length; i++) {
    const c = code[i];
    if (!quotes) {
      if (code.startsWith(";;", i)) {
        while (i + 1 < code.length && !/[\r\n]/.test(code[i + 1])) i++;
      } else if (c === "[") depth++;
      else if (c === "]") depth = Math.max(0, depth - 1);
      else if (c === '"') {
        if (code.startsWith('"""', i)) quotes = 3;
        else if (
          code.startsWith('""', i) && i + 2 < code.length && !/[\s()[\]{}]/.test(code[i + 2])
        ) quotes = 2;
        else quotes = 1;
        i += quotes - 1;
      }
      continue;
    }
    if (code.startsWith('"'.repeat(quotes), i)) {
      i += quotes - 1;
      quotes = 0;
    } else if (c === "\\" && quotes !== 2) {
      // A raw text uses percent escapes. A backslash is literal there.
      i++;
    } else if (depth > 0 && (c === "(" || c === ")")) {
      const line = code.slice(0, i).split(/\r\n?|\n/).length;
      return "unescaped parenthesis in L3 text at line " + line;
    }
  }
  return undefined;
}
