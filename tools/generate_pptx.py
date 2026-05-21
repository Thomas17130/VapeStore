import os
import re
from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_PARAGRAPH_ALIGNMENT
from pptx.dml.color import RGBColor

ROOT = os.path.dirname(os.path.dirname(__file__))
MD_PATH = os.path.join(ROOT, 'PRESENTATION_SLIDES.md')
OUT_PATH = os.path.join(ROOT, 'PRESENTATION.pptx')

def read_slides(md_path):
    with open(md_path, 'r', encoding='utf-8') as f:
        md = f.read()
    # Split on a line that is exactly '---'
    parts = re.split(r'\n-{3,}\n', md)
    return [p.strip() for p in parts if p.strip()]

def extract_title_and_body(slide_md):
    lines = slide_md.splitlines()
    title = None
    body_lines = []
    # Find first heading line
    for i, line in enumerate(lines):
        if line.strip().startswith('#') or line.strip().startswith('%'):
            # remove leading # or % and whitespace
            title = re.sub(r'^[#%]+\s*', '', line).strip()
            body_lines = lines[i+1:]
            break
    if title is None:
        # fallback: first non-empty line
        for i, line in enumerate(lines):
            if line.strip():
                title = line.strip()
                body_lines = lines[i+1:]
                break
    if title is None:
        title = ''
        body_lines = lines
    return title, '\n'.join(body_lines).strip()

def find_images(text):
    # markdown image syntax ![alt](path)
    return re.findall(r"!\[[^\]]*\]\(([^)]+)\)", text)

def split_code_blocks(text):
    # returns list of (type, content) where type is 'text' or 'code' or 'image'
    parts = []
    code_re = re.compile(r'```(.*?)\n(.*?)```', re.S)
    idx = 0
    for m in code_re.finditer(text):
        pre = text[idx:m.start()].strip()
        if pre:
            parts.append(('text', pre))
        lang = m.group(1).strip()
        code = m.group(2).rstrip()
        parts.append(('code', code))
        idx = m.end()
    tail = text[idx:].strip()
    if tail:
        parts.append(('text', tail))
    return parts

prs = Presentation()
blank_layout = prs.slide_layouts[6]  # blank

slides = read_slides(MD_PATH)
for s in slides:
    title, body = extract_title_and_body(s)
    imgs = find_images(body)
    # If the slide contains a single image and little other text, create an image slide
    non_image_body = re.sub(r"!\[[^\]]*\]\([^)]+\)", '', body).strip()
    if imgs and (not non_image_body):
        slide = prs.slides.add_slide(blank_layout)
        img_path = imgs[0]
        # resolve relative path
        img_abspath = os.path.join(ROOT, img_path)
        if os.path.exists(img_abspath):
            # place image centered, max width 9in
            pic = slide.shapes.add_picture(img_abspath, Inches(0.6), Inches(1.0), width=Inches(9))
        else:
            # fallback to text
            tx = slide.shapes.add_textbox(Inches(1), Inches(1), Inches(8), Inches(5))
            tf = tx.text_frame
            tf.text = f"Image not found: {img_path}"
    else:
        slide = prs.slides.add_slide(blank_layout)
        # title
        if title:
            tx = slide.shapes.add_textbox(Inches(0.5), Inches(0.2), Inches(9), Inches(1))
            tf = tx.text_frame
            p = tf.paragraphs[0]
            p.text = title
            p.font.size = Pt(28)
            p.font.bold = True
            p.alignment = PP_PARAGRAPH_ALIGNMENT.LEFT
        # body
        if body:
            parts = split_code_blocks(body)
            top = Inches(1.2)
            left = Inches(0.6)
            width = Inches(9)
            height = Inches(5)
            tx = slide.shapes.add_textbox(left, top, width, height)
            tf = tx.text_frame
            tf.word_wrap = True
            first = True
            for typ, content in parts:
                if typ == 'text':
                    # split into paragraphs by blank lines
                    for para in [p.strip() for p in content.split('\n\n') if p.strip()]:
                        p = tf.add_paragraph() if not first else tf.paragraphs[0]
                        first = False
                        # replace markdown lists
                        para = re.sub(r"^\s*-\s+", u'• ', para)
                        # remove any remaining markdown links syntax [text](link)
                        para = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", para)
                        p.text = para
                        p.font.size = Pt(14)
                elif typ == 'code':
                    # add a paragraph with monospaced font
                    p = tf.add_paragraph()
                    p.text = content
                    p.font.name = 'Courier New'
                    p.font.size = Pt(10)
                    p.font.color.rgb = RGBColor(0x22, 0x22, 0x22)
                    p.level = 1
            # if there are images referenced inline, add them below the text
            for img_path in imgs:
                img_abspath = os.path.join(ROOT, img_path)
                if os.path.exists(img_abspath):
                    slide.shapes.add_picture(img_abspath, Inches(6.5), Inches(2.5), width=Inches(3))

prs.save(OUT_PATH)
print('Saved', OUT_PATH)
