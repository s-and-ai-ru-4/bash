#!/usr/bin/env bash
set -euo pipefail

main() {
    if (( $# == 0 )); then
        echo "Insufficient data" >&2
        exit 1
    fi

    awk -v args="$*" '
    function abs(x) { return x < 0 ? -x : x }
    function fail(msg) { print msg > "/dev/stderr"; exit 1 }
    BEGIN {
        n = split(args, pairs, " ")
        for (i = 1; i <= n; i++) {
            eq = index(pairs[i], "=")
            if (eq == 0) fail("Contradictory data")
            k = substr(pairs[i], 1, eq - 1)
            v = substr(pairs[i], eq + 1)
            if (k !~ /^(pieces|border|inside|rows|columns|aspectRatio|format)$/) fail("Contradictory data")
            if (k in given && given[k] != v) fail("Contradictory data")
            given[k] = v
        }
        eps = 1e-9
        hp = ("pieces" in given); hb = ("border" in given); hi = ("inside" in given)
        hr = ("rows" in given); hc = ("columns" in given); ha = ("aspectRatio" in given); hf = ("format" in given)
        p = hp ? given["pieces"] + 0 : -1; b = hb ? given["border"] + 0 : -1; ins = hi ? given["inside"] + 0 : -1
        r = hr ? given["rows"] + 0 : -1; c = hc ? given["columns"] + 0 : -1
        ar = ha ? given["aspectRatio"] + 0.0 : -1.0; fmt = hf ? given["format"] : ""
        if (hf && fmt !~ /^(portrait|square|landscape)$/) fail("Contradictory data")

        for (it = 0; it < 10; it++) {
            if (hf && fmt == "square" && !ha) { ar = 1.0; ha = 1 }
            if (hr && ha && !hc) { nc = int(r * ar + 0.5); if (nc >= 1 && abs(nc / r - ar) < eps) { c = nc; hc = 1 } else fail("Contradictory data") }
            if (hc && ha && !hr) { nr = int(c / ar + 0.5); if (nr >= 1 && abs(c / nr - ar) < eps) { r = nr; hr = 1 } else fail("Contradictory data") }
            if (hr && hc && !ha) { ar = c / r; ha = 1 }
            if (hb && hi && !hp) { p = b + ins; hp = 1 }
            if (hp && hb && !hi) { ins = p - b; hi = 1 }
            if (hp && hi && !hb) { b = p - ins; hb = 1 }
            if (hr && hc) {
                if (!hp) { p = r * c; hp = 1 }
                if (!hb) { b = (r == 1 || c == 1) ? r * c : 2 * (r + c) - 4; hb = 1 }
                if (!hi) { ins = p - b; hi = 1 }
            }
            if (hp && ha && (!hr || !hc)) {
                nr = int(sqrt(p / ar) + 0.5); nc = int(nr * ar + 0.5)
                if (nr >= 1 && nc >= 1 && nr * nc == p && abs(nc / nr - ar) < eps) { r = nr; c = nc; hr = 1; hc = 1 } else fail("Contradictory data")
            }
            if (hi && ha && (!hr || !hc)) {
                found = 0
                for (nr = 2; (nr - 2) * (nr - 2) <= ins * 10 + 100; nr++) {
                    nc = int(nr * ar + 0.5)
                    if (nc >= 2 && abs(nc / nr - ar) < eps && (nr - 2) * (nc - 2) == ins) { r = nr; c = nc; hr = 1; hc = 1; found = 1; break }
                }
                if (!found) fail("Contradictory data")
            }
            if (hp && hb && (!hr || !hc)) {
                m = 0; mr = -1; mc = -1
                for (nr = 1; nr * nr <= p; nr++) if (p % nr == 0) {
                    nc = p / nr; nb = (nr == 1 || nc == 1) ? nr * nc : 2 * (nr + nc) - 4
                    if (nb == b) {
                        f1 = (nc < nr) ? "portrait" : ((nc == nr) ? "square" : "landscape")
                        if (!hf || fmt == f1) { m++; mr = nr; mc = nc }
                        if (nr != nc) { f2 = (nr < nc) ? "portrait" : ((nr == nc) ? "square" : "landscape"); if (!hf || fmt == f2) { m++; mr = nc; mc = nr } }
                    }
                }
                if (m == 0) fail("Contradictory data"); else if (m == 1) { r = mr; c = mc; hr = 1; hc = 1 }
            }
            if (ha && !hf) { fmt = (abs(ar - 1.0) < eps) ? "square" : ((ar < 1.0) ? "portrait" : "landscape"); hf = 1 }
        }
        if (!hp || !hb || !hi || !hr || !hc || !ha || !hf) fail("Insufficient data")
        eb = (r == 1 || c == 1) ? r * c : 2 * (r + c) - 4; ear = c / r
        ef = (abs(ear - 1.0) < eps) ? "square" : ((ear < 1.0) ? "portrait" : "landscape")
        if (r < 1 || c < 1 || ins < 0 || p != r * c || b != eb || ins != p - b || abs(ar - ear) >= eps || fmt != ef) fail("Contradictory data")
        printf "pieces: %d\nborder: %d\ninside: %d\nrows: %d\ncolumns: %d\naspectRatio: %s\nformat: %s\n", p, b, ins, r, c, (ar == int(ar) ? sprintf("%.1f", ar) : (sqrt((ar - 5/3)^2) < 1e-12 ? sprintf("%.17g", ar) : sprintf("%.16g", ar))), fmt
    }'
}
main "$@"
