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
#set par(leading: 0.69em, spacing: 1em)
#set list(indent: 0pt, body-indent: 7pt, spacing: 1.05em)
#show link: set text(fill: accent)
#show link: underline
#show heading.where(level: 2): it => block(above: 20pt, below: 11pt, sticky: true,
  width: 100%, inset: (bottom: 5pt), stroke: (bottom: 0.55pt + rgb("a4bbb9")),
)[
  #text(size: 13pt, weight: "bold", fill: accent, it.body)
]
#show heading.where(level: 3): it => block(above: 18pt, below: 9pt, sticky: true)[
  #text(size: 11.5pt, weight: "bold", it.body)
]

#let job-line(job) = {
  let details = (job.at("role", default: none), job.at("dates", default: none)).filter(x => x != none)
  [#job.organisation#text(fill: muted, weight: "regular")[#for detail in details [ · #detail]]]
}
#let job(job) = {
  heading(level: 3, job-line(job))
  if "highlights" in job {
    list(..job.highlights.map(item => if type(item) == str { item } else {
      let body = if "project" in item {
        let project = cv.projects.find(p => p.label == item.project)
        item.text.split(project.label).join(link(project.url, project.label))
      } else { item.text }
      [#body#if "link" in item [ #link(item.link.url, item.link.label)]]
    }))
  }
}

#heading(level: 1)[#text(size: 33pt, weight: "bold", cv.name)]
#text(size: 16pt, fill: accent, cv.headline) \
#text(fill: muted, cv.location) \
#text(fill: muted, cv.work_rights)

#cv.contacts.map(item => link(item.url, item.label)).join([ · ])

#cv.summary

== Experience

#for entry in cv.experience.slice(0, 3) { job(entry) }

#pagebreak()

== Experience (continued)

#for entry in cv.experience.slice(3) { job(entry) }

== Selected earlier work

#for entry in cv.earlier_work.filter(entry => "highlights" in entry) { job(entry) }

== Skills

#for skill in cv.skills [#strong(skill.label): #skill.detail #parbreak()]

== Selected open source

#for project in cv.projects [#link(project.url, project.label): #project.detail #parbreak()]

#cv.contributions

== Education

#cv.education.qualification, #cv.education.institution
