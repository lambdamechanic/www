#let cv = yaml("/_data/resume.yml")
#let ink = rgb("172b37")
#let accent = rgb("14615e")
#let muted = rgb("405761")

#set document(title: cv.name + " | " + cv.headline, author: cv.name, date: none)
#set page(
  paper: "a4",
  margin: (x: 19mm, top: 16mm, bottom: 17mm),
  footer: context {
    set text(size: 9pt, fill: muted)
    align(right, counter(page).display("1 / 1", both: true))
  },
)
#set text(font: "Libertinus Serif", size: 11.5pt, fill: ink, lang: "en", region: "AU")
#set par(leading: 0.53em, spacing: 0.72em)
#set list(indent: 0pt, body-indent: 6pt, spacing: 0.33em)
#show link: set text(fill: accent)
#show link: underline
#show heading.where(level: 2): it => block(above: 14pt, below: 8pt, sticky: true,
  width: 100%, inset: (bottom: 5pt), stroke: (bottom: 0.55pt + rgb("a4bbb9")),
)[
  #text(size: 13pt, weight: "bold", fill: accent, it.body)
]
#show heading.where(level: 3): it => block(above: 10pt, below: 5pt, sticky: true)[
  #text(size: 11.5pt, weight: "bold", it.body)
]

#let job-line(job) = {
  let details = (job.at("role", default: none), job.at("dates", default: none)).filter(x => x != none)
  [#job.organisation#text(fill: muted, weight: "regular")[#for detail in details [ · #detail]]]
}
#let job(job) = {
  heading(level: 3, job-line(job))
  if "highlights" in job { list(..job.highlights) }
}

#heading(level: 1)[#text(size: 33pt, weight: "bold", cv.name)]
#text(size: 16pt, fill: accent, cv.headline) \
#text(fill: muted, cv.location)

#cv.contacts.map(item => link(item.url, item.label)).join([ · ])

#cv.summary

== Skills

#for skill in cv.skills [#strong(skill.label): #skill.detail #parbreak()]

== Experience

#for entry in cv.experience.slice(0, 3) { job(entry) }

#pagebreak()

== Experience (continued)

#for entry in cv.experience.slice(3) { job(entry) }

== Earlier work

#for entry in cv.earlier_work { job(entry) }

== Selected open source

#for project in cv.projects [#link(project.url, project.label): #project.detail #parbreak()]

#cv.contributions

== Education

#cv.education.qualification, #cv.education.institution
