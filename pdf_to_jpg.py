import fitz

pdf = fitz.open("D:/Claude_CODE/Pint_of_science/_qa_render.pdf")
for i, page in enumerate(pdf, start=1):
    pix = page.get_pixmap(dpi=110)
    out = f"D:/Claude_CODE/Pint_of_science/slide-{i:02d}.jpg"
    pix.save(out)
    print(out)
