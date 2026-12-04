"""Converte os JSON de componentes do Magoo em fichas markdown enxutas.

Uso: python -I magoo_to_md.py <pasta_json> <pasta_saida>
Mantém: resumo, Pontos de atenção, Métodos de interação e Gherkin.
Descarta: design de interação longo e lista de referências (ficam no link).
"""
import json
import re
import sys
from pathlib import Path

SECOES = [
    ("considerations", "Pontos de atenção"),
    ("interaction-methods", "Métodos de interação"),
    ("acceptance-criteria", "Critérios de aceite (Gherkin)"),
]
BLOCO = {"p", "li", "h2", "h3", "h4", "h5", "dt", "dd", "tr", "pre"}


def texto(nos):
    out = []
    for n in nos:
        if n.get("type") == "text":
            out.append(n["value"])
        elif n.get("type") == "element":
            out.append(texto(n.get("children", [])))
    return re.sub(r"\s+", " ", "".join(out)).strip()


def linhas(nos, prof=0):
    """Achata a árvore em linhas markdown preservando títulos e itens."""
    res = []
    for n in nos:
        if n.get("type") != "element":
            continue
        tag = n["tag"]
        if tag == "h2":
            continue  # título da seção; já vem do nosso cabeçalho
        if tag in ("h3", "h4", "h5"):
            t = texto(n["children"])
            if t:
                res.append("")
                res.append("#" * (int(tag[1]) + 1) + " " + t)
        elif tag == "li":
            filhos_lista = [c for c in n.get("children", []) if c.get("type") == "element" and c["tag"] in ("ul", "ol")]
            proprio = texto([c for c in n.get("children", []) if c not in filhos_lista])
            if proprio:
                res.append("  " * prof + "- " + proprio)
            for fl in filhos_lista:
                res.extend(linhas(fl.get("children", []), prof + 1))
        elif tag in ("ul", "ol"):
            res.extend(linhas(n.get("children", []), prof))
        elif tag in BLOCO:
            t = texto(n["children"])
            if t:
                res.append(t)
        else:
            res.extend(linhas(n.get("children", []), prof))
    return res


def main(src, dst):
    src, dst = Path(src), Path(dst)
    dst.mkdir(parents=True, exist_ok=True)
    cat = json.loads((src / "catalog.json").read_text(encoding="utf-8"))
    indice = []
    for c in cat["components"]:
        f = src / f"{c['id']}.json"
        if not f.exists():
            continue
        d = json.loads(f.read_text(encoding="utf-8"))
        url = f"https://magoo.cc/pt-br/{c['path']}"
        md = [f"# {d['name']} (Magoo {d['contentVersion']})", "", d.get("summary", ""), "",
              f"Fonte: {url} · autor: {d.get('author', 'Marcelo Sales')} · licença MIT", ""]
        for sid, titulo in SECOES:
            sec = next((s for s in d["sections"] if s["id"] == sid), None)
            if sec:
                md += [f"## {titulo}", *linhas(sec["blocks"]), ""]
        (dst / f"{c['id']}.md").write_text("\n".join(md).strip() + "\n", encoding="utf-8")
        indice.append((c["category"], c["id"], d["name"], d.get("summary", "")))
    linhas_idx = ["# Índice Magoo (componentes)", "",
                  "Uma ficha por componente. Abra só as dos componentes presentes na tela revisada.", ""]
    for cat_atual in sorted({i[0] for i in indice}):
        linhas_idx.append(f"## {cat_atual}")
        for _, cid, nome, resumo in [i for i in indice if i[0] == cat_atual]:
            linhas_idx.append(f"- [{nome}]({cid}.md): {resumo}")
        linhas_idx.append("")
    (dst / "_indice.md").write_text("\n".join(linhas_idx), encoding="utf-8")
    print(f"{len(indice)} fichas geradas em {dst}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
