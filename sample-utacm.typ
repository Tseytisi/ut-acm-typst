// Twente Student Conference on IT (TScIT)
// Custom version of the sample-authordraft.tex file where
// the text's contents actually describe the UT's version of
// the template, instead of the original ACM template.
// Also talks about both LaTeX and Typst, as opposed to just LaTeX.
#import "utacm-template.typ": *
#import "@preview/metalogo:1.2.0": LaTeX, TeX

// Used as a variable in case you want to make it pretty
#let typst = [Typst]

// TODO
// Add appendix info

#show: utacm.with(
  title: [Twente Student Conference on IT Thesis Formatting Guidelines],
  // An equals sign will be converted to a 'hair space' (\x200a)
  author: "J.=D. Doe", 
  edition: (
    num: 0,
    date: datetime(day: 1, month: 1, year: 2002),
  ),
  copyright-year: "2025",
  keywords: (
    "sample", "thesis", "TScIT", "formatting"
  ),
  abstract: [
    This document serves as a thesis template sample, and covers the correct
    formatting guidelines for a bachelor's thesis for the Twente Student
    Conference on IT (TScIT) of the University of Twente. Alongside guidelines,
    this document includes advice on how to most effectively use the LaTeX and
    Typst templates and their built-in functionality.
  ],
  teaserfigure: (
    caption: [It is optional to include a so-called 'teaser figure'],
    image: image("./img/sampleteaser.svg")
  ),
  reference-files: ("software.bib",),
  allow-missing-references: true
)

= Introduction <sec:intro>
The _proceedings_ are the records of the conference. The University of Twente
hopes to give these conference by-products a single, high-quality appearance.
To do this, we ask that authors follow some simple guidelines. In essence, we
ask you to make your paper look exactly like this document. The easiest way to
do this is simply to download a template and replace the content with your own
material. There are #LaTeX, #typst and Microsoft Word templates available.

= Page Size <sec:pagesize>
All material on each page should fit within a rectangle centred on the page,
beginning 2.80 cm from the top of the page and ending 3.50 cm from the bottom.
The left and right margins should be 1.82 cm. The text should be in two 8.18 cm
columns with a .83 cm gutter. Page format is International A4.

= Typeset text
== Normal or body text
Please use the provided 'Linux Libertine O' font in a 9-point size. Please use sans-serif or
non-proportional fonts only for special purposes, such as distinguishing source
code text. If the font cannot be loaded or is not available, try the font named
Computer Modern Roman. Right margins should be justified, not ragged.

Specific fonts for math and monospace text have not been defined. The
recommended monospace font is 'Linux Libertine Mono O' provided with the font
files. If another monospace font is desired, 'Inconsolata' can be used. The
recommended math font is 'New Computer Modern Math', though this can be changed
if preferred.

== Title and authors
The title (Linux Biolinum 17-point), authors' names (Linux Biolinum 
12-point) and affiliations (Linux Biolinum 10-point) run across the full 
width of the page. The author and affiliation appear on the same line.
Both lines are left-aligned.

== First Page Copyright Notice
Please leave the Copyright Notice on the first page as it is but 
change the date and the number of the conference, if necessary.

== Subsequent pages
For pages other than the first page, start at the top of the page, and 
continue in double-column format. The two columns on the last page 
should be as close to equal length as possible.

#{
  show table.cell.where(y: 0): strong
  figure(
    caption: [Table captions should be placed above the table],
    table(
      columns: 4,
      table.header([Graphics], [Top], [In-between], [Bottom]),
      [Tables],   [End],  [Last],     [First],
      [Figures],  [Good], [Smaller],  [Very well],
    )
  )
}

== References and Citations
Footnotes should be Linux Libertine 8-point, and justified to the 
full width of the column.#footnote[A footnote in 8-point Linux Libertine.]

Use the "ACM Reference format" for references - that is, a numbered list at the
end of the article, ordered alphabetically and formatted accordingly. See
examples of some typical reference types, in the new "ACM Reference format", at
the end of this document. Within this template, use the style named references
for the text. Acceptable abbreviations, for journal names, can be found here:
#link("http://library.caltech.edu/reference/abbreviations/"). In #typst, the
bibliography preset is called 'association-for-computing-machinery'. In #LaTeX,
use the provided `ACM-Reference-format.bst` file.

The references are in 8-point, but that section is ragged right. References
should be published materials accessible to the public. Internal technical
reports may be cited only if they are easily accessible (i.e. you can give the
address to obtain the report within your citation) and may be obtained by any
reader. Proprietary information may not be cited. Private communications should
be acknowledged, not referenced (e.g., "[Robertson, personal communication]"). 

References should be put in alphabetical order. All citations need to be
complete, including authors/organisation, title of publication, where it is
published, and date.

=== Missing Citations
While writing the paper, you may reference works that have not yet been included
in your BibTeX file(s). #LaTeX will replace a missing reference with a question
mark, but #typst will halt compilation.

In the #typst template, support for missing references has been added. It can
be enabled in the template options, but it is recommended to instead invoke
the #typst compiler with the option #box[`--input allow-missing-references=true`].
This way, you are more aware this option is enabled, and you can disable it
before any important hand-in. A missing reference will show up like this~@missing-reference.

= Page Numbering, Headers and Footers
All pages have a simple footer, consisting of a single page number,
centre-aligned. All pages but the first have a header. The header is not
constant: the header on pages with even page numbers contain the short-form of
the TScIT header on the left, and the short name of the author on the right.
Pages with an odd page number, with exception of the first page, contain the
short-form TScIT header on the right instead, and have the full title of the
thesis on the left.

= Figures / Captions
Place Tables/Figures/Images in text as close to the reference as possible 
(See @fig:abc). It may extend across both columns. 

#figure(
  image("img/fly2.svg"),
  caption: [Insert caption to place below figure.]
) <fig:abc>

Captions should be Linux Biolinum 8-point. They should be numbered (e.g.,
"Table 1" or "Fig. 2"), please note that the word for Table is spelled out, and
Figure is abbreviated in captions. (References to figures do have "Figure"
spelled fully, see @sec:refs). Figure's captions should be centred beneath the
image or picture, and Table captions should be centred above the table body.

= Sections
The heading of a section should be in Linux Biolinum 10-point in
all-capitals flush left with an additional 6 points of white space above the
section head. Sections and subsequent sub-sections should be numbered and
flush left. For a section head and a subsection head together (such as Section
3 and Subsection 3.1), use no additional space above the subsection head.

== Subsections
The heading of subsections should be in Linux Biolinum 10-point with only the
initial letters capitalized. (Note: For subsections, a word like the or a is
not capitalized unless it is the first word of the header.)

=== Subsubsections
The heading for subsubsections should be in-line in Linux Libertine 9-point
italic and 6 points of white space above the subsubsection head. For
subsubsection headers, words are capitalised as they would be in the regular
text body.

= Type Changes and Special Characters
We have already seen several typeface changes in this sample. You can indicate
italicised words or phrases in your text with the command `\textit` in #LaTeX
or `_..._` in #typst\; emboldening with the command `\textbf` or `*...*` and
typewriter-style (for instance, for computer code) with `\texttt` or
#raw("`...`"). But remember, you do not have to indicate type-style changes
when such changes are part of the _structural_ elements of your article; for
instance, the heading of this section is printed in the heading font, Linux
Biolinum#footnote[A third footnote, here. Let's make this a rather short one to
  see how it looks.], but that is handled by the template.

You can use whatever symbols, accented characters, or non-English characters
you need#footnote[A fourth, and last, footnote.] anywhere in your document; you
can find a complete list of what is available in the _#LaTeX User's
Guide_~@Lamport:LaTeX.

== Math Equations
You may want to display math equations in three distinct styles:
in-line, numbered or non-numbered display. Each of the three are
discussed in the next sections.

=== In-line (In-text) Equations
A formula that appears in the running text is called an in-line or in-text
formula. It is produced by `$...$` in #typst and the *math* environment in
#LaTeX, which can be invoked with the usual `\begin . . . \end` construction or
with the short form `$. . .$`. You can use any of the symbols and structures,
from $alpha$ to $omega$, available in #LaTeX~@Lamport:LaTeX; this section will
simply show a few examples of in-text equations in context. Notice how this
equation: $lim_(n arrow.r oo) x=0$, set here in in-line math style, looks
slightly different when set in display style. (See next section).

=== Display Equations
A numbered display equation -- one set off by vertical space from the text and
centred horizontally -- is produced by adding spaces between the
`$`-characters and the math body in #typst, or the *equation* environment in
#LaTeX. An unnumbered display equation is produced by wrapping the in-line or
display equation in the `displaymath` function in #typst, and with the
*displaymath* environment in #LaTeX.

Again, in either case, you can use any of the symbols and structures
available in #LaTeX; this section will just give a couple of examples of
display equations in context. First, consider the equation, shown as an in-line
equation above:
$ lim_(n arrow.r oo) x = 0 $ 
Notice how it is formatted somewhat differently in the *equation* environment.
Now, we'll enter an unnumbered equation: 
#displaymath[$sum_(i = 0)^(oo) x + 1$] 
and follow it with another numbered equation:
$ sum_(i = 0)^oo x_i = integral_0^(pi + 2) f $
just to demonstrate #typst's and #LaTeX's able handling of numbering.

== Citations <sec:cites>
Citations to articles~@bowman:reasoning @clark:pct @braams:babel
@herlihy:methodology, conference proceedings~@clark:pct or
books~@salas:calculus @Lamport:LaTeX listed in the References section of your
article will occur throughout the text of your thesis. The citation is
separated from the text by a non-breaking space, in both #typst and #LaTeX
available with `~`. The citation appears between the text and any punctuation
that may follow the word.

You should use BibTeX to automatically produce this bibliography; you simply
need to insert one of several citation commands with a key of the item cited in
the proper location in the source file~@Lamport:LaTeX. The key is a short
reference you invent to uniquely identify each work; in this sample document,
the key is the first author's surname and a word from the title. This
identifying key is included with each item in the `.bib` file for your article.

The details of the construction of the `.bib` file are beyond the scope of this
sample document, but exhaustive details can be found in the _#LaTeX User's
Guide_~@Lamport:LaTeX.

This article shows only the plainest form of the citation command, using `@` in
#typst and `\cite` in #LaTeX. This is what is stipulated in the SIGS style
specifications. No other citation format is endorsed or supported.

For #typst only, a more modern Hayagriva `.yml` bibliography document can be
used instead of a `.bib` file, though websites may not yet support exporting
citations to this format. You can use multiple files, and any combination of
`.yml` and `.bib` files, at the same time by passing a list of filenames
to the `reference-files` template parameter.

== References <sec:refs>
Most if not all figures and tables should be referenced from within the text.
In #LaTeX, you can add a label to a `figure` or `table` using the `\label{fig:key}`
command inside the environment. In #typst, use the `<fig:key>` syntax on the same
line as the closing bracket of the `figure` function.

You can then reference these figures from the text using `\ref{fig:key}` in #LaTeX.
#typst uses the same syntax as citations, so the figure is referenced with `@fig:key`.

== Tables
Because tables cannot be split across pages, the best placement for them is
typically the top of the page nearest their initial cite. To ensure this proper
"floating" placement of tables, use the environment *table* to enclose the
table's contents and the table caption in #LaTeX. For #typst, place the table
inside a regular `figure`. The contents of the table itself must go in the
*tabular* environment in #LaTeX, to be aligned properly in rows and columns,
with the desired horizontal and vertical rules. Again, detailed instructions on
*tabular* material is found in the _#LaTeX User's Guide_.

Immediately following this sentence is the point at which @fig:t1
is included in the input file; compare the placement of the table
here with the table in PDF output of this document.

#[
#show table.cell.where(x: 2): it => align(left, it)
#figure(
  caption: [Frequency of Special Characters],
  table(
    columns: 3,
    [Non-English or Math], [Frequency], [Comments],
    [Ø],          [1 in 1,000],   [For Swedish names],
    [$pi$],       [1 in 5],       [Common in math],
    [\$],         [4 in 5],       [Used in business],
    [$Psi^2_1$],  [1 in 40,000],  [Unexplained usage],
  )
) <fig:t1>
]

To set a wider table, which takes up the whole width of the page's live area,
use the environment *table\** in #LaTeX to enclose the table's contents and the
table caption. In #typst, use the `fullwidthfigure` function. As with a
single-column table, this wide table will "float" to a location deemed more
desirable. Immediately following this sentence is the point at which @fig:t2 is
included in the input file; again, it is instructive to compare the placement
of the table here with the table in the PDF output of this document.

#fullwidthfigure(
  caption: [Some Typical Commands],
  {
    // Specific formatting for this table
    show table.cell: it => {
      if it.x > 1 {
        align(left, it)
      } else {
        align(center, it)
      }
    }
    table(
      columns: 3,
      [Command], [A Number], [Comments],
      [`\alignauthor`], [100], [Author alignment],
      [`\numberofauthors`], [200], [Author enumeration],
      [`\table`], [300], [For tables],
      [`\table*`], [400], [For wider tables],
    )
  }
) <fig:t2>

== Figures
Like tables, figures cannot be split across pages; the best placement for them
is typically the top or the bottom of the page nearest their initial cite. To
ensure this proper "floating" placement of figures, use the environment
*figure* in #LaTeX to enclose the figure and its caption. In #typst, both figures
and tables use the `figure` function.

The original version of this document contained *.eps* and *.ps* files to be
displayable with #LaTeX. #typst does not yet support these image types, so they have
been converted to *.svg* files.

#figure(
  caption: [A sample black and white graphic (.svg format).],
  image("./img/fly.svg")
) <fig:fly>

#figure(
  caption: [A sample black and white graphic (.svg format) that has been resized],
  image(height: 1in, width: 1in, "./img/fly.svg")
)

As was the case with tables, you may want a figure that spans two columns. To
do this, and still to ensure proper "floating" placement of tables, use the
environment *figure\** in #LaTeX to enclose the figure and its caption. And
don't forget to end the environment with `{figure*}`, not `{figure}`! #typst
uses the `fullwidthfigure` function again.

#fullwidthfigure(
  caption: [A sample black and white graphic (.svg format) that needs to span two columns of text.],
  image("./img/flies.svg", width: 40%)
)

== Lists and Enumerations
In your thesis, you may wish to use ordered lists, also known as enumerations,
and unordered lists. In #LaTeX these are created using the *enumerate* and *itemize*
environments respectively, where each item starts with the `\item` command.
In #typst, prepend each item of an enumeration with `+`, and each item of an
itemisation with `-`.

Multiple levels can be used. In #LaTeX this is done by creating another
environment inside the current one. In #typst, increase the indentation of the
`+` or `-` character by two spaces. The maximum depth for both list types is four
levels.

You may use unordered lists as sub-levels of ordered lists, and vice versa.

Below is an example of both lists used together:

+ Ordered list
+ Or an enumeration
  + One level deeper
    - An unordered sub-list
    - With a friend

And examples of the 'marks' used for both list types:

- Item level 1, regular bullet 
  - Item level 2, en-dash
    - Item level 3, asterisk
      - Item level 4, small bullet

+ Enum level 1: 1, 2, 3, 4...
  + Enum level 2: a, b, c, d...
    + Enum level 3: i, ii, iii, iv...
      + Enum level 4: A, B, C, D...

Note that the indentation levels of both types are not the same. For unordered lists,
the first level is indented 14 pt., and the sub-level marks start at the same indentation
as the body of the previous level.

For ordered lists, all levels are indented 10 pt. The mark of a sub-level starts where
the body would otherwise start, and then get the additional 10 pt. indentation where
unordered lists get no additional indentation.

== Theorem-like Constructs
Other common constructs that may occur in your article are the forms for
logical constructs like theorems, axioms, corollaries and proofs. The #LaTeX
environments listed below have the same function name in #typst. For example,
an environment named `x` can be used in #LaTeX with `\begin{x} ... \end{x}`,
and in #typst with `#x[...]`. There are three forms: `theorem`, `definition`
and `proof`. Perhaps the clearest and easiest way to distinguish them is to
compare the two in the output of this sample document:

This uses the `theorem` environment:

#theorem[
  Let $f$ be continuous on $[a,b]$. If $G$ is an antiderivative for
  $f$ on $[a,b]$, then
  #displaymath[$integral^b_a f(t) d t = G(b) - G(a).$]
] <fig:theorem1>

The other uses the `definition` environment:

#definition[
  If $z$ is irrational, then by $e^z$ we mean the unique number
  which has logarithm $z$: #displaymath[$log e^z = z$]
] <fig:definition1>

The last one uses the `proof` environment:

#proof[
  Suppose on the contrary there exists a real number $L$ such that
  #displaymath[$
    lim_(x -> oo) f(x)/g(x) = L.
  $]
  Then
  #displaymath[$
    l = lim_(x -> c) f(x) = lim_(x -> c) [ g x
    dot f(x)/g(x) ] = lim_(x -> c) g(x)
    dot lim_(x -> c) f(x)/g(x) = 0 dot L = 0,
  $]
  which contradicts our assumption that $l eq.not 0$.
]

Note that theorems and definitions are numbered, and follow the same counter.
The counter starts with the number of the current section, and counts up for
every theorem or definition. The counter behaviour does not change whether the
theorem or definition is inside a subsection or subsubsection. Theorems like
@fig:theorem1 and definitions like @fig:definition1 can be referenced like
figures. Proofs are not numbered and can therefore not be referenced on their
own.

= Hand-in
All paper hand-ins: proposal, draft, final and camera-ready versions,
have to be in the Portable Document Format (PDF).

If your final paper is accepted, you are allowed to present your research at
the Twente Student Conference on IT. After the conference, you must upload
your thesis to University of Twente Student Thesis library. For this you
must upload specifically in the PDF/A format. In #typst, it is possible
to do this by passing the `--pdf-standard a-2b` flag to the compiler.

= Conclusions
This paragraph will end the body of this sample document. Remember
that you might still have Acknowledgements or Appendices; brief
samples of these follow. There is still the Bibliography to deal
with; and we will make a disclaimer about that here: with the
exception of the reference to the #LaTeX book, the citations in
this paper are to articles which have nothing to do with the
present subject and are used as examples only.

#heading(level: 1, numbering: none)[Acknowledgements]
This section is optional; it is a location for you to acknowledge grants,
funding, editing assistance and what have you. In the present case, for
example, the authors would like to thank no one as I've rewritten this document
entirely myself.

#heading(level: 1, numbering: none)[Use of Artificial Intelligence]
Make sure to include a statement on the use of AI in accordance with the
current rules on its use of both the course and the University of Twente in
general, even if you did not use AI. For this document, the author has made no
use of AI tools to edit this document. ChatGPT was used a few times to
troubleshoot the Typst template created for TScIT, though no text or code from
any generative AI was copied into any of the documents.

#pagebreak()
#references()

// Appendices after this point
#show: appendix

= Headings in Appendices
The rules about hierarchical headings discussed above for the body of the
article are different in the appendices. In the *appendix* environment, the
command *section* is used to indicate the start of each Appendix, with
alphabetic order designation (i.e. the first is A, the second B, etc.) and a
title (if you include one). So, if you need hierarchical structure _within_ an
Appendix, start with *subsection* as the highest level. Here is an outline of
the body of this document in Appendix-appropriate form:

== Appendix A.1
Sample text.

== Appendix A.2
Sample text.

=== Appendix A.2.1 <appendix:prev>
Sample text. The body of this section is inline with its heading.

==== Unnumbered subsection of @appendix:prev
This is the body of the unnumbered subsection. As shown, references to numbered
sections inside the appendix automatically receive the correct label.

= Appendix B
Sample text.
