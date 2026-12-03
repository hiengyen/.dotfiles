# Diagram Type Recipes

Complete code recipes for each diagram type. Copy the relevant section into the generator script.

---

## 1. Flowchart

Best for: processes, user flows, business logic, decision trees.

```python
fig, ax = plt.subplots(figsize=(12, 10))
ax.set_xlim(0, 12)
ax.set_ylim(0, 10)
ax.axis('off')
ax.set_facecolor('white')
fig.patch.set_facecolor('white')

# Nodes (x, y, width, height, label, color, shape)
nodes = [
    (6, 9.2,  3.0, 0.7, "Start",              '#2ECC71', 'rect'),
    (6, 7.8,  4.0, 0.7, "Receive Request",    '#4A90D9', 'rect'),
    (6, 6.4,  4.0, 0.8, "Validate Input?",    '#E67E22', 'diamond'),
    (2, 4.8,  3.5, 0.7, "Return 400 Error",   '#E74C3C', 'rect'),
    (9, 4.8,  3.5, 0.7, "Process Logic",      '#4A90D9', 'rect'),
    (6, 3.2,  4.0, 0.7, "Save to Database",   '#8E44AD', 'rect'),
    (6, 1.8,  3.5, 0.7, "Return 200 OK",      '#2ECC71', 'rect'),
    (6, 0.5,  3.0, 0.7, "End",                '#2ECC71', 'rect'),
]
for x, y, w, h, text, color, shape in nodes:
    draw_node(ax, x, y, w, h, text, color=color, shape=shape)

# Arrows (x1, y1, x2, y2, label)
arrows = [
    (6, 8.85, 6, 8.15, ''),
    (6, 7.45, 6, 6.80, ''),
    (4.0, 6.4, 3.0, 5.15, 'No'),
    (8.0, 6.4, 9.0, 5.15, 'Yes'),
    (2.0, 4.45, 4.5, 3.55, ''),
    (9.0, 4.45, 7.5, 3.55, ''),
    (6, 2.85, 6, 2.15, ''),
    (6, 1.45, 6, 0.85, ''),
]
for x1, y1, x2, y2, label in arrows:
    draw_arrow(ax, x1, y1, x2, y2, label=label)

plt.title("Process Flowchart", fontsize=16, fontweight='bold', pad=15)
```

---

## 2. System Architecture Diagram

Best for: microservices, layered architecture, cloud systems.

```python
fig, ax = plt.subplots(figsize=(14, 9))
ax.set_xlim(0, 14)
ax.set_ylim(0, 9)
ax.axis('off')
ax.set_facecolor('#F8F9FA')
fig.patch.set_facecolor('#F8F9FA')

# Layer backgrounds
def draw_layer(ax, y, h, label, bg_color, label_color='#555'):
    rect = FancyBboxPatch((0.3, y), 13.4, h,
        boxstyle="round,pad=0.2", facecolor=bg_color, 
        edgecolor='#CCCCCC', linewidth=1, zorder=1)
    ax.add_patch(rect)
    ax.text(0.7, y + h - 0.35, label, fontsize=9, color=label_color,
            fontweight='bold', va='top')

draw_layer(ax, 7.0, 1.7, 'Client Layer',       '#EBF5FB')
draw_layer(ax, 4.8, 1.9, 'Application Layer',  '#EAF4EC')
draw_layer(ax, 2.5, 2.0, 'Service Layer',       '#FEF9E7')
draw_layer(ax, 0.3, 1.9, 'Data Layer',          '#F5EEF8')

# Client layer nodes
draw_node(ax, 3.5, 7.8, 2.8, 0.7, 'Web Browser',     '#2E86C1')
draw_node(ax, 7.0, 7.8, 2.8, 0.7, 'Mobile App',      '#2E86C1')
draw_node(ax,10.5, 7.8, 2.8, 0.7, 'API Client',      '#2E86C1')

# Application layer
draw_node(ax, 4.5, 5.65, 2.5, 0.7, 'API Gateway',    '#1E8449')
draw_node(ax, 7.0, 5.65, 2.5, 0.7, 'Auth Service',   '#1E8449')
draw_node(ax, 9.5, 5.65, 2.5, 0.7, 'Load Balancer',  '#1E8449')

# Service layer
draw_node(ax, 2.5, 3.4, 2.5, 0.7, 'User Service',    '#B7950B')
draw_node(ax, 5.5, 3.4, 2.5, 0.7, 'Order Service',   '#B7950B')
draw_node(ax, 8.5, 3.4, 2.5, 0.7, 'Payment Svc',     '#B7950B')
draw_node(ax,11.5, 3.4, 2.0, 0.7, 'Email Svc',       '#B7950B')

# Data layer
draw_node(ax, 2.5, 1.2, 2.5, 0.7, 'User DB',         '#6C3483', shape='cylinder')
draw_node(ax, 5.5, 1.2, 2.5, 0.7, 'Order DB',        '#6C3483', shape='cylinder')
draw_node(ax, 8.5, 1.2, 2.5, 0.7, 'Redis Cache',     '#8E44AD', shape='cylinder')
draw_node(ax,11.5, 1.2, 2.0, 0.7, 'File Storage',    '#6C3483', shape='cylinder')

# Connection arrows (vertical between layers)
for x in [3.5, 7.0, 10.5]:
    draw_arrow(ax, x, 7.45, 4.5 if x < 7 else (7.0 if x == 7.0 else 9.5), 6.0)
for x_src, x_dst in [(4.5,2.5),(5.5,5.5),(7.5,8.5),(9.0,11.5)]:
    draw_arrow(ax, x_src, 5.3, x_dst, 3.75)
for x in [2.5, 5.5, 8.5, 11.5]:
    draw_arrow(ax, x, 3.05, x, 1.55)

plt.title("System Architecture", fontsize=16, fontweight='bold', pad=10)
```

---

## 3. Sequence Diagram

Best for: API call flows, time-ordered interactions between actors.

```python
actors = ['Client', 'API Gateway', 'Auth Svc', 'User Svc', 'DB']
colors  = ['#2980B9', '#27AE60', '#E67E22', '#8E44AD', '#C0392B']

fig, ax = plt.subplots(figsize=(14, 10))
ax.set_xlim(0, len(actors) + 1)
ax.set_ylim(0, 11)
ax.axis('off')
ax.set_facecolor('white')
fig.patch.set_facecolor('white')

xs = [i + 1 for i in range(len(actors))]

# Actor headers
for x, actor, color in zip(xs, actors, colors):
    box = FancyBboxPatch((x - 0.7, 9.8), 1.4, 0.7,
        boxstyle="round,pad=0.1", facecolor=color, edgecolor='white', linewidth=2)
    ax.add_patch(box)
    ax.text(x, 10.15, actor, ha='center', va='center',
            fontsize=10, color='white', fontweight='bold')

# Lifelines
for x in xs:
    ax.plot([x, x], [9.8, 0.3], color='#BBBBBB', linewidth=1.2, linestyle='--', zorder=1)

# Messages: (from_idx, to_idx, y, label, color, dashed)
messages = [
    (0, 1, 9.0, 'POST /login',           '#2980B9', False),
    (1, 2, 8.2, 'validateToken()',        '#27AE60', False),
    (2, 1, 7.4, '200 OK + claims',        '#27AE60', True),
    (1, 3, 6.6, 'getUser(userId)',        '#27AE60', False),
    (3, 4, 5.8, 'SELECT * FROM users',   '#8E44AD', False),
    (4, 3, 5.0, 'UserRecord',            '#C0392B', True),
    (3, 1, 4.2, 'UserDTO',               '#8E44AD', True),
    (1, 0, 3.4, '200 + JWT token',       '#27AE60', True),
]

for from_i, to_i, y, label, color, dashed in messages:
    x1, x2 = xs[from_i], xs[to_i]
    style = '--' if dashed else '-'
    ax.annotate('', xy=(x2, y), xytext=(x1, y),
        arrowprops=dict(arrowstyle='->', color=color, lw=1.6,
                       linestyle=style))
    mx = (x1 + x2) / 2
    ax.text(mx, y + 0.15, label, ha='center', fontsize=9,
            color=color, fontweight='bold')

plt.title("Authentication Sequence Diagram", fontsize=16, fontweight='bold', pad=15)
```

---

## 4. Entity-Relationship Diagram (ERD)

Best for: database schema, data models.

```python
fig, ax = plt.subplots(figsize=(14, 9))
ax.set_xlim(0, 14)
ax.set_ylim(0, 9)
ax.axis('off')
ax.set_facecolor('white')
fig.patch.set_facecolor('white')

def draw_table(ax, x, y, name, fields, width=3.2):
    """Draw an ER table box at top-left corner (x,y)."""
    row_h = 0.45
    total_h = row_h + len(fields) * row_h
    # Header
    header = FancyBboxPatch((x, y - row_h), width, row_h,
        boxstyle="square,pad=0", facecolor='#2C3E50', edgecolor='#BDC3C7', linewidth=1.5)
    ax.add_patch(header)
    ax.text(x + width/2, y - row_h/2, name, ha='center', va='center',
            fontsize=10, color='white', fontweight='bold')
    # Fields
    for i, (pk, fname, ftype) in enumerate(fields):
        bg = '#EBF5FB' if pk else '#FDFEFE'
        row = FancyBboxPatch((x, y - row_h - (i+1)*row_h), width, row_h,
            boxstyle="square,pad=0", facecolor=bg, edgecolor='#BDC3C7', linewidth=1)
        ax.add_patch(row)
        prefix = '🔑 ' if pk == 'PK' else ('🔗 ' if pk == 'FK' else '   ')
        ax.text(x + 0.15, y - row_h - i*row_h - row_h/2,
                f"{prefix}{fname}", va='center', fontsize=8.5, color='#2C3E50')
        ax.text(x + width - 0.1, y - row_h - i*row_h - row_h/2,
                ftype, va='center', ha='right', fontsize=8, color='#7F8C8D', style='italic')
    return x + width/2, y - row_h, x + width/2, y - total_h  # top-cx, top-cy, bot-cx, bot-cy

# Example tables — customize for the project
users_t = draw_table(ax, 0.5, 8.5, 'users', [
    ('PK', 'id',         'INT'),
    ('',   'name',       'VARCHAR'),
    ('',   'email',      'VARCHAR'),
    ('',   'created_at', 'TIMESTAMP'),
])
orders_t = draw_table(ax, 5.3, 8.5, 'orders', [
    ('PK', 'id',         'INT'),
    ('FK', 'user_id',    'INT'),
    ('',   'total',      'DECIMAL'),
    ('',   'status',     'ENUM'),
    ('',   'created_at', 'TIMESTAMP'),
])
products_t = draw_table(ax, 10.1, 8.5, 'products', [
    ('PK', 'id',    'INT'),
    ('',   'name',  'VARCHAR'),
    ('',   'price', 'DECIMAL'),
    ('',   'stock', 'INT'),
])
order_items_t = draw_table(ax, 5.3, 4.2, 'order_items', [
    ('PK', 'id',         'INT'),
    ('FK', 'order_id',   'INT'),
    ('FK', 'product_id', 'INT'),
    ('',   'quantity',   'INT'),
    ('',   'unit_price', 'DECIMAL'),
])

# Relationship lines
def rel_line(ax, x1, y1, x2, y2, label='1:N'):
    ax.plot([x1, x2], [y1, y2], color='#E74C3C', lw=1.5, zorder=2)
    ax.text((x1+x2)/2 + 0.1, (y1+y2)/2, label, fontsize=8,
            color='#E74C3C', fontweight='bold')

# users → orders (1:N)
rel_line(ax, users_t[0], users_t[3], orders_t[0], orders_t[1])
# orders → order_items (1:N)
ax.plot([orders_t[0], order_items_t[0]], [orders_t[3], order_items_t[1]],
        color='#E74C3C', lw=1.5)
ax.text((orders_t[0]+order_items_t[0])/2+0.1, (orders_t[3]+order_items_t[1])/2,
        '1:N', fontsize=8, color='#E74C3C', fontweight='bold')
# products → order_items (1:N)
ax.plot([products_t[0], order_items_t[0]+1.6], [products_t[3], order_items_t[1]],
        color='#E74C3C', lw=1.5)

plt.title("Entity Relationship Diagram", fontsize=16, fontweight='bold', pad=10)
```

---

## 5. Mind Map

Best for: feature lists, brainstorming, project overview.

```python
import math

fig, ax = plt.subplots(figsize=(14, 10))
ax.set_xlim(-7, 7)
ax.set_ylim(-5.5, 5.5)
ax.axis('off')
ax.set_facecolor('white')
fig.patch.set_facecolor('white')

CENTER = (0, 0)
CENTER_LABEL = "Project\nName"

# Draw center
circle = plt.Circle(CENTER, 1.1, facecolor='#2C3E50', edgecolor='white', linewidth=3, zorder=5)
ax.add_patch(circle)
ax.text(0, 0, CENTER_LABEL, ha='center', va='center',
        fontsize=13, color='white', fontweight='bold', zorder=6)

branch_colors = ['#E74C3C','#E67E22','#F1C40F','#2ECC71','#1ABC9C','#3498DB','#9B59B6']

# (label, children, angle_deg)
branches = [
    ("Frontend",   ["React", "TypeScript", "Tailwind"],       0),
    ("Backend",    ["FastAPI", "Auth", "REST API"],           51),
    ("Database",   ["PostgreSQL", "Redis", "Migrations"],    102),
    ("DevOps",     ["Docker", "CI/CD", "Kubernetes"],        153),
    ("Security",   ["JWT", "HTTPS", "RBAC"],                 204),
    ("Testing",    ["Unit", "Integration", "E2E"],           255),
    ("Monitoring", ["Logging", "Metrics", "Alerts"],         306),
]

BRANCH_R = 2.8
LEAF_R   = 4.5

for i, (label, children, angle) in enumerate(branches):
    color = branch_colors[i % len(branch_colors)]
    rad = math.radians(angle)
    bx = BRANCH_R * math.cos(rad)
    by = BRANCH_R * math.sin(rad)

    ax.plot([0, bx], [0, by], color=color, lw=2.5, zorder=2)
    box = FancyBboxPatch((bx-0.8, by-0.28), 1.6, 0.56,
        boxstyle="round,pad=0.08", facecolor=color, edgecolor='white', linewidth=2, zorder=4)
    ax.add_patch(box)
    ax.text(bx, by, label, ha='center', va='center',
            fontsize=9.5, color='white', fontweight='bold', zorder=5)

    spread = 25
    n = len(children)
    for j, child in enumerate(children):
        child_angle = angle + (j - (n-1)/2) * spread / max(n-1, 1)
        cr = math.radians(child_angle)
        cx_ = LEAF_R * math.cos(cr)
        cy_ = LEAF_R * math.sin(cr)
        ax.plot([bx, cx_], [by, cy_], color=color, lw=1.2, alpha=0.6, zorder=2)
        cbox = FancyBboxPatch((cx_-0.7, cy_-0.22), 1.4, 0.44,
            boxstyle="round,pad=0.06", facecolor=color, edgecolor='white',
            linewidth=1.5, alpha=0.75, zorder=3)
        ax.add_patch(cbox)
        ax.text(cx_, cy_, child, ha='center', va='center',
                fontsize=8.5, color='white', fontweight='bold', zorder=4)

plt.title("Project Mind Map", fontsize=16, fontweight='bold', pad=15)
```

---

## 6. Gantt Chart

Best for: project timeline, sprint planning, milestones.

```python
import matplotlib.dates as mdates
from datetime import datetime, timedelta

tasks = [
    # (Task name, start_date, duration_days, color, category)
    ("Requirements",      "2025-01-01", 14, '#3498DB', 'Planning'),
    ("System Design",     "2025-01-08", 10, '#3498DB', 'Planning'),
    ("DB Schema",         "2025-01-15", 7,  '#8E44AD', 'Backend'),
    ("API Development",   "2025-01-20", 21, '#8E44AD', 'Backend'),
    ("Frontend Setup",    "2025-01-22", 14, '#27AE60', 'Frontend'),
    ("UI Components",     "2025-02-01", 18, '#27AE60', 'Frontend'),
    ("Integration",       "2025-02-10", 10, '#E67E22', 'Integration'),
    ("Testing & QA",      "2025-02-15", 12, '#E74C3C', 'QA'),
    ("Deployment",        "2025-02-25", 5,  '#2C3E50', 'DevOps'),
]

fig, ax = plt.subplots(figsize=(14, 7))
ax.set_facecolor('white')
fig.patch.set_facecolor('white')

start_dates = [datetime.strptime(t[1], "%Y-%m-%d") for t in tasks]
ref = min(start_dates)

y_positions = range(len(tasks) - 1, -1, -1)

for i, (name, start, dur, color, cat) in enumerate(tasks):
    start_dt = datetime.strptime(start, "%Y-%m-%d")
    x_start = (start_dt - ref).days
    y = i
    bar = mpatches.FancyBboxPatch((x_start, y - 0.35), dur, 0.7,
        boxstyle="round,pad=0.1", facecolor=color, edgecolor='white',
        linewidth=2, alpha=0.85)
    ax.add_patch(bar)
    ax.text(x_start + dur/2, y, name, ha='center', va='center',
            fontsize=9, color='white', fontweight='bold')

total_days = max((datetime.strptime(t[1], "%Y-%m-%d") - ref).days + t[2] for t in tasks)
ax.set_xlim(-1, total_days + 3)
ax.set_ylim(-0.8, len(tasks) - 0.2)
ax.set_yticks([])

# X-axis as dates
week_marks = range(0, total_days + 7, 7)
ax.set_xticks(list(week_marks))
ax.set_xticklabels(
    [(ref + timedelta(days=d)).strftime('%d/%m') for d in week_marks],
    fontsize=8, rotation=45
)
ax.grid(axis='x', color='#EEEEEE', linewidth=1)
ax.spines[:].set_visible(False)

plt.title("Project Gantt Chart", fontsize=16, fontweight='bold', pad=15)
plt.tight_layout()
```
