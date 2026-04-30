// Empty thesis template for the Twente Student Conference on IT (TScIT)

#import "utacm-template.typ": *

#show: utacm.with(
  title: [_Your title here._],
  // An equals sign will be converted to a 'hair space' (\x200a)
  author: "J.=D. Doe",
  edition: (
    num: 0,
    date: datetime(day: 1, month: 1, year: 2002),
  ),
  copyright-year: "2025",
  keywords: (
    "empty", "thesis", "TScIT"
  ),
  // The abstract cannot be referenced as it does not have a section header
  abstract: [
    _#lorem(100)_
  ],
  // The teaser figure can be referenced with @fig:teaser
  // If you include a teaser figure, replace 'none' with:
  // (caption: [A caption is required], image: image("path/to/your/image.png"))
  teaserfigure: none,
  // Supports both a single string and an array of strings of reference files (BibTeX or Hayagriva)
  reference-files: "references.bib",
)

= Introduction <sec:intro>

/* Thesis content; the whole thing */

#heading(level: 1, numbering: none)[Use of Artificial Intelligence]

#pagebreak()
#references()

// Appendices after this point
#show: appendix

// If you want to go back to a single-column page for (some of) your appendices, put
// them in here:
//
// #[
// #set page(columns: 1)
// ]
