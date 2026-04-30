// Twente Student Conference on IT (TScIT)
// Recreation of sample-authordraft.tex in the Typst typesetting language
// This document tries to, within reason, imitate the example "authordraft"
// file as much as possible.
//
// This is not the best way to view all features of the template.
// For that, please use `sample-utacm.typ` (or `.pdf`)

#import "utacm-template.typ": * 

#import "@preview/metalogo:1.2.0": LaTeX, TeX

// The authordraft file actually says 'Unversity' but I can't do that here without
// changing the template
#show: utacm.with(
  title: [Bachelor's Student Conference Proceedings Paper in LaTeX Template],
  author: "Author",
  edition: (
    num: 37,
    date: datetime(day: 8, month: 7, year: 2022)
  ),
  keywords: ("TScIT", "LaTeX", "typesetting", "misinformation"), // hehehe
  abstract: [In this paper, we describe the formatting guidelines for ACM SIG Proceedings.],
  teaserfigure: (caption: [Seattle Mariners at Spring Training, 2010.], image: image("./img/sampleteaser.svg")),
)

// WARNING: (Almost) none of the information in this document is correct, not
// even for the LaTeX template. This (Typst) document has been created to match
// the look of the example document as close as possible, with the original
// text contents, which means the actual facts differ from the information
// given in this document in nearly every way possible

// sample-authordraft.pdf does not use the included Linux Libertine Mono O font
// included with the font files for monospace (texttt) text, and instead uses
// 'inconsolata'. So to better match the original, we override the template's font.
#show raw: set text(font: "Inconsolata")

= Introduction
The _proceedings_ are the records of the conference. ACM hopes to give these
conference by-products a single, high-quality appearance. To do this, we ask
that authors follow some simple guidelines. In essence, we ask you to make your
paper look exactly like this document. The easiest way to do this is simply to
down-load a template and replace the content with your own material.

= Page size
All material on each page should fit within a rectangle centered on 
the page, beginning 2.54 cm (1") from the top of the page and ending 
with 2.54 cm (1") from the bottom.  The right and left margins should be 
1.9 cm (.75").  The text should be in two 8.18 cm columns with a .83 cm 
(.33") gutter. Page format is International A4.

= Typeset text
== Normal or body text
Please use a 9-point Times Roman font, or other Roman font with 
serifs, as close as possible in appearance to Times Roman in which 
these guidelines have been set. The goal is to have a 9-point text, 
as you see here. Please use sans-serif or non-proportional fonts 
only for special purposes, such as distinguishing source code text. 
If Times Roman is not available, try the font named Computer Modern
Roman. On a Macintosh, use the font named Times. Right margins 
should be justified, not ragged.

== Title and authors
The title (Helvetica 18-point bold), authors' names (Helvetica 
12-point) and affiliations (Helvetica 10-point) run across the full 
width of the page - one column wide. We also recommend an  e-mail 
address (Helvetica 12-point). See the top of this page for three 
addresses. If only one address is needed, center all address text. 
For two addresses, use two centered tabs, and so on.

== First Page Copyright Notice
Please leave the Copyright Notice on the first page as it is but 
change the date and the number of the conference, if necessary.

== Subsequent pages
For pages other than the first page, start at the top of the page, and 
continue in double-column format.  The two columns on the last page 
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
Footnotes should be Times New Roman 9-point, and justified to the 
full width of the column.#footnote[A footnote in 9-point Times New Roman.]

Use the "ACM Reference format" for references - that is, a numbered 
list at the end of the article, ordered alphabetically and formatted 
accordingly. See examples of some typical reference types, in the new 
"ACM Reference format", at the end of this document. Within this 
template, use the style named references for the text. Acceptable 
abbreviations, for journal names, can be found here: 
http://library.caltech.edu/reference/abbreviations/

The references are also in 9 pt., but that section (see Section 7) is 
ragged right. References should be published materials accessible to 
the public. Internal technical reports may be cited only if they are 
easily accessible (i.e. you can give the address to obtain the report 
within your citation) and may be obtained by any reader. Proprietary
information may not be cited. Private communications should be 
acknowledged, not referenced  (e.g., "[Robertson, personal communication]"). 

References should be put in alphabetical order. All citattions need to be completer, including authors/organisation, title of publication, where it is published, and date.

= Page Numbering, Headers and Footers
Do not include headers, footers or page numbers in your submission. 
These will be added when the publications are assembled.

= Figures / Captions
Place Tables/Figures/Images in text as close to the reference as possible 
(See @fig:abc).  It may extend across both columns. 

// The original image is EPS, but Typst does not support this (yet)
// Support has been requested in this ticket (https://github.com/typst/typst/issues/1589)
#figure(
  image("img/fly2.svg"),
  caption: [Insert caption to place below figure.]
) <fig:abc>

Captions should be Times New Roman 9-point bold.  They should be numbered
(e.g., "Table 1" or "Figure 2"), please note that the word for Table and Figure
are spelled out. Figure's captions should be centered beneath the image or
picture, and Table captions should be centered above the table body.

= Sections
The heading of a section should be in Times New Roman 12-point bold in
all-capitals flush left with an additional 6-points of white space above the
section head. Sections and subsequent sub-sections should be numbered and
flush left. For a section head and a subsection head together (such as Section
3 and subsection 3.1), use no additional space above the subsection head.

== Subsections
The heading of subsections should be in Times New Roman 12-point bold with only
the initial letters capitalized. (Note: For subsections and subsubsections, a
word like the or a is not capitalized unless it is the first word of the
header.)

=== Subsubsections
The heading for subsubsections should be in Times New Roman 11-point italic
with initial letters capitalized and 6-points of white space above the
subsubsection head.

= Type Changes and Special Characters
We have already seen several typeface changes in this sample. You can indicate
italicized words or phrases in your text with the command `\textit`;
emboldening with the command `\textbf` and typewriter-style (for instance, for
computer code) with `\texttt`.  But remember, you do not have to indicate
typestyle changes when such changes are part of the _structural_ elements of
your article; for instance, the heading of this subsection will be in a sans
serif#footnote[A third footnote, here. Let's make this a rather short one to
  see how it looks.] typeface, but that is handled by the document class file.
Take care with the use of#footnote[A fourth, and last, footnote.] the curly
braces in typeface changes; they mark the beginning and end of the text that is
to be in the different typeface.

You can use whatever symbols, accented characters, or non-English
characters you need anywhere in your document; you can find a
complete list of what is available in the _#LaTeX User's
Guide_~@Lamport:LaTeX.

== Math Equations
You may want to display math equations in three distinct styles:
inline, numbered or non-numbered display. Each of the three are
discussed in the next sections.

=== Inline (In-text) Equations
A formula that appears in the running text is called an inline or in-text
formula.  It is produced by the *math* environment, which can be invoked with
the usual `\begin . . . \end` construction or with the short form `$. . .$`.
You can use any of the symbols and structures, from $alpha$ to $omega$,
available in #LaTeX~@Lamport:LaTeX; this section will simply show a few examples
of in-text equations in context. Notice how this equation: $lim_(n arrow.r oo)
x=0$, set here in in-line math style, looks slightly different when set in
display style.  (See next section).

=== Display Equations
A numbered display equation -- one set off by vertical space from
the text and centered horizontally -- is produced by the
*equation* environment. An unnumbered display equation is
produced by the *displaymath* environment.

Again, in either environment, you can use any of the symbols and
structures available in #LaTeX; this section will just give a
couple of examples of display equations in context. First,
consider the equation, shown as an inline equation above:
$ lim_(n arrow.r oo) x = 0 $
Notice how it is formatted somewhat differently in the
*displaymath* environment.  Now, we'll enter an unnumbered
equation:
#displaymath[$sum_(i = 0)^(oo) x + 1$]
and follow it with another numbered equation:
$ sum_(i = 0)^oo x_i = integral_0^(pi + 2) f $
just to demonstrate #LaTeX's able handling of numbering.

== Citations
Citations to articles~@bowman:reasoning @clark:pct @braams:babel
@herlihy:methodology, conference proceedings~@clark:pct or
books~@salas:calculus @Lamport:LaTeX listed in the Bibliography section of your
article will occur throughout the text of your article. You should use BibTeX
to automatically produce this bibliography; you simply need to insert one of
several citation commands with a key of the item cited in the proper location
in the `.tex` file~@Lamport:LaTeX. The key is a short reference you invent to
uniquely identify each work; in this sample document, the key is the first
author's surname and a word from the title. This identifying key is included
with each item in the `.bib` file for your article.

The details of the construction of the `.bib` file are beyond the scope of this
sample document, but more information can be found in the _Author's Guide_, and
exhaustive details in the _#LaTeX User's Guide_~@Lamport:LaTeX.

This article shows only the plainest form of the citation command, using
`\cite`. This is what is stipulated in the SIGS style specifications. No other
citation format is endorsed or supported.

== Tables
Because tables cannot be split across pages, the best placement
for them is typically the top of the page nearest their initial
cite. To ensure this proper "floating" placement of tables, use
the environment *table* to enclose the table's contents and
the table caption. The contents of the table itself must go in
the *tabular* environment, to be aligned properly in rows
and columns, with the desired horizontal and vertical rules.
Again, detailed instructions on *tabular* material is found
in the _#LaTeX User's Guide_.

Immediately following this sentence is the point at which Table 1
is included in the input file; compare the placement of the table
here with the table in the printed dvi output of this document.

#{
  show table.cell.where(x: 2): it => align(left, it)
  figure(
    caption: [Frequency of Special Characters],
    table(
      columns: 3,
      [Non-English or Math], [Frequency], [Comments],
      [Ø],          [1 in 1,000],   [For Swedish names],
      [$pi$],       [1 in 5],       [Common in math],
      [\$],         [4 in 5],       [Used in business],
      [$Psi^2_1$],  [1 in 40,000],  [Unexplained usage],
    )
  )
}

To set a wider table, which takes up the whole width of the page's
live area, use the environment *table\** to enclose the
table's contents and the table caption. As with a single-column
table, this wide table will "float" to a location deemed more
desirable. Immediately following this sentence is the point at
which Table 2 is included in the input file; again, it is
instructive to compare the placement of the table here with the
table in the printed dvi output of this document.

// Table has been moved to look more like the source document

== Figures
Like tables, figures cannot be split across pages; the best
placement for them is typically the top or the bottom of the page
nearest their initial cite. To ensure this proper "floating"
placement of figures, use the environment *figure* to
enclose the figure and its caption.

This sample document contains examples of *.eps* and
*.ps* files to be displayable with #LaTeX.  More details on
each of these is found in the _Author's Guide_.

#figure(
  caption: [A sample black and white graphic (.eps format).],
  image("./img/fly.svg")
) <fig:fly>

#figure(
  caption: [A sample black and white graphic (.eps format) that has been resized],
  image(height: 1in, width: 1in, "./img/fly.svg")
)

As was the case with tables, you may want a figure that spans two columns.  To
do this, and still to ensure proper "floating" placement of tables, use the
environment *figure\** to enclose the figure and its caption. and don't forget
to end the environment with `{figure*}`, not `{figure}`!

// Image has been moved to look more like the source document

== Theorem-like Constructs
Other common constructs that may occur in your article are the forms for
logical constructs like theorems, axioms, corollaries and proofs.  There are
two forms, one produced by the command `\begin{theorem}` and the other by the
command `\begin{definition}`; perhaps the clearest and easiest way to
distinguish them is to compare the two in the output of this sample document:

This uses the *theorem* environment, created by
the `\begin{theorem}` command:

#theorem[
  Let $f$ be continuous on $[a,b]$. If $G$ is an antiderivative for
  $f$ on $[a,b]$, then
  #displaymath[$integral^b_a f(t) d t = G(b) - G(a).$]
]

The other uses the *definition* environment, created by the
`\begin{definition}` command:

#definition[
  If $z$ is irrational, then by $e^z$ we mean the unique number
  which has logarithm $z$: #displaymath[$log e^z = z$]
]

Two lists of constructs that use one of these forms is given in
the _Author's  Guidelines_.

There is one other similar construct environment, which is already
set up for you; i.e. you must _not_ use a
`\newdef` command to create it: the
*proof* environment.  Here is a example of its use:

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


Complete rules about using these environments and using the two different
creation commands are in the _Author's Guide_; please consult it for more
detailed instructions. If you need to use another construct, not listed
therein, which you want to have the same formatting as the Theorem or the
Definition~@salas:calculus shown above, use the `\newtheorem` or the `\newdef`
command, respectively, to create it.

#heading(level: 2, numbering: none)[A Caveatfor the #TeX Expert]
Because you have just been given permission to use the
`\newdef` command to create a new form, you might
think you can use #TeX's `\def` to create a new
command: _Please refrain from doing this!_ Remember that
your #LaTeX source code is primarily intended to create
camera-ready copy, but may be converted to other forms -- e.g.
HTML. If you inadvertently omit some or all of the
`\def`s recompilation will be, to say the least,
problematic.
= Conclusions
This paragraph will end the body of this sample document. Remember
that you might still have Acknowledgments or Appendices; brief
samples of these follow. There is still the Bibliography to deal
with; and we will make a disclaimer about that here: with the
exception of the reference to the #LaTeX book, the citations in
this paper are to articles which have nothing to do with the
present subject and are used as examples only.

#heading(level: 1, numbering: none)[Acknowledgments]
This section is optional; it is a location for you to acknowledge grants,
funding, editing assistance and what have you.  In the present case, for
example, the authors would like to thank Gerald Murray of ACM for his help in
codifying this _Author's Guide_ and the *.cls* and *.tex* files that it
describes.

#{
  show table.cell: it => {
    if it.x > 1 {
      align(left, it)
    } else {
      align(center, it)
    }
  }
  fullwidthfigure(
    caption: [Some Typical Commands],
    table(
      columns: 3,
      [Command], [A Number], [Comments],
      [`\alignauthor`], [100], [Author alignment],
      [`\numberofauthors`], [200], [Author enumeration],
      [`\table`], [300], [For tables],
      [`\table*`], [400], [For wider tables],
    )
  )
}

#fullwidthfigure(
  caption: [A sample black and white graphic (.eps format) that needs to span two columns of text.],
  image("./img/flies.svg")
)


#bibliography("software.bib", style: "association-for-computing-machinery", title: [References])

#show: appendix

// Appendix A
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

=== Appendix A.2.1
Sample text.

==== Inline (In-text) Equations

= Appendix B
Sample text.
