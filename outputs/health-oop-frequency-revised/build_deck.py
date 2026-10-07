from pathlib import Path
import sys

import pymupdf
from PIL import Image
from pptx import Presentation
from pptx.dml.color import RGBColor
from pptx.enum.shapes import MSO_CONNECTOR, MSO_SHAPE, MSO_SHAPE_TYPE
from pptx.enum.text import MSO_ANCHOR, PP_ALIGN
from pptx.util import Inches, Pt

from duplicate_slide import duplicate_slide

PROJECT = Path(__file__).resolve().parent
ROOT = PROJECT.parents[1]
SOURCE_PDF = ROOT / "MATERIAL" / "Health OOP Spending Frequency-PULSE Conference 2024-Submitted.pdf"
TEMPLATE = PROJECT / "template.pptx"
OUTPUT = PROJECT / "health_oop_frequency_revised.pptx"
IMG_DIR = PROJECT / "img"

NAVY = "002A4F"
BLUE_DARK = "1C618C"
BLUE_MID = "2599CD"
BLUE_LIGHT = "2AACE2"
CYAN = "01ADEF"
TEXT = "17324A"
MUTED = "5D7182"
PALE = "E8F0F4"
GRID = "D7E1E7"
WHITE = "FFFFFF"
FONT_TITLE = "Montserrat"
FONT_BODY = "Lato"
EMU_PER_INCH = 914400


def rgb(value):
    return RGBColor.from_string(value)


def find_shape(slide, name):
    for shape in slide.shapes:
        if shape.name == name:
            return shape
    raise KeyError(f"Shape not found: {name}")


def remove_shape(shape):
    shape._element.getparent().remove(shape._element)


def style_run(run, font_name, font_size, color, bold=False):
    run.font.name = font_name
    run.font.size = Pt(font_size)
    run.font.bold = bold
    run.font.color.rgb = rgb(color)


def replace_text(shape, text, font_name=FONT_BODY, font_size=16, color=TEXT, bold=False,
                 alignment=None, vertical=MSO_ANCHOR.MIDDLE, margin=0.04):
    frame = shape.text_frame
    frame.clear()
    frame.word_wrap = True
    frame.vertical_anchor = vertical
    frame.margin_left = Inches(margin)
    frame.margin_right = Inches(margin)
    frame.margin_top = Inches(margin)
    frame.margin_bottom = Inches(margin)
    for index, line in enumerate(text.split("\n")):
        paragraph = frame.paragraphs[0] if index == 0 else frame.add_paragraph()
        paragraph.text = line
        paragraph.space_after = Pt(2)
        if alignment is not None:
            paragraph.alignment = alignment
        for run in paragraph.runs:
            style_run(run, font_name, font_size, color, bold)
    return shape


def add_text(slide, x, y, w, h, text, font_size=16, color=TEXT, bold=False,
             font_name=FONT_BODY, alignment=PP_ALIGN.LEFT, vertical=MSO_ANCHOR.MIDDLE,
             margin=0.04):
    shape = slide.shapes.add_textbox(Inches(x), Inches(y), Inches(w), Inches(h))
    return replace_text(shape, text, font_name, font_size, color, bold, alignment, vertical, margin)


def add_rect(slide, x, y, w, h, fill=WHITE, line=GRID, line_width=0.8,
             shape_type=MSO_SHAPE.RECTANGLE):
    shape = slide.shapes.add_shape(shape_type, Inches(x), Inches(y), Inches(w), Inches(h))
    if fill is None:
        shape.fill.background()
    else:
        shape.fill.solid()
        shape.fill.fore_color.rgb = rgb(fill)
    if line is None:
        shape.line.fill.background()
    else:
        shape.line.color.rgb = rgb(line)
        shape.line.width = Pt(line_width)
    return shape


def add_line(slide, x1, y1, x2, y2, color=GRID, width=1):
    line = slide.shapes.add_connector(
        MSO_CONNECTOR.STRAIGHT, Inches(x1), Inches(y1), Inches(x2), Inches(y2)
    )
    line.line.color.rgb = rgb(color)
    line.line.width = Pt(width)
    return line


def add_marker(slide, x, y, kind, color, size=0.12):
    marker_type = {
        "circle": MSO_SHAPE.OVAL,
        "square": MSO_SHAPE.RECTANGLE,
        "diamond": MSO_SHAPE.DIAMOND,
    }[kind]
    marker = slide.shapes.add_shape(
        marker_type, Inches(x - size / 2), Inches(y - size / 2), Inches(size), Inches(size)
    )
    marker.fill.solid()
    marker.fill.fore_color.rgb = rgb(color)
    marker.line.color.rgb = rgb(color)
    return marker


def set_title(slide, title):
    shape = find_shape(slide, "slide-title")
    replace_text(shape, title, FONT_TITLE, 24, NAVY, True, vertical=MSO_ANCHOR.MIDDLE)
    accent = find_shape(slide, "title-accent")
    accent.fill.solid()
    accent.fill.fore_color.rgb = rgb(CYAN)


def set_source(slide, text=None):
    shape = find_shape(slide, "source-line")
    if text:
        replace_text(shape, text, FONT_BODY, 8.5, MUTED, vertical=MSO_ANCHOR.MIDDLE)
    else:
        replace_text(shape, "", FONT_BODY, 8.5, MUTED, vertical=MSO_ANCHOR.MIDDLE)


def clone_content(prs, template_index, title, keep_names=("slide-title", "title-accent", "source-line")):
    slide = duplicate_slide(prs, template_index)
    for shape in list(slide.shapes):
        if shape.name not in keep_names:
            remove_shape(shape)
    set_title(slide, title)
    set_source(slide, None)
    return slide


def add_number_heading(slide, x, y, number, heading, body, width=3.55):
    add_text(slide, x, y, width, 0.25, number, 10, BLUE_MID, True, FONT_TITLE)
    add_text(slide, x, y + 0.35, width, 0.58, heading, 18, NAVY, True, FONT_TITLE,
             vertical=MSO_ANCHOR.TOP)
    add_text(slide, x, y + 1.04, width, 1.4, body, 15.5, TEXT, vertical=MSO_ANCHOR.TOP)


def draw_data_table(slide, x, y, widths, headers, rows, row_height=0.62, header_height=0.58,
                    font_size=14.5):
    full_width = sum(widths)
    add_line(slide, x, y + header_height, x + full_width, y + header_height, NAVY, 1.2)
    left = x
    for index, header in enumerate(headers):
        add_text(slide, left + 0.04, y, widths[index] - 0.08, header_height - 0.04,
                 header, 11.5, NAVY, True, FONT_TITLE,
                 alignment=PP_ALIGN.LEFT if index == 0 else PP_ALIGN.CENTER)
        left += widths[index]
    for row_index, row in enumerate(rows):
        row_y = y + header_height + row_index * row_height
        if row_index % 2 == 1:
            add_rect(slide, x, row_y, full_width, row_height, PALE, None)
        left = x
        for col_index, value in enumerate(row):
            add_text(slide, left + 0.04, row_y + 0.02, widths[col_index] - 0.08,
                     row_height - 0.04, str(value), font_size, TEXT,
                     col_index == 0, FONT_BODY,
                     alignment=PP_ALIGN.LEFT if col_index == 0 else PP_ALIGN.CENTER)
            left += widths[col_index]
        add_line(slide, x, row_y + row_height, x + full_width, row_y + row_height, GRID, 0.55)


def draw_legend(slide, items, y=1.78, start_x=2.7, gap=3.2):
    for index, (label, kind, color) in enumerate(items):
        x = start_x + index * gap
        add_marker(slide, x, y + 0.13, kind, color, 0.13)
        add_text(slide, x + 0.15, y, gap - 0.2, 0.28, label, 10.5, TEXT)


def draw_dot_chart(slide, countries, series, x_max, tick_step, value_format, axis_label, note):
    plot_left = 2.55
    plot_right = 11.55
    plot_top = 2.28
    plot_bottom = 5.2
    plot_width = plot_right - plot_left
    draw_legend(slide, [(item["label"], item["marker"], item["color"]) for item in series],
                y=1.72, start_x=2.55, gap=3.25)
    tick = 0
    while tick <= x_max:
        x = plot_left + (tick / x_max) * plot_width
        add_line(slide, x, plot_top, x, plot_bottom, GRID, 0.65)
        add_text(slide, x - 0.28, plot_bottom + 0.03, 0.56, 0.25, str(tick), 9.5, MUTED,
                 alignment=PP_ALIGN.CENTER)
        tick += tick_step
    add_line(slide, plot_left, plot_bottom, plot_right, plot_bottom, BLUE_DARK, 1)
    add_text(slide, plot_left, plot_bottom + 0.3, plot_width, 0.3, axis_label, 10, MUTED,
             alignment=PP_ALIGN.CENTER)
    offsets = [-0.16, 0, 0.16]
    for row_index, country in enumerate(countries):
        center_y = 2.55 + row_index * 0.52
        add_text(slide, 0.85, center_y - 0.13, 1.48, 0.26, country, 11.5, TEXT, True)
        for series_index, item in enumerate(series):
            value = item["values"][row_index]
            point_x = plot_left + (value / x_max) * plot_width
            point_y = center_y + offsets[series_index]
            add_marker(slide, point_x, point_y, item["marker"], item["color"], 0.12)
            label = value_format.format(value)
            add_text(slide, point_x + 0.08, point_y - 0.1, 0.48, 0.2, label, 8.5,
                     item["color"], True)
    set_source(slide, note)


def create_pdf_crop(source_pdf, page_index, clip, output_path):
    document = pymupdf.open(source_pdf)
    page = document[page_index]
    pixmap = page.get_pixmap(matrix=pymupdf.Matrix(240 / 72, 240 / 72),
                             clip=pymupdf.Rect(*clip), alpha=False)
    pixmap.save(output_path)
    document.close()
    with Image.open(output_path) as image:
        width, height = image.size
    print(f"Created {output_path.name}: {width} x {height}px")
    return width, height


def add_picture_contained(slide, image_path, x, y, w, h):
    with Image.open(image_path) as image:
        image_width, image_height = image.size
    ratio = image_width / image_height
    box_ratio = w / h
    if ratio > box_ratio:
        width = w
        height = w / ratio
    else:
        height = h
        width = h * ratio
    left = x + (w - width) / 2
    top = y + (h - height) / 2
    return slide.shapes.add_picture(str(image_path), Inches(left), Inches(top),
                                   Inches(width), Inches(height))


def make_assets():
    if not SOURCE_PDF.exists():
        raise FileNotFoundError(f"Primary source PDF not found: {SOURCE_PDF}")
    IMG_DIR.mkdir(exist_ok=True)
    size_chart = IMG_DIR / "frequency-size-detail.png"
    method_crop = IMG_DIR / "annualization-methods.png"
    size_dimensions = create_pdf_crop(SOURCE_PDF, 14, (0, 82, 960, 530), size_chart)
    method_dimensions = create_pdf_crop(SOURCE_PDF, 16, (0, 82, 960, 530), method_crop)
    if size_dimensions[0] < 1600 or size_dimensions[1] < 500:
        raise ValueError(f"Frequency-size source crop is below the raster minimum: {size_dimensions}")
    if method_dimensions[0] < 1600 or method_dimensions[1] < 500:
        raise ValueError(f"Annualization-method source crop is below the raster minimum: {method_dimensions}")
    return size_chart, method_crop


def build_deck():
    size_chart, method_crop = make_assets()
    prs = Presentation(TEMPLATE)
    duplicates = []

    title_slide = prs.slides[0]
    replace_text(find_shape(title_slide, "deck-label"), "HEALTH FINANCING EVIDENCE | 2024",
                 FONT_TITLE, 10.5, CYAN, True)
    replace_text(find_shape(title_slide, "presentation-title"),
                 "Do We Need More Frequent Data\nto Measure Health OOP?",
                 FONT_TITLE, 34, NAVY, True, vertical=MSO_ANCHOR.MIDDLE)
    replace_text(find_shape(title_slide, "presentation-subtitle"),
                 "High-frequency phone surveys in five African countries\nThe Pulse of Progress | December 11, 2024",
                 FONT_BODY, 15.5, MUTED, vertical=MSO_ANCHOR.MIDDLE)
    replace_text(find_shape(title_slide, "author-details"),
                 "Patrick Eozenou | Gil Shapira | Asiyeh Abassi",
                 FONT_BODY, 13, TEXT)

    s02 = clone_content(prs, 3, "OOP spending matters for UHC and financial protection")
    add_number_heading(s02, 0.95, 2.02, "01  UNIVERSAL HEALTH COVERAGE",
                       "Access without hardship",
                       "UHC combines access to essential quality services with protection from financial hardship.")
    add_line(s02, 4.77, 2.1, 4.77, 5.18, GRID, 1)
    add_number_heading(s02, 4.98, 2.02, "02  HOUSEHOLD RISK",
                       "OOP measures a burden",
                       "Financial-protection monitoring tracks health payments that strain household resources.")
    add_line(s02, 8.8, 2.1, 8.8, 5.18, GRID, 1)
    add_number_heading(s02, 9.02, 2.02, "03  FINANCING",
                       "Pooling matters",
                       "Direct payment happens after illness and does not pool risk across people or time.", width=3.2)
    add_line(s02, 0.95, 5.55, 12.35, 5.55, CYAN, 1.5)
    add_text(s02, 0.95, 5.7, 11.4, 0.48,
             "The measurement question is not only how much households spend, but how spending is distributed over time.",
             15, NAVY, True, FONT_BODY)
    duplicates.append(s02)

    s03 = clone_content(prs, 4, "Survey modules use different recall frames")
    add_text(s03, 0.95, 1.84, 5.0, 0.36, "HEALTH MODULE", 14, NAVY, True, FONT_TITLE)
    add_text(s03, 7.25, 1.84, 5.0, 0.36, "CONSUMPTION MODULE", 14, NAVY, True, FONT_TITLE)
    add_line(s03, 0.95, 2.28, 5.95, 2.28, BLUE_MID, 2)
    add_line(s03, 7.25, 2.28, 12.25, 2.28, BLUE_MID, 2)
    add_text(s03, 1.0, 2.65, 4.85, 0.56, "Individual level", 22, NAVY, True, FONT_TITLE,
             alignment=PP_ALIGN.CENTER)
    add_text(s03, 1.0, 3.27, 4.85, 0.72, "30-day recall", 26, BLUE_MID, True, FONT_TITLE,
             alignment=PP_ALIGN.CENTER)
    add_text(s03, 1.25, 4.16, 4.35, 0.82,
             "Spending is recorded for individuals and health services.",
             15, TEXT, alignment=PP_ALIGN.CENTER)
    add_text(s03, 7.3, 2.65, 4.85, 0.56, "Household level", 22, NAVY, True, FONT_TITLE,
             alignment=PP_ALIGN.CENTER)
    add_text(s03, 7.3, 3.27, 4.85, 0.72, "1, 6, or 12 months", 25, BLUE_MID, True, FONT_TITLE,
             alignment=PP_ALIGN.CENTER)
    add_text(s03, 7.55, 4.16, 4.35, 0.82,
             "Recall period varies by non-food expenditure item.",
             15, TEXT, alignment=PP_ALIGN.CENTER)
    add_line(s03, 6.55, 2.48, 6.55, 5.45, GRID, 1)
    add_line(s03, 0.95, 5.45, 12.25, 5.45, GRID, 0.8)
    add_text(s03, 1.0, 5.62, 11.2, 0.54,
             "Annualization is required to estimate annual OOP totals and health-budget shares.",
             16, NAVY, True, alignment=PP_ALIGN.CENTER)
    duplicates.append(s03)

    s04 = clone_content(prs, 3, "Five-country phone panels capture repeated spending")
    rows = [
        ("Survey rounds", "4", "5", "3", "4", "3"),
        ("Average household sample", "1,809", "2,354", "1,339", "2,568", "1,560"),
        ("Average response rate", "90.9%", "98.4%", "79.9%", "90.4%", "88.6%"),
    ]
    draw_data_table(s04, 0.95, 2.05, [3.2, 1.66, 1.66, 1.66, 1.66, 1.66],
                    ["", "Burkina", "Ethiopia", "Malawi", "Nigeria", "Uganda"], rows,
                    row_height=0.72, header_height=0.62, font_size=14.5)
    add_text(s04, 1.0, 5.25, 11.3, 0.75,
             "The analysis uses 3-5 rounds per country. Response rates were lower in Malawi and Uganda than in the other three settings.",
             14.5, MUTED, vertical=MSO_ANCHOR.TOP)
    set_source(s04, "Data: World Bank High Frequency Phone Surveys; study period 2022-2023.")
    duplicates.append(s04)

    s05 = clone_content(prs, 3, "OOP is concentrated among a small share of spenders")
    add_text(s05, 1.1, 2.18, 4.8, 1.52, "50%+", 68, BLUE_MID, True, FONT_TITLE,
             alignment=PP_ALIGN.CENTER)
    add_text(s05, 1.2, 3.75, 4.6, 0.83, "of total health OOP spending", 20, NAVY, True,
             FONT_TITLE, alignment=PP_ALIGN.CENTER)
    add_line(s05, 6.25, 2.05, 6.25, 5.65, GRID, 1)
    add_text(s05, 6.75, 2.12, 5.1, 0.5, "TOP 5% OF SPENDERS", 13, BLUE_DARK, True, FONT_TITLE)
    add_text(s05, 6.75, 2.82, 5.1, 0.82,
             "Account for at least half of OOP in every study country.",
             20, TEXT, True, FONT_TITLE, vertical=MSO_ANCHOR.TOP)
    countries = ["Burkina Faso", "Ethiopia", "Malawi", "Nigeria", "Uganda"]
    for index, country in enumerate(countries):
        y = 4.05 + index * 0.34
        add_marker(s05, 6.9, y + 0.11, "circle", [NAVY, BLUE_DARK, BLUE_MID, BLUE_LIGHT, CYAN][index], 0.11)
        add_text(s05, 7.08, y, 3.9, 0.25, country, 13, TEXT)
    add_text(s05, 1.25, 5.1, 4.5, 0.4, "FIVE COUNTRIES", 11, MUTED, True, FONT_TITLE,
             alignment=PP_ALIGN.CENTER)
    duplicates.append(s05)

    s06 = clone_content(prs, 2, "Frequent spenders matter for OOP burden")
    add_text(s06, 0.92, 2.02, 4.35, 0.9,
             "A frequent spender appears in two or more survey rounds.",
             16, TEXT, vertical=MSO_ANCHOR.TOP)
    add_text(s06, 0.92, 3.12, 4.35, 1.35,
             "Across countries, frequent spenders are more likely than rare spenders to incur larger amounts.",
             16, TEXT, vertical=MSO_ANCHOR.TOP)
    add_line(s06, 5.52, 2.0, 5.52, 5.85, GRID, 1)
    add_text(s06, 5.95, 1.98, 6.3, 0.32, "HOUSEHOLDS WITH A FREQUENT SPENDER", 11, MUTED, True, FONT_TITLE)
    add_text(s06, 5.95, 2.32, 2.15, 0.72, "~12%", 32, BLUE_MID, True, FONT_TITLE)
    add_text(s06, 8.05, 2.44, 3.85, 0.48, "Malawi", 17, TEXT, True)
    add_text(s06, 5.95, 3.18, 2.15, 0.72, "50%", 32, NAVY, True, FONT_TITLE)
    add_text(s06, 8.05, 3.3, 3.85, 0.48, "Nigeria", 17, TEXT, True)
    add_line(s06, 5.95, 4.05, 12.2, 4.05, GRID, 0.8)
    add_text(s06, 5.95, 4.2, 6.1, 0.34, "SHARE OF ALL SPENDERS WHO ARE FREQUENT", 10.5, MUTED, True, FONT_TITLE)
    add_text(s06, 5.95, 4.56, 2.2, 0.66, ">75%", 28, BLUE_MID, True, FONT_TITLE)
    add_text(s06, 8.05, 4.64, 4.0, 0.5, "Nigeria", 16, TEXT, True)
    add_text(s06, 5.95, 5.22, 2.2, 0.44, "~50%", 22, NAVY, True, FONT_TITLE)
    add_text(s06, 8.05, 5.22, 4.0, 0.44, "Malawi and Uganda", 15, TEXT, True)
    set_source(s06, "Reported estimates; approximate values retain the source deck's qualifiers.")
    duplicates.append(s06)

    s07 = clone_content(prs, 3, "Three approaches annualize repeated survey data")
    method_x = [0.95, 5.05, 9.15]
    method_data = [
        ("01", "PANEL", "Follow the same households across rounds. Sum their reported spending, then annualize average spending per round."),
        ("02", "ROUND-SPECIFIC CROSS-SECTION", "Treat each survey round as an independent sample and annualize the round-specific estimate."),
        ("03", "POOLED CROSS-SECTION", "Select each household once, distributed across rounds, then estimate from the pooled sample."),
    ]
    for index, (number, label, body) in enumerate(method_data):
        x = method_x[index]
        add_text(s07, x, 2.12, 0.6, 0.42, number, 22, CYAN, True, FONT_TITLE)
        add_text(s07, x, 2.73, 3.25, 0.62, label, 15, NAVY, True, FONT_TITLE,
                 vertical=MSO_ANCHOR.TOP)
        add_line(s07, x, 3.46, x + 3.25, 3.46, BLUE_MID, 1.3)
        add_text(s07, x, 3.7, 3.25, 1.45, body, 14.5, TEXT, vertical=MSO_ANCHOR.TOP)
        if index < 2:
            add_line(s07, x + 3.62, 2.08, x + 3.62, 5.45, GRID, 0.9)
    add_text(s07, 0.98, 5.62, 11.25, 0.5,
             "The panel estimate is the benchmark used in the comparisons.",
             13, MUTED, True)
    duplicates.append(s07)

    countries = ["Burkina", "Ethiopia", "Malawi", "Nigeria", "Uganda"]
    s08 = clone_content(prs, 3, "Panel estimates report more households with any OOP")
    extensive_series = [
        {"label": "Panel", "marker": "circle", "color": NAVY,
         "values": [64, 62, 54, 74, 63]},
        {"label": "Single cross-section", "marker": "square", "color": BLUE_MID,
         "values": [30, 31, 28, 47, 50]},
        {"label": "Pooled cross-section", "marker": "diamond", "color": CYAN,
         "values": [34, 29, 24, 45, 41]},
    ]
    draw_dot_chart(s08, countries, extensive_series, 80, 20, "{:.0f}%",
                   "Households reporting any OOP (percent)",
                   "Values transcribed from the reported comparison table; OOP > 0.")
    duplicates.append(s08)

    s09 = clone_content(prs, 3, "Annualized OOP per capita varies by method and country")
    mean_series = [
        {"label": "Panel", "marker": "circle", "color": NAVY,
         "values": [36.05, 47.29, 17.27, 65.41, 54.07]},
        {"label": "Single cross-section", "marker": "square", "color": BLUE_MID,
         "values": [36.40, 37.50, 27.50, 63.54, 72.57]},
        {"label": "Pooled cross-section", "marker": "diamond", "color": CYAN,
         "values": [36.45, 48.72, 17.52, 65.54, 55.88]},
    ]
    draw_dot_chart(s09, countries, mean_series, 80, 20, "{:.1f}",
                   "Average OOP per capita (2017 PPP)",
                   "Reported means; monetary values use 2017 PPP factors. No uncertainty intervals are reported here.")
    duplicates.append(s09)

    s10 = clone_content(prs, 3, "Seasonal adjustment narrows some gaps, not all")
    draw_legend(s10, [
        ("Single cross-section vs panel", "square", BLUE_MID),
        ("Seasonally adjusted cross-sections vs panel", "circle", NAVY),
    ], y=1.75, start_x=2.35, gap=4.8)
    labels = [
        ("Population mean OOP", 7, 19, 3, 100),
        ("Mean among spenders", 19, 19, 100, 100),
        ("Drug share of OOP", 10, 19, 9, 100),
    ]
    x0, x1 = 4.05, 11.6
    chart_w = x1 - x0
    for tick in (0, 25, 50, 75, 100):
        x = x0 + tick / 100 * chart_w
        add_line(s10, x, 2.42, x, 5.72, GRID, 0.65)
        add_text(s10, x - 0.25, 5.77, 0.5, 0.22, str(tick), 9, MUTED,
                 alignment=PP_ALIGN.CENTER)
    for index, (label, a_count, a_n, b_count, b_n) in enumerate(labels):
        y = 2.78 + index * 0.98
        add_text(s10, 0.95, y - 0.06, 2.8, 0.72, label, 14, TEXT, True)
        for offset, count, denom, color in [(-0.17, a_count, a_n, BLUE_MID),
                                           (0.17, b_count, b_n, NAVY)]:
            pct = count / denom * 100
            bar_width = chart_w * pct / 100
            add_rect(s10, x0, y + offset - 0.095, bar_width, 0.19, color, None)
            shown_pct = round(pct)
            add_text(s10, x0 + bar_width + 0.08, y + offset - 0.12, 1.12, 0.23,
                     f"{shown_pct}% ({count}/{denom})", 9.5, color, True)
    add_text(s10, 4.05, 6.1, 7.55, 0.3,
             "Comparisons with statistically significant differences from panel estimates (percent)",
             9.5, MUTED, alignment=PP_ALIGN.CENTER)
    set_source(s10, "Denominators differ: 19 single-cross-section comparisons and 100 seasonally adjusted comparisons.")
    duplicates.append(s10)

    closing = duplicate_slide(prs, 5)
    for shape in list(closing.shapes):
        if shape.name not in {"closing-band", "closing-label", "closing-title", "closing-points", "contact"} and shape.shape_type != MSO_SHAPE_TYPE.PICTURE:
            remove_shape(shape)
    replace_text(find_shape(closing, "closing-label"), "TAKEAWAY", FONT_TITLE, 10.5, CYAN, True)
    replace_text(find_shape(closing, "closing-title"),
                 "Use high-frequency surveys as complements, not replacements",
                 FONT_TITLE, 30, NAVY, True, vertical=MSO_ANCHOR.MIDDLE)
    replace_text(find_shape(closing, "closing-points"),
                 "High-frequency data reveal who spends and how spending varies across rounds.\n\nSeasonally adjusted cross-sections align more closely on some population measures; estimates among spenders remain systematically different.\n\nSurvey design must account for cost, sampling coverage, attrition, and phone-mode effects.",
                 FONT_BODY, 15.5, TEXT, vertical=MSO_ANCHOR.TOP)
    replace_text(find_shape(closing, "contact"),
                 "Evidence from five country phone panels | December 2024",
                 FONT_BODY, 11, MUTED)

    a1 = clone_content(prs, 3, "Appendix | Sample and panel coverage")
    a1_rows = [
        ("Rounds analyzed", "4", "5", "3", "4", "3"),
        ("Average household sample", "1,809", "2,354", "1,339", "2,568", "1,560"),
        ("Average response rate", "90.9%", "98.4%", "79.9%", "90.4%", "88.6%"),
        ("Urban households", "57.4%", "67.2%", "36.9%", "40.1%", "24.3%"),
        ("Responded in >=80% of rounds", "52.8%", "81.5%", "95.5%", "79.6%", "65.5%"),
    ]
    draw_data_table(a1, 0.95, 1.95, [3.2, 1.66, 1.66, 1.66, 1.66, 1.66],
                    ["", "Burkina", "Ethiopia", "Malawi", "Nigeria", "Uganda"], a1_rows,
                    row_height=0.68, header_height=0.56, font_size=12.8)
    add_text(a1, 1.0, 6.05, 11.1, 0.42,
             "The source table reports negative attrition values for some countries; its accompanying prose uses a different sign description.",
             10.5, MUTED)
    duplicates.append(a1)

    a2 = clone_content(prs, 3, "Appendix | Questionnaire and spender definitions")
    add_text(a2, 0.98, 1.96, 5.4, 0.36, "NEED AND USE IN EACH ROUND", 12, BLUE_DARK, True, FONT_TITLE)
    add_line(a2, 0.98, 2.4, 6.15, 2.4, BLUE_MID, 1.2)
    left_definitions = [
        ("TYPE 1", "No reported need for health services."),
        ("TYPE 2", "Reported need and received a service; OOP amount is recorded."),
        ("TYPE 3", "Reported need but did not receive care."),
    ]
    for index, (label, body) in enumerate(left_definitions):
        y = 2.7 + index * 0.86
        add_text(a2, 0.98, y, 1.0, 0.3, label, 12.5, NAVY, True, FONT_TITLE)
        add_text(a2, 2.0, y - 0.04, 4.0, 0.62, body, 13, TEXT, vertical=MSO_ANCHOR.TOP)
    add_line(a2, 6.55, 2.0, 6.55, 5.68, GRID, 1)
    add_text(a2, 6.92, 1.96, 5.3, 0.36, "SPENDER TYPE ACROSS ROUNDS", 12, BLUE_DARK, True, FONT_TITLE)
    add_line(a2, 6.92, 2.4, 12.15, 2.4, BLUE_MID, 1.2)
    right_definitions = [
        ("Frequent", "Type 2 in two or more rounds; other rounds may be Type 1 or Type 3."),
        ("Rare", "Type 2 in exactly one round; other rounds may be Type 1 or Type 3."),
        ("Never", "Type 1 or Type 3 in every round."),
    ]
    for index, (label, body) in enumerate(right_definitions):
        y = 2.7 + index * 0.9
        add_text(a2, 6.92, y, 1.35, 0.32, label, 13, NAVY, True, FONT_TITLE)
        add_text(a2, 8.25, y - 0.04, 3.9, 0.66, body, 12.6, TEXT, vertical=MSO_ANCHOR.TOP)
    set_source(a2, "Definitions follow the source deck's four-week health module and across-round classification.")
    duplicates.append(a2)

    a3 = clone_content(prs, 2, "Appendix | Spending size varies with frequency")
    add_text(a3, 0.92, 2.02, 4.35, 0.72,
             "Frequent spenders are more likely to report larger spending amounts than rare spenders.",
             15.5, TEXT, vertical=MSO_ANCHOR.TOP)
    add_text(a3, 0.92, 3.02, 4.35, 1.1,
             "Across all five countries, drugs and inpatient care represent the majority of health OOP spending.",
             15.5, TEXT, vertical=MSO_ANCHOR.TOP)
    add_picture_contained(a3, size_chart, 5.71, 1.92, 6.88, 4.27)
    set_source(a3, "Retained source chart: PDF p. 15. Rendered at 240 dpi; no plotted values were reconstructed.")
    duplicates.append(a3)

    a4 = clone_content(prs, 3, "Appendix | Annualization estimators")
    add_picture_contained(a4, method_crop, 0.95, 1.85, 11.4, 4.35)
    add_text(a4, 1.0, 6.24, 11.1, 0.32,
             "The panel estimate is the benchmark; cross-sectional alternatives are annualized from round-level observations.",
             11, MUTED, alignment=PP_ALIGN.CENTER)
    duplicates.append(a4)

    for index in range(5, 0, -1):
        slide_id = prs.slides._sldIdLst[index]
        relationship_id = slide_id.rId
        prs.part.drop_rel(relationship_id)
        prs.slides._sldIdLst.remove(slide_id)

    prs.save(OUTPUT)
    reopened = Presentation(OUTPUT)
    if len(reopened.slides) != 15:
        raise ValueError(f"Expected 15 slides, found {len(reopened.slides)}")
    for slide_number, slide in enumerate(reopened.slides, start=1):
        text = " ".join(shape.text for shape in slide.shapes if shape.has_text_frame)
        if "[Insert" in text or "[Presentation title]" in text:
            raise ValueError(f"Unreplaced template placeholder on slide {slide_number}")
    print(f"Saved {OUTPUT} with {len(reopened.slides)} editable slides")


if __name__ == "__main__":
    build_deck()
