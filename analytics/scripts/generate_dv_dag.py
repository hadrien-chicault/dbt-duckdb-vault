
import json
from pathlib import Path
from html import escape

# --------------------------------------------------
# 1. Lecture du manifeste dbt
# --------------------------------------------------

manifest_path = Path("target/manifest.json")
output_path = Path("target/data_vault_dag.html")

if not manifest_path.exists():
    raise FileNotFoundError(
        "target/manifest.json introuvable. "
        "Lance d'abord : dbt docs generate"
    )

manifest = json.loads(manifest_path.read_text(encoding="utf-8"))

all_nodes = manifest.get("nodes", {})
all_sources = manifest.get("sources", {})
parent_map = manifest.get("parent_map", {})

# On conserve les modèles dbt et les sources réellement utilisées.
selected = {
    uid: node
    for uid, node in all_nodes.items()
    if node.get("resource_type") == "model"
}

used_source_ids = {
    parent
    for parents in parent_map.values()
    for parent in parents
    if parent in all_sources
}

for uid in used_source_ids:
    selected[uid] = all_sources[uid]

# --------------------------------------------------
# 2. Classification architecturale
# --------------------------------------------------

categories = {
    "sources": "Sources / Raw",
    "staging": "Staging",
    "hubs": "Hubs",
    "links": "Links",
    "satellites": "Satellites",
    "marts": "Marts",
    "other": "Autres modèles",
}

colors = {
    "sources": "#64748b",
    "staging": "#0d9488",
    "hubs": "#2563eb",
    "links": "#d97706",
    "satellites": "#7c3aed",
    "marts": "#db2777",
    "other": "#475569",
}

def classify(uid, node):
    if node.get("resource_type") == "source":
        return "sources"

    path = node.get("original_file_path", "").lower()
    name = node.get("name", "").lower()
    fqn = [part.lower() for part in node.get("fqn", [])]

    if "hubs" in path or "hubs" in fqn or name.startswith("hub_"):
        return "hubs"

    if "links" in path or "links" in fqn or name.startswith("link_"):
        return "links"

    if (
        "satellites" in path
        or "satellites" in fqn
        or name.startswith("sat_")
    ):
        return "satellites"

    if "marts" in path or "marts" in fqn:
        return "marts"

    if "staging" in path or "staging" in fqn or name.startswith("stg_"):
        return "staging"

    return "other"


# Identifiants Mermaid stables pour cette génération
ids = {
    uid: f"n{i}"
    for i, uid in enumerate(sorted(selected))
}

groups = {category: [] for category in categories}

for uid, node in selected.items():
    category = classify(uid, node)
    groups[category].append((uid, node))

# --------------------------------------------------
# 3. Construction du diagramme Mermaid
# --------------------------------------------------

lines = [
    "flowchart LR",
    '    classDef sources fill:#64748b,stroke:#475569,color:#fff',
    '    classDef staging fill:#0d9488,stroke:#0f766e,color:#fff',
    '    classDef hubs fill:#2563eb,stroke:#1d4ed8,color:#fff',
    '    classDef links fill:#d97706,stroke:#b45309,color:#fff',
    '    classDef satellites fill:#7c3aed,stroke:#6d28d9,color:#fff',
    '    classDef marts fill:#db2777,stroke:#be185d,color:#fff',
    '    classDef other fill:#475569,stroke:#334155,color:#fff',
]

for category, title in categories.items():
    items = groups[category]

    if not items:
        continue

    lines.append(f'    subgraph {category}["{title}"]')
    lines.append("        direction TB")

    for uid, node in sorted(items, key=lambda item: item[1].get("name", "")):
        if node.get("resource_type") == "source":
            label = (
                f"{node.get('source_name', 'source')}."
                f"{node.get('name', '')}"
            )
        else:
            label = node.get("name", uid)

        label = escape(label, quote=True)
        lines.append(f'        {ids[uid]}["{label}"]')

    lines.append("    end")

# Couleurs des nœuds
for category, items in groups.items():
    for uid, _ in items:
        lines.append(f"    class {ids[uid]} {category}")

# Dépendances réelles : parent -> modèle enfant
edges = set()

for child_uid in selected:
    for parent_uid in parent_map.get(child_uid, []):
        if parent_uid in selected:
            edges.add((parent_uid, child_uid))

for parent_uid, child_uid in sorted(edges):
    lines.append(f"    {ids[parent_uid]} --> {ids[child_uid]}")

diagram = "\n".join(lines)
# Export the Mermaid source for CI/CD rendering
mermaid_path = Path("target/data_vault_dag.mmd")
mermaid_path.write_text(diagram, encoding="utf-8")
# --------------------------------------------------
# 4. Génération de la page HTML
# --------------------------------------------------

html_content = f"""<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Data Vault - Architecture dbt</title>
<script type="module">
import mermaid from
'https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs';

mermaid.initialize({{
    startOnLoad: true,
    theme: 'default',
    flowchart: {{
        htmlLabels: true,
        curve: 'basis',
        nodeSpacing: 45,
        rankSpacing: 75,
        useMaxWidth: false
    }}
}});
</script>
<style>
body {{
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 24px;
    background: #f8fafc;
    color: #1e293b;
}}
h1 {{ margin-bottom: 8px; }}
p {{ color: #475569; }}
.diagram {{
    overflow: auto;
    background: white;
    padding: 24px;
    border-radius: 12px;
    border: 1px solid #e2e8f0;
}}
.mermaid {{ min-width: 100%; }}
</style>
</head>
<body>
<h1>Data Vault — Architecture</h1>
<p>Diagramme généré automatiquement depuis le manifest.json de dbt.</p>
<div class="diagram">
<pre class="mermaid">
{diagram}
</pre>
</div>
</body>
</html>
"""

output_path.parent.mkdir(parents=True, exist_ok=True)
output_path.write_text(html_content, encoding="utf-8")

print(f"Diagramme généré : {output_path}")
print(f"Modèles et sources : {len(selected)}")
print(f"Dépendances : {len(edges)}")
