import json

INPUT_FILE = "route.geojson"
OUTPUT_FILE = "master_routes.json"


def flatten_coords(geometry):
    """
    Always return a flat list of [lng, lat]
    """
    coords = geometry["coordinates"]

    # MultiLineString → take first line
    if geometry["type"] == "MultiLineString":
        coords = coords[0]

    clean = []
    for point in coords:
        lng = float(point[0])
        lat = float(point[1])
        clean.append((lng, lat))

    return clean


with open(INPUT_FILE, "r", encoding="utf-8") as f:
    data = json.load(f)

master = []
section_id = 1

for feature in data.get("features", []):
    geometry = feature.get("geometry")
    if not geometry:
        continue

    if geometry["type"] not in ("LineString", "MultiLineString"):
        continue

    coords = flatten_coords(geometry)

    route = [{"lat": lat, "lng": lng} for lng, lat in coords]

    if not route:
        continue

    name = feature.get("properties", {}).get(
        "name", f"Section {section_id}"
    )

    master.append({
        "sectionId": section_id,
        "name": name,
        "destination": route[-1],
        "route": route
    })

    section_id += 1


with open(OUTPUT_FILE, "w", encoding="utf-8") as f:
    json.dump(master, f, indent=2)

print("✅ master_routes.json created successfully")
