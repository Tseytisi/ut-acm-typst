// Twente Student Conference on IT (TScIT) paper template
// Bachelor thesis template for TCS and BIT students
// for use in the Research Project (module 12)

// Template author: Matthijs Veldkamp <m.j.c.veldkamp@student.utwente.nl>
// Template date: 2025-10-14
// Created and tested with Typst V0.13.1

// This template should come with a few other documents:
// - `sample-authordraft.typ`: The sample-authordraft.tex document, ported
//    to Typst without changing the contents (much). To compare the look
//    of the Typst template to that of the LaTeX template.
// - `sample-authordraft-typst.pdf`: The compile output of the above typ document
// - `sample-utacm.typ`: A similar document to sample-authordraft,
//    but with correct information, and which displays all features.
// - `sample-utacm-typst.pdf`: The compile output of the above typ document
// - `empty-thesis.typ`: A minimal document with just the necessary includes
//    and basic thesis document structure.

// Known bugs/problems (Typst 0.13.1)
// - It is currently near impossible to automatically set specific vertical spacing between
//    different indentation levels inside ordered and unordered lists.
//    The extra space present in the LaTeX template has been left out for now
// - Typst does not support missing references. Since this is a handy feature to have
//    while writing your thesis, this template has created a work-around for this.
//    If Typst ever allows missing citations, or allows you to query the citation keys
//    of the bibliography, a few functions can be removed.
// - Due to a bug, references to floating figures do not work properly. When you click on
//    a reference, you should be taken to the location in the document where the figure
//    appears, but this is not the case. You are instead taken to the place in the document
//    where, in the source code, the difinition of the image lives.
//    A work-around has been created so these references now work as expected. When this
//    bug is solved, two large functions can be replaced with one smaller one.
//    (see some comments inside the utacm function)
// - Either the font or the definition of the markers used for unnumbered lists is a bit
//    weird. Currently, `circle.filled.small` is smaller than `circle.filled.tiny`,
//    and without an update to Typst, the symbol `circle.filled.tiny` was now `bullet`,
//    and `circle.filled.tiny` was replaced with a different symbol.
//    There exists a chance that the markers will change. This is easy to change if
//    noticed, but would not cause major issues anyway.


/*** Constants; change if necessary ***/
// If Typst does not find these fonts on your system, you can give it
// a manual font path with the `--font-path path/to/your/fonts/` option
// Typst uses the internal font name; not the filename!
#let body-font = "Linux Libertine O"
#let heading-font = "Linux Biolinum O"
// Monospace and math font is not specified in the template smh
// Linux libertine has a monospace variant, but this is not used
// by the sample-authordraft file. It, instead, uses 'inconsolata'
#let monospace-font = "Linux Libertine Mono O"  // Included with the font files
// #let monospace-font = "Inconsolata"  // Used by sample-authordraft.pdf
#let math-font = ("New Computer Modern Math",)
#let copyright-notice = [
  Permission to make digital or hard copies of all or part of this work for
  personal or classroom use is granted without fee provided that copies are not
  made or distributed for profit or commercial advantage and that copies bear
  this notice and the full citation on the first page. To copy otherwise, or
  republish, to post on servers or to redistribute to lists, requires prior
  specific permission and/or a fee.
]
/*** End: Constants ***/

/*** Helper functions ***/
// Placed up here because they are needed in the main template function
// More helper functions are defined after the utacm function
#let format-edition(num) = {
  let rem = calc.rem(num, 10)
  if rem == 1 and num != 11 {
    [#num#super[st]]
  } else if rem == 2 and num != 12 {
    [#num#super[nd]]
  } else if rem == 3 and num != 13 {
    [#num#super[rd]]
  } else {
    [#num#super[th]]
  }
}

/// Shorthand for a figure that spans both columns.
/// -> content
#let fullwidthfigure(
  /// The caption to include with the figure.
  /// -> none | content
  caption: none,
  /// The content to wrap inside a figure. Often an image or table. 
  /// -> content
  content
) = figure(
  scope: "parent", 
  caption: caption, 
  placement: auto, 
  content
)

/*** Internals; do not use directly ***/
// Counter for theorems and definitions
#let _theodef-counter = counter("theodef")
#let _reset-theodef-counter(heading-counter) = _theodef-counter.update(heading-counter.get())
#let _manual-step(count, level: 1) = {
  while count.len() < level { count.push(0) }
  return count.enumerate().map(e => {let (i, v) = e; if i + 1 == level { v + 1 } else { v }})
}
// The next 4 functions are only required to make unresolved references possible :(((
// Explanation: Citations do not know whether their label exists in the bibliography
// at the time they are put in the document. The bibliography goes through the file and
// links any citations to its own labels in one of the later stages of the compile process.
// HOWEVER, you cannot catch errors, so an unresolved reference will halt compilation.
// Therefore, unresolved references must be removed (or not placed in the first place)
// before the bibliography collects all its citations.
// BUT you cannot get citation keys from Typst with built-in methods.
// Typst supports both BibTeX and YAML, and can source from multiple files, so we
// should support all that.
// That's what the functions below do: get all citation keys __manually__
#let _refstate = state("ref-files", ())
#let _parse-bibtex-keys(text) = {
  // aww yeah that's the good stuff
  let keys = text.matches(regex("@[A-Za-z]+\s*\{\s*([^,\s]+)\s*,"))
  keys.map(c => c.captures.at(0))
}
#let _parse-yaml-keys(text) = {
  yaml(bytes(text)).keys()
}
#let _get-cite-keys(reffile) = {
  // Check if the file is a BibTeX file or a YAML file
  let file-contents = read(reffile)
  let at-pos = file-contents.position("@")
  let colon-pos = file-contents.position(":")
  if at-pos == none {
    return _parse-yaml-keys(file-contents)
  } else if colon-pos == none {
    return _parse-bibtex-keys(file-contents)
  } else if at-pos < colon-pos {
    return _parse-bibtex-keys(file-contents)
  } else {
    return _parse-yaml-keys(file-contents)
  }
}
#let _get-citation-keys(refs) = {
  if refs == none {
    return ()
  }
  if type(refs) == array {
    let keys = ()
    for f in refs {
      keys += _get-cite-keys(f)
    }
    return keys
  } else {
    return _get-cite-keys(refs)
  }
}
/*** End: Internals ***/

/*** Template rules ***/
/// The main template, intended for use in a show-rule.
///
/// Usage:
/// ```typ
/// #show: utacm.with(title: [Title], ...)
/// ```
#let utacm(
  /// The title of your thesis. -> content
  title: [_Your title here_],
  /// Your name, as shown below the title.
  /// It is recommended to separate initials with a 'hair space' (`sym.space.hair`)
  /// To make this easier, all `=` in the author name will be replaced with a hair space.
  /// -> str
  author: "J.=D. Doe",
  /// A shorter version of your name. Will be shown inside the header.
  /// If set to `none`, `author` will be used instead.
  /// -> none | str
  short-author: none,
  /// The edition of TScIT. The dictionary should be as follows:
  /// ```typ
  /// edition: (
  ///   num: int,
  ///   date: datetime,
  /// )
  /// ```
  /// This information is used in the copyright statement and in the header.
  /// -> dictionary
  edition: (
    num: 0,
    date: datetime(day: 1, month: 1, year: 2002),
  ),
  /// The copyright year to use in the copyright statement.
  /// I don't know if this is supposed to be the current year or the year of the template,
  /// that's why this value is separate from the edition year.
  /// -> str
  copyright-year: "2025",
  /// The abstract of your thesis.
  /// -> content
  abstract: [_#lorem(60)_],
  /// Keywords of your thesis. Will be put in the document below the abstract,
  /// and in the PDF 'keywords' metadata.
  /// -> array[str]
  keywords: (),
  /// Your BibTeX or Hayagriva file(s) containing your sources. If you want to use
  /// the `allow-missing-references` feature, make sure to provide your files
  /// in this argument, and call `#references()` to create your bibliography.
  /// This argument takes one or more filepaths.
  /// -> str | array[str]
  reference-files: none,
  /// Add a full-width teaser figure between the title and the body on the
  /// first page of your thesis. This is optional.
  /// If set, the dictionary should look as follows:
  /// ```typ
  /// teaserfigure: (
  ///   image: image("img/teaserfigure.svg"),
  ///   caption: [The caption of your teaser figure],,
  /// )
  /// ```
  /// The teaser figure can be referenced with `@fig:teaser`.
  /// -> none | dictionary
  teaserfigure: none,
  /// The region for the spell checker. By default, uses British English spelling ("gb").
  /// To use American English spelling, set this value to "us".
  /// -> str
  en-spelling: "gb",
  /// Allow your document to have missing references.
  /// By default, Typst will throw a compile error if you reference a source that
  /// does not exist in your references. Setting this to `true` disables that.
  ///
  /// This setting can be set by passing `--input allow-missing-references=true`
  /// to the compiler. This is the recommended way to use this feature,
  /// as you are more likely to remember it is enabled, so you can disable it before
  /// any important hand-ins.
  /// -> bool
  allow-missing-references: false,
  doc,
) = {
  /*** Text body ***/
  set text(
    font: body-font,
    size: 9pt,
    lang: "en", region: en-spelling,
    bottom-edge: 0pt,
  )
  show raw: set text(font: monospace-font)
  set par(
    justify: true,
    spacing: 0.5em,
    leading: 0.5em,
    first-line-indent: 1em,
  )

  // Author string modifications
  // short-author is used in the header; if it is not given, use author
  if short-author == none { short-author = author }
  // Between initials, it is best practice to use a 'hair space'
  // However, to set the document's author, we need a string, and content
  // cannot be easily converted into a string. Thus, provide a shorthand, =,
  // that we replace with hair spaces here
  author = author.replace("=", sym.space.hair)
  short-author = short-author.replace("=", sym.space.hair)

  /*** Page & document ***/
  // Including header and footer
  set document(
    title: title,
    author: (author,),
    keywords: keywords,
  )
  set page(
    paper: "a4",
    columns: 2,
    margin: (
      top: 2.8cm, // 80pt
      bottom: 3.5cm, // 116pt (to get the page number in the right place)
      x: 1.82cm,
    ),
    header: context {
      set text(7pt, font: heading-font)
      // TScIT header text
      let tscit-short = [TScIT #edition.num, #edition.date.display("[month repr:long]") #edition.date.day(), #edition.date.year(), Enschede, The Netherlands]
      let current-page = counter(page).get().at(0)
      if current-page == 1 {
        // No header on page 1
        []
      } else if calc.rem(current-page, 2) == 0 {
        // Header for even pages
        tscit-short
        h(1fr)
        short-author
      } else {
        // Header for uneven pages
        title
        h(1fr)
        tscit-short
      }
    },
    footer: context {
      set text(7pt)
      // The page number isn't quite in the same place as it is in the example
      // document; but changing it requires using manual offsetting, and I quite
      // like the placement of the current page number
      align(center, counter(page).display("1"))
    }
  )
  set columns(
    gutter: .83cm,
  )

  /*** Headings ***/
  set heading(numbering: "1.1.1   ")
  show heading: set text(10pt, weight: 400, font: heading-font)
  show heading.where(level: 1): upper
  show heading.where(level: 3): it => {
    // Insert a block to prevent this paragraph from getting the 'first-line-indent'
    // This is basically the spacing between this paragraph and the previous
    block(spacing: 0.6em)
    set text(9pt, style: "italic")
    box(it) + [.]
  }
  show heading.where(level: 4): it => {
    // Same as level 3, but without preventing the first-line-indent; and without numbering
    set text(9pt, style: "italic", font: body-font)
    box(pad(top: 7pt, it.body)) + [.]
  }
  
  /*** Miscellaneous elements ***/
  // For some super odd reason, the style of 'itemize' and 'enumerate' are
  // completely different in the template
  // LaTeX supports up to 4 levels
  set list( /* Unnumbered lists */
    indent: 14pt, 
    // For some even more odd reason, these markers are really weird
    // small is smaller than tiny; the definition for tiny changed one
    // day without any system updates, which renamed the symbol I wanted
    // from 'circle.filled.tiny' to 'bullet'.
    // If Typst ever gets its shit together with these, I assume the right order
    // is 'bullet', [--], 'ast.op', 'circle.filled.small'
    marker: (sym.circle.filled.tiny, [--], sym.ast.op, sym.circle.filled.small)
  )
  // Typst quirk: set rules apply to all elements, but show rules with sets
  // for the same element inside will apply to any non-top-level element
  show list: it => {
    set list(indent: 0em)
    it
  }
  show selector.or(list, enum): set par(spacing: 1em)
  // In the template, the last layer is less indented than the other levels
  // This may be intentional, but it's ugly and would be a pain to set up
  // So we don't
  // Also, enums have spacing between the different indentation levels;
  // this is currently not possible with the built-in enums, and I don't
  // think the difference is big enough to warrant using a custom list function
  set enum( /* Numbered lists */
    indent: 10pt,
    numbering: "(1)(a)(i)(A)",
  )
  
  /*** Figures ***/
  set figure.caption(separator: ". ")
  set figure(placement: auto)
  show figure.caption: set text(font: heading-font, size: 8pt)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure(supplement: "Fig.")
  set table(stroke: .5pt, inset: (x: 5pt, y: 2.5pt))
  set table.hline(stroke: .5pt)
  set table.vline(stroke: .5pt)
  show figure: set block(above: 2em, below: 2em)
  show figure.caption: it => {
    if it.kind == table {
      pad(bottom: 8pt, it)
    } else {
      pad(top: 8pt, it)
    }
  }
  // // Rename references to figures to use "Figure" instead of "Fig. " like the captions use
  // // This can replace the two large show rules below when the reference location bug is fixed
  // // GitHub issue is here: https://github.com/typst/typst/issues/4359
  // show ref: it => {
  //   let el = it.element
  //   if el != none and el.func() == figure and el.kind == image {
  //     // Mmm I love readable code
  //     // This code allows the figures to have the supplement (prefix) 'Fig. ' while references
  //     // to those figures use 'Figure'
  //     link(el.location(), box[
  //       Figure #numbering(el.numbering, ..counter(figure.where(kind: image)).at(el.location()))
  //     ])
  //   } else {
  //     it
  //   }
  // }

  // Reference to floating figure fix; adapted from:
  // https://github.com/typst/typst/issues/4359#issuecomment-2825413704
  show figure: it => {
    if it.placement == none { return it }

    // Re-wrap placed figures to include metadata containing
    // the body's location.
    place(it.placement, float: true, scope: it.scope, block(width: 100%, {
      let fields = it.fields()
      let body = fields.remove("body")
      let label = if "label" in fields { fields.remove("label") }
      let counter = fields.remove("counter")
      let _ = if "scope" in fields { fields.remove("scope") }

      // Need to step back to keep the same number in the new figure.
      counter.update(n => n - 1)

      let meta = context metadata((
        figure-location: it.location(),
        body-location: here()
      ))
      
      figure(meta + body, ..fields, placement: none)
    }))
  }
  // Same as above, but for references
  show ref: it => {
    let fig = it.element
    if fig == none { return it }
    if fig.func() != figure { return it }
    if fig.numbering == none { return it }
    if fig.placement == none {
      if fig.kind == image {
        return link(fig.location())[Figure~#numbering(fig.numbering, ..counter(figure.where(kind: image)).at(fig.location()))]
      } else {
        return it 
      }
    }

    // Rebuild reference from scratch.
    let num = numbering(fig.numbering, ..fig.counter.at(fig.location()))
    let supplement = if fig.kind == image {
      "Figure"
    } else {
      (if it.supplement == auto { fig } else { it }).supplement
    }
    if supplement not in (text(""), [], none) { supplement += [~] }

    // Use location of figure's body for linking.
    let location = query(metadata).find(data => (
      type(data.value) == dictionary
      and data.value.at("figure-location", default: none) == fig.location()
    )).value.body-location
    
    link(location)[#supplement#num]
  }

  /*** Equations ***/
  // And theorem, definition and proofs (except the actual functions)
  set math.equation(numbering: "(1)")
  show math.equation: set text(font: math-font)
  show math.equation: set block(above: 0.75em, below: 0.75em)
  // Reset the theorem and definition counter when a new header is started
  show heading.where(level: 1): it => {
    context { _reset-theodef-counter(counter(heading)) } 
    it
  }
  // Custom references for theorems and definitions
  show ref: it => {
    // Filter out all the non-theorems and definitions
    let em = it.element
    if em == none { return it }
    if em.func() != figure { return it }
    if not (em.kind == "theorem" or em.kind == "definition") {
      return it
    } 
    // Since our counter step is _inside_ the figure body, and we can only get
    // the figure's location in the document here, the counter value is 1 behind.
    // Since the counter is very predictable, we can manually step it here
    let counter-value = _manual-step(_theodef-counter.at(em.location()), level: 2)
    // And return the nicely formatted reference including hyperlink and correct count 
    let numbering-str = numbering("1.1", ..counter-value)
    link(em.location())[#em.supplement~#numbering-str]
  }

  /*** Bibliography & citations ***/
  show bibliography: set text(size: 7pt)
  // Store the reference-files parameter for use in the references() function
  _refstate.update(reference-files)
  // Manually parse all reference files to get the citation keys
  // All so we can support having missing references >:[
  let cite-keys = _get-citation-keys(reference-files)

  // Dynamic settings
  // By default, missing references cause compilation errors in Typst
  // During writing, this may not be preferred, so let's add this show rule
  // that can be enabled both inside the template settings and through the
  // command-line by passing '--input allow-missing-references=true'
  if "allow-missing-references" in sys.inputs {
    allow-missing-references = lower(sys.inputs.at("allow-missing-references", default: "")) in ("true", "1", "on", "allow")
  }
  show ref: it => {
    if allow-missing-references and it.element == none and str(it.target) not in cite-keys {
      // You can change what unresolved references look like by changing this
      text(red)[\[?\]]
      // or including the citation label:
      // text(red)[\[?#str(it.target)?\]]
    } else {
      it
    }
  }

  /*** Begin document ***/
  place(top, scope: "parent", float: true)[
    #set text(font: heading-font)
    #set par(first-line-indent: 0pt, justify: false)
    #text(size: 17pt, title)
    #linebreak()
    #v(10pt)
    #text(size: 12pt)[#upper(author),]
    #text(size: 10pt)[University of Twente, The Netherlands]
  ]

  if teaserfigure != none [
      #fullwidthfigure(caption: teaserfigure.at("caption", default: none), teaserfigure.image) <fig:teaser>
  ]

  {
    set text(8pt)
    abstract
  
    block()

    // CCS Concepts have not been implemented, but would go here

    // Keywords
    if keywords != () [
      Additional Key Words and Phrases: #keywords.join(", ")
    ]
  }

  
  // Copyright notice; first page
  place(bottom + left, float: true, {
    set text(size: 7pt)
    set par(spacing: 4pt)
    line(length: 100%, stroke: 0.5pt)
    par[
      _#format-edition(edition.num) Twente Student Conference on IT, 
      #edition.date.display("[month repr:long]") #format-edition(edition.date.day()), 
      #edition.date.year(), Enschede, The Netherlands_]
    par[#sym.copyright #copyright-year University of Twente, Faculty of Electrical
    Engineering, Mathematics and Computer Science.]
    par(copyright-notice)
  })

  doc
}

/// Generate a bibliography where this function is called.
/// Uses the same file(s) as passed to the template constructor.
/// -> content
#let references(
  /// The heading to put above the bibliography.
  /// -> content
  title: [References]
) = context bibliography(
  _refstate.get(),
  style: "association-for-computing-machinery",
  title: title
)

/// Start the appendix section of your thesis.
/// Intended for use in a `show` rule.
/// 
/// Usage:
/// ```typ
/// #show: appendix
/// ```
#let appendix(doc) = {
  set heading(numbering: "A.1.1   ", supplement: [Appendix])
  counter(heading).update(0)

  // set page(columns: 1)
  set figure(placement: none)

  doc
}

/// Show a math block without numbering. Similar to LaTeX' `displaymath`
/// environment.
/// 
/// ```example
/// #displaymath[$sum_(i = 0)^oo x + 1$]
/// ```
/// -> content
#let displaymath(content) = math.equation(numbering: none, block: true, content)

// Theorems and definition together have their own numbering WITHIN sections
// So adding a theorem, definition, theorem to subsection 4.6 will result in
// theorem 4.1, definition 4.2, and theorem 4.3
/// Custom math block for displaying a theorem.
/// This is equal to the `theorem` environment in the LaTeX template.
/// ```example
/// #theorem[
///   Let $f$ be continuous on $[a,b]$.\
///   If $G$ is an antiderivative for\
///   $f$ on $[a,b]$, then
///   #displaymath[
///     $integral^b_a f(t) d t = G(b) - G(a).$
///   ]
/// ] <math:examle-theorem>
/// ```
/// -> content
#let theorem(content) = {
  // We have to use a figure to make it referenceable, so we need to override
  // all default settings for the other figures
  return figure(kind: "theorem", supplement: "Theorem", placement: none,
    {
      // The counter step has to be physically _inside_ the document, but putting
      // it outside the figure would turn our 'figure' into a 'sequence' (of elements)
      // which isn't an issue by itself, but then labels attached to the function output
      // don't work as you can't label a sequence
      _theodef-counter.step(level: 2);
      block(above: 1em, below: 1em)[
        #smallcaps[Theorem] #context {_theodef-counter.display("1.1.")}~ #text(style: "italic", content)
      ]
    }
  )
}

/// Custom math block for displaying a mathematical definition.
/// This is equal to the `definition` environment in the LaTeX template.
/// ```example
/// #definition[
///   If $z$ is irrational, then by $e^z$\
///   we mean the unique number\
///   which has logarithm $z$:
///   #displaymath[$log e^z = z$]
/// ] <math:example-definition>
/// ```
/// -> content
#let definition(content) = {
  figure(kind: "definition", supplement: "Definition", placement: none, {
    _theodef-counter.step(level: 2)
    block(above: 1em, below: 1em)[_Definition_ #context {_theodef-counter.display("1.1.")}~ #content]
  })
}

/// Custom math block for displaying mathematical proofs.
/// This is equal to the `proof` environment in the LaTeX template.
/// Unlike @definition and @theorem, proofs are not numbered, and can therefore not be
/// referenced from the text.
/// ```example
/// #proof[
///   Suppose $x$,
///   then it follows that $y$,\
///   therefore $z$
/// ]
/// ```
/// -> content
#let proof(content) = block(above: 1em, below: 1em, smallcaps[Proof.~] + content + h(1fr) + sym.square)

