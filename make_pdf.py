#!/usr/bin/env python3
"""Convert SYNOPSIS.md to NetraX_Synopsis.pdf for MCA Project Report."""

import re
from reportlab.lib.pagesizes import A4
from reportlab.lib.units import mm
from reportlab.lib import colors
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_CENTER, TA_JUSTIFY, TA_LEFT
from reportlab.platypus import (
    BaseDocTemplate, PageTemplate, Frame, Paragraph, Spacer,
    PageBreak, HRFlowable, ListFlowable, ListItem
)

MM_TO_PT = 2.83464567
PAGE_W, PAGE_H = A4
LM_PT = 1.25 * 25.4 * MM_TO_PT
RM_PT = 1.0 * 25.4 * MM_TO_PT
TM_PT = 1.0 * 25.4 * MM_TO_PT
BM_PT = 1.0 * 25.4 * MM_TO_PT
FRAME_W = PAGE_W - LM_PT - RM_PT
FRAME_H = PAGE_H - TM_PT - BM_PT


def st(name, **kw):
    base = dict(fontName="Times-Roman", fontSize=12, leading=18,
                alignment=TA_JUSTIFY, spaceAfter=6, textColor=colors.black)
    base.update(kw)
    return ParagraphStyle(name, **base)


title_style = st("title", fontName="Times-Bold", fontSize=20, leading=24,
                 alignment=TA_CENTER, spaceAfter=18)
subtitle_style = st("subtitle", fontName="Times-Bold", fontSize=14, leading=17,
                    alignment=TA_CENTER, spaceAfter=10)
student_style = st("student", fontName="Times-Bold", fontSize=16, leading=19,
                   alignment=TA_CENTER, spaceAfter=6)
university_style = st("university", fontName="Times-Bold", fontSize=16, leading=19,
                      alignment=TA_CENTER, spaceAfter=6)
chapter_style = st("chapter", fontName="Times-Bold", fontSize=14, leading=17,
                   alignment=TA_CENTER, spaceBefore=6, spaceAfter=12)
section_style = st("section", fontName="Times-Bold", fontSize=12, leading=15,
                   alignment=TA_LEFT, spaceBefore=10, spaceAfter=6)
subsection_style = st("subsection", fontName="Times-Bold", fontSize=12, leading=15,
                      alignment=TA_LEFT, spaceBefore=8, spaceAfter=4,
                      leftIndent=20)
body_style = st("body", fontSize=12, leading=18)


def bold_italic_segments(text):
    text = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", text)
    text = re.sub(r"\*(.+?)\*", r"<i>\1</i>", text)
    return text


def parse_md_to_flowables(md_text):
    lines = md_text.split("\n")
    flowables = []
    i = 0
    n = len(lines)
    while i < n:
        line = lines[i]
        stripped = line.strip()
        if stripped == "":
            flowables.append(Spacer(1, 6))
            i += 1
            continue
        if stripped in ("---", "==="):
            flowables.append(HRFlowable(width="100%", thickness=0.7,
                                        color=colors.black, spaceBefore=4,
                                        spaceAfter=8))
            i += 1
            continue
        m = re.match(r"^#\s+(.+)", stripped)
        if m:
            flowables.append(Spacer(1, 10))
            flowables.append(Paragraph(bold_italic_segments(m.group(1).strip()), chapter_style))
            flowables.append(Spacer(1, 6))
            i += 1
            continue
        m = re.match(r"^##\s+(.+)", stripped)
        if m:
            flowables.append(Paragraph(bold_italic_segments(m.group(1).strip()), section_style))
            i += 1
            continue
        m = re.match(r"^###\s+(.+)", stripped)
        if m:
            flowables.append(Paragraph(bold_italic_segments(m.group(1).strip()), subsection_style))
            i += 1
            continue
        if stripped.startswith("- "):
            items = []
            while i < n and lines[i].strip().startswith("- "):
                items.append(ListItem(Paragraph(bold_italic_segments(lines[i].strip()[2:].strip()), body_style),
                                      leftIndent=14))
                i += 1
            flowables.append(ListFlowable(items, bulletType="bullet", start="circle",
                                          leftIndent=14, spaceAfter=6))
            continue
        m = re.match(r"^\d+\.\s+(.+)", stripped)
        if m:
            items = []
            while i < n and re.match(r"^\d+\.\s+", lines[i].strip()):
                items.append(ListItem(Paragraph(bold_italic_segments(re.sub(r"^\d+\.\s+", "", lines[i].strip())), body_style),
                                      leftIndent=18))
                i += 1
            flowables.append(ListFlowable(items, bulletType="1", leftIndent=18, spaceAfter=6))
            continue
        para_lines = []
        while i < n and lines[i].strip() != "" \
                and not re.match(r"^#{1,3}\s+", lines[i].strip()) \
                and not lines[i].strip().startswith("- ") \
                and not re.match(r"^\d+\.\s+", lines[i].strip()) \
                and lines[i].strip() not in ("---", "==="):
            para_lines.append(lines[i])
            i += 1
        if para_lines:
            para_text = " ".join(p.strip() for p in para_lines)
            flowables.append(Paragraph(bold_italic_segments(para_text), body_style))
    return flowables


def footer(canvas, doc):
    canvas.saveState()
    if doc.page > 1:
        canvas.setFont("Times-Roman", 10)
        canvas.drawCentredString(PAGE_W / 2.0, 18, str(doc.page))
    canvas.restoreState()


def main():
    md_path = r"C:\drishti-ai\source\drishti_ai\SYNOPSIS.md"
    pdf_path = r"C:\drishti-ai\source\drishti_ai\NetraX_Synopsis.pdf"

    with open(md_path, "r", encoding="utf-8") as f:
        md_text = f.read()

    doc = BaseDocTemplate(pdf_path, pagesize=A4,
                          leftMargin=LM_PT, rightMargin=RM_PT,
                          topMargin=TM_PT, bottomMargin=BM_PT,
                          title="NetraX - MCA Project Synopsis",
                          author="MCA Student")

    frame = Frame(LM_PT, BM_PT, FRAME_W, FRAME_H, id="main")
    doc.addPageTemplates([PageTemplate(id="page", frames=[frame], onPage=footer)])

    flowables = []

    # Title page
    flowables.append(Spacer(1, 60))
    flowables.append(Paragraph("SYNOPSIS", title_style))
    flowables.append(Spacer(1, 10))
    flowables.append(Paragraph("PROJECT REPORT", subtitle_style))
    flowables.append(Spacer(1, 26))
    flowables.append(Paragraph(
        "NetraX - Next-Generation AI Vision and Voice Assistant for Visually Impaired People",
        title_style))
    flowables.append(Spacer(1, 26))
    flowables.append(Paragraph(
        "A Project Report Submitted<br/>"
        "in Partial Fulfillment of the Requirements<br/>"
        "for the Degree of", subtitle_style))
    flowables.append(Spacer(1, 10))
    flowables.append(Paragraph(
        "MASTER OF COMPUTER APPLICATIONS<br/>(Integrated)", university_style))
    flowables.append(Spacer(1, 10))
    flowables.append(Paragraph("by",
                               st("by", fontName="Times-Bold", fontSize=14,
                                  leading=17, alignment=TA_CENTER, spaceAfter=6)))
    flowables.append(Spacer(1, 6))
    flowables.append(Paragraph("[Name of Student]<br/>(Enrollment no. xxxxxxxxx)<br/>(Roll no. xxxxxxxxx)<br/>(College Code 005)",
                               student_style))
    flowables.append(Spacer(1, 26))
    flowables.append(Paragraph("Under the Guidance of", student_style))
    flowables.append(Spacer(1, 6))
    flowables.append(Paragraph("[Name of Guide]<br/>[Designation]", student_style))
    flowables.append(Spacer(1, 30))
    flowables.append(Paragraph("Raja Balwant Singh Management Technical Campus, Agra",
                               university_style))
    flowables.append(Spacer(1, 10))
    flowables.append(Paragraph("Faculty of P.G. Degree in Computer Application",
                               st("faculty", fontName="Times-Bold", fontSize=12,
                                  leading=15, alignment=TA_CENTER, spaceAfter=6)))
    flowables.append(Spacer(1, 10))
    flowables.append(Paragraph("RAJA BALWANT SINGH MANAGEMENT TECHNICAL CAMPUS, AGRA",
                               university_style))
    flowables.append(Spacer(1, 14))
    flowables.append(Paragraph("Dr. A. P. J. ABDUL KALAM TECHNICAL UNIVERSITY "
                               "(Formerly Uttar Pradesh Technical University) LUCKNOW",
                               university_style))
    flowables.append(Spacer(1, 14))
    flowables.append(Paragraph("December, 2026",
                               st("month", fontName="Times-Bold", fontSize=14,
                                  leading=17, alignment=TA_CENTER, spaceAfter=6)))
    flowables.append(PageBreak())

    body_md = md_text
    chap_idx = body_md.find("\n# ")
    if chap_idx == -1:
        chap_idx = body_md.find("# ")
    if chap_idx != -1:
        body_md = body_md[chap_idx + 1:]

    flowables.extend(parse_md_to_flowables(body_md))
    doc.build(flowables)
    print(f"PDF generated: {pdf_path}")


if __name__ == "__main__":
    main()
