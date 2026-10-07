# Machine-readable export

Source: HFCS-Health OOP Frequency-Outline-DRAFT.docx

Contents:
- `document.json`: canonical structured representation in reading order
- `document.md`: human-readable plain-text representation
- `tables/`: one UTF-8 CSV per Word table
- `media/`: extracted embedded figures and images
- `comments.json`: reviewer comments
- `footnotes.json`: footnotes
- `metadata.json`: source metadata and SHA-256 checksum

Notes:
- Merged Word cells are repeated in CSV output to retain their visible labels.
- Complex Word equations are preserved as available text; visual formatting may not be fully represented.
- Track-change markup is represented through Word's current visible text.
