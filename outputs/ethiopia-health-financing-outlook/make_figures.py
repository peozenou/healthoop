"""Builds the figures for deck.qmd. Run from this folder: python make_figures.py

Inputs: values reported on slides 3, 5 and 8 of "Ethiopia Decomposition - v6.pptx"
(hard-coded below) and ../../DATA/hfgsg-master-2026-06-29.csv (slide 7 scatter).
Outputs: figures/*.png
"""
from pathlib import Path

import matplotlib.pyplot as plt
import pandas as pd

HERE = Path(__file__).parent
OUT = HERE / "figures"
OUT.mkdir(exist_ok=True)
MASTER = HERE.parent.parent / "DATA" / "hfgsg-master-2026-06-29.csv"

NAVY, BLUE_DARK, BLUE_MID, BLUE_LIGHT, CYAN = "#002A4F", "#1C618C", "#2599CD", "#2AACE2", "#01ADEF"
MUTED = "#5D7182"
GRID = "#D9DEE3"

plt.rcParams.update({
    "font.family": ["Segoe UI", "Arial", "DejaVu Sans"],
    "font.size": 15,
    "axes.edgecolor": MUTED,
    "axes.labelcolor": NAVY,
    "xtick.color": NAVY,
    "ytick.color": NAVY,
    "axes.spines.top": False,
    "axes.spines.right": False,
})

YEARS = list(range(2023, 2031))


def save(fig, name):
    fig.savefig(OUT / name, dpi=220, bbox_inches="tight", pad_inches=0.08, facecolor="white")
    plt.close(fig)


# V01 (S03): CHE per capita bars, GDP per capita as a labelled row (no dual axis)
che_pc = [35, 42, 43, 45, 47, 48, 50, 52]
gdp_pc = [1511, 1592, 1680, 1772, 1878, 1997, 2118, 2241]
fig, ax = plt.subplots(figsize=(5.8, 5.0))
bars = ax.bar(range(8), che_pc, color=BLUE_DARK, width=0.68)
for i, v in enumerate(che_pc):
    ax.text(i, v + 1, f"{v}", ha="center", va="bottom", fontsize=14, fontweight="bold", color=NAVY)
ax.set_xticks(range(8))
ax.set_xticklabels(YEARS, fontsize=13)
ax.set_ylim(0, 60)
ax.set_ylabel("CHE per capita (constant 2023 US$)")
ax.yaxis.grid(True, color=GRID, lw=0.8)
ax.set_axisbelow(True)
ax.spines["left"].set_visible(False)
ax.tick_params(axis="y", length=0)
ax.text(-0.9, -9.2, "GDP per\ncapita (US$)", ha="right", va="center", fontsize=12, color=MUTED, linespacing=1.1)
for i, g in enumerate(gdp_pc):
    ax.text(i, -9.2, f"{g:,}", ha="center", va="center", fontsize=12, color=MUTED)
save(fig, "che-per-capita-vs-gdp.png")

# V03 (S05): composition of current health expenditure
dom = [21.9, 26.7, 23.6, 30.3, 32.4, 34.2, 35.7, 36.9]
dah = [26.9, 32.7, 25.6, 23.6, 21.8, 20.0, 18.4, 16.9]
oop = [46.3, 35.5, 45.6, 40.9, 40.6, 40.7, 40.8, 41.1]
oth = [round(100 - a - b - c, 1) for a, b, c in zip(dom, dah, oop)]  # residual
layers = [
    ("Domestic government (GHE)", dom, NAVY, "white"),
    ("External (DAH)", dah, BLUE_LIGHT, NAVY),
    ("Out-of-pocket (OOP)", oop, BLUE_DARK, "white"),
    ("Other", oth, "#C9D1D9", NAVY),
]
fig, ax = plt.subplots(figsize=(5.8, 5.0))
bottom = [0.0] * 8
for label, vals, col, txt in layers:
    ax.bar(range(8), vals, bottom=bottom, color=col, width=0.72, label=label, edgecolor="white", lw=0.8)
    if label != "Other":
        for i, v in enumerate(vals):
            ax.text(i, bottom[i] + v / 2, f"{v:.1f}", ha="center", va="center", fontsize=11.5, color=txt, fontweight="bold")
    bottom = [b + v for b, v in zip(bottom, vals)]
ax.set_xticks(range(8))
ax.set_xticklabels(YEARS, fontsize=13)
ax.set_ylim(0, 100)
ax.set_ylabel("Share of current health expenditure (%)")
ax.spines["left"].set_visible(False)
ax.tick_params(axis="y", length=0)
ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.1), ncol=2, frameon=False, fontsize=12.5, handlelength=1.2)
save(fig, "financing-composition.png")

# V06 (S08): health budget priority, Ethiopia versus comparators
rows = [
    ("Ghana", 4.37, BLUE_DARK),
    ("Rwanda", 3.25, BLUE_DARK),
    ("Burkina Faso", 3.10, BLUE_DARK),
    ("Philippines", 3.09, BLUE_DARK),
    ("Kenya", 2.97, BLUE_DARK),
    ("Ethiopia, own change 2018\u201323", 0.92, CYAN),
]
fig, ax = plt.subplots(figsize=(11, 4.4))
ys = list(range(len(rows)))[::-1]
for y, (name, v, col) in zip(ys, rows):
    ax.barh(y, v, color=col, height=0.62)
    ax.text(v + 0.06, y, f"+{v:.2f} pp", va="center", fontsize=14, fontweight="bold", color=NAVY)
ax.set_yticks(ys)
ax.set_yticklabels([r[0] for r in rows], fontsize=13)
ax.set_xlim(0, 5.2)
ax.set_xlabel("Percentage points of general government expenditure", fontsize=12)
ax.axhline(0.5, color=GRID, lw=1)
ax.xaxis.grid(True, color=GRID, lw=0.8)
ax.set_axisbelow(True)
ax.tick_params(axis="y", length=0)
ax.spines["left"].set_visible(False)
save(fig, "health-priority-gap.png")

# V05 (S07): domestic public health share of CHE versus tax-to-GDP
df = pd.read_csv(
    MASTER,
    usecols=["wbcode", "wbname", "year", "income", "taxgdp", "dompheche"],
    low_memory=False,
)
df = df[(df.year >= 2015) & (df.year <= 2023)].dropna(subset=["taxgdp", "dompheche"])
latest = df.sort_values("year").groupby("wbcode").tail(1)

labelled = {"ETH": "Ethiopia", "KEN": "Kenya", "PHL": "Philippines", "BFA": "Burkina Faso", "RWA": "Rwanda", "GHA": "Ghana"}
offsets = {"ETH": (10, 8), "KEN": (10, -16), "PHL": (10, -16), "BFA": (8, 4), "RWA": (8, 4), "GHA": (-14, 10)}
fig, axes = plt.subplots(1, 2, figsize=(11, 4.8), sharey=True)
for ax, grp in zip(axes, ["Low income", "Lower middle income"]):
    ax.scatter(latest.taxgdp, latest.dompheche, s=14, color="#C9D1D9", zorder=1)
    sub = latest[latest.income == grp]
    ax.scatter(sub.taxgdp, sub.dompheche, s=34, color=BLUE_DARK, zorder=2, label=grp)
    for code, name in labelled.items():
        r = sub[sub.wbcode == code]
        if r.empty:
            continue
        x, y = float(r.taxgdp.iloc[0]), float(r.dompheche.iloc[0])
        hi = code == "ETH"
        ax.scatter([x], [y], s=90 if hi else 46, color=CYAN if hi else NAVY, zorder=3, edgecolor=NAVY if hi else "none")
        ax.annotate(name, (x, y), xytext=offsets[code], textcoords="offset points",
                    ha="right" if code == "GHA" else "left",
                    fontsize=12.5 if hi else 11, fontweight="bold" if hi else "normal", color=NAVY)
    ax.axvline(15, color=MUTED, ls="--", lw=1.2)
    ax.set_title(grp, fontsize=14, fontweight="bold", color=NAVY, loc="left")
    ax.set_xlim(0, 42)
    ax.set_ylim(0, 100)
    ax.set_xlabel("Tax revenue (% of GDP)")
    ax.yaxis.grid(True, color=GRID, lw=0.8)
    ax.set_axisbelow(True)
axes[0].set_ylabel("Domestic government health\nexpenditure (% of CHE)")
axes[0].text(15.4, 96, "15% threshold", fontsize=11, color=MUTED, va="top")
fig.tight_layout(w_pad=2)
save(fig, "tax-vs-domestic-health-share.png")

print(latest[latest.wbcode.isin(labelled)][["wbcode", "year", "income", "taxgdp", "dompheche"]].round(2).to_string())
