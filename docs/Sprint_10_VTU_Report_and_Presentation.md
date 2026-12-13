# EduAnalytics — Sprint 10: VTU Report and Presentation

## 1. Sprint Information

| Item | Details |
| --- | --- |
| Project | EduAnalytics — Student Academic Performance Analytics Platform |
| Course | BCD586 — Mini Project |
| Programme | B.E. CSE (Data Science), fifth semester |
| University | Visvesvaraya Technological University (VTU) |
| College | Mysore College of Engineering & Management (MyCEM) |
| MVP baseline | Version 1.0 — Frozen |
| Previous sprint | Sprint 9 — Testing and Quality Assurance |
| Previous sprint status | Complete and pushed to GitHub; delivered baseline verified at `b932da7122416bb62a8d4ef0094ef34874ac4f12` (E10-007) |
| Sprint 10 status | In Progress — Phase 1 |
| Tracking document initialized | 9 December 2026 |
| Completion date | Pending |
| Next sprint | Sprint 11 — Final Demo and Viva Preparation |

## 2. Objective, Scope and Baseline

Prepare an accurate, college-format mini-project report and a coherent presentation for the implemented EduAnalytics MVP. Preserve the tested software baseline and trace all technical claims to implementation or recorded verification evidence.

### 2.1 Reference material

| Reference | Purpose | Initial state |
| --- | --- | --- |
| `Mini Project Report Format.docx` | HOD-provided MyCEM cover, certificate, declaration, preliminary pages and report contents template | Reviewed; department-provided template, not a complete formatting policy |
| `EduAnalytics Synopsis (V1).pdf` | Submitted project identity, academic-year wording, methodology, workflow and initial references | Six-page PDF reviewed; submitted to project guide, approval not evidenced; retain privately |
| `38csedssch.pdf`, pp. 5–6 | VTU 2022 scheme: BCD586 course and evaluation | Available; relevant provisions identified |
| [MVP Scope and Requirements](MVP_Scope_and_Requirements.md) | Frozen requirements, CSV contract and acceptance criteria | Available; frozen baseline |
| [README](../README.md) | Implemented features, setup, tests and limitations | Reviewed against repository baseline (E10-010) |
| [Sprint 9 QA record](Sprint_9_Testing_and_Quality_Assurance.md) | End-to-end, security, LAN, regression, retest and closure evidence | Delivered baseline verified; closure content reviewed, stale status fields to reconcile (E10-010; P1.10) |
| Sprint 3–8 records and Developer Administration documentation | Supporting implementation and verification evidence | Repository versions reviewed for evidence collection (E10-010) |
| Current source code, models, sample data and running application | Implementation-level verification, diagrams and results | Source reviewed; both UCI datasets and unfiltered dashboard evidence verified; local CSV/commit verification pending (E10-010–014) |

The supplied VTU scheme identifies BCD586 as a two-credit mini-project course with 100 CIE marks and no SEE component. The CIE allocation is report 50, presentation skill 25 and question-and-answer session 25. Sprint 10 addresses the report and presentation; Sprint 11 addresses final rehearsal and viva readiness. These are evaluation categories, not guaranteed marks.

### 2.2 Included work

- Use the HOD-provided college template as the working report format, adapt project-specific wording and placeholders, and track any refinements requested at Guide/HOD review.
- Collect implementation, dataset and test evidence; reconcile it against the frozen requirements.
- Prepare accurate architecture, use-case, data-flow, ER and workflow diagrams.
- Capture screenshots and representative, independently checked analytical results from the actual application.
- Prepare the academic report in editable Word format and PDF, and the presentation in PPTX (PDF copy if useful or required).
- Review all deliverables for technical accuracy, formatting, citations, privacy and consistency.
- Record approved deliverables and hand over to Sprint 11.

### 2.3 Excluded work

New major application features, machine-learning prediction, advanced reporting formats in the application, scheduled reports, automated email delivery, public hosting, multi-institution expansion and unnecessary refactoring remain out of scope. Academic report PDF creation is a submission task, not an application feature. Any newly discovered Must-requirement failure must be tracked as a blocker, resolved through controlled changes and retested, or explicitly documented; do not silently amend the frozen MVP.

### 2.4 Recorded implementation baseline

- Single Flask application, SQLite/Flask-SQLAlchemy, Pandas and NumPy, Bootstrap 5 and Plotly.js; authentication with Flask-Login and Werkzeug password hashing; managed Windows startup with Waitress.
- Administrator and Educator roles, guided CSV preview/validation/import, dataset management, analytics dashboard, interactive filters and filtered CSV export.
- Manual database backup and recovery; optional local-only Developer Administration is not a core MVP user role.
- Same-LAN Windows and Android client sessions reported verified in Sprint 9. Cross-network and production deployment, independent Windows-user setup and exhaustive backup-folder access restrictions remain unverified in the supplied README. Automated backup scheduling is not implemented.
- Historical full regression results: Sprint 5 — 86; Sprint 6 — 136; Sprint 7 — 157; Sprint 8 — 170; Sprint 9 — 171 passed (8 November 2026). These are recorded runs, not cumulative counts or a fresh Sprint 10 run. Confirm against the corresponding QA evidence.

## 3. College Template Analysis and Report Structure

### 3.1 Observed template layout

The supplied nine-page Word template is the starting point for the private report. Its observed layout is not a complete formal formatting specification.

| Template page | Section | Printed numbering |
| --- | --- | --- |
| 1 | Title page with VTU and college branding | None |
| 2 | Certificate with approval/signature blocks | None |
| 3 | Declaration | None |
| 4 | Abstract | I |
| 5 | Acknowledgement | II |
| 6 | Table of Contents | III |
| 7 | List of Figures | IV |
| 8 | List of Tables | V |
| 9 | Lists of Abbreviation (template wording) | VI |

Formatting observed in the Word file: A4 page dimensions; Times New Roman default font; several preliminary headings at 18 pt; certificate body at 12 pt; declaration body at 11.5 pt; varying section margins. The contents example starts Chapter 1 at page 1 and extends references to page 32. This is illustrative, not a confirmed page-count requirement. Main chapter formatting, spacing, margins, header/footer style, reference style and binding/submission specifications need confirmation. Preserve institutional branding and the original front-matter layout; do not invent official approval language.

### 3.2 Template clarification register

**Evidence and working decision:** The report template was supplied by the department HOD (reported by team representative). On 9 December 2026, the team representative confirmed that the team will use that template as the official *working* report format, adapt wording to the EduAnalytics project, and incorporate any changes subsequently requested by the Guide or HOD. This is a team drafting decision, not evidence of final academic approval. The six-page `EduAnalytics Synopsis (V1).pdf` was submitted to the project guide; no explicit acceptance/sign-off has been supplied. Its cover uses "DATA SCIENCE & ENGINEERING," its institutional footer uses "Dept. of CSE (Data Science)," and its guide line uses "Dept. of Computer Science & Engineering." Preserve this distinction until the official report wording is confirmed. The synopsis footer identifies academic year 2026–2027. Do not reproduce USNs or other private identifiers in this public tracker.

| ID | Observed issue | Evidence-informed disposition | Status |
| --- | --- | --- | --- |
| TC-01 | Declaration refers to seventh semester | BCD586 is the fifth-semester mini-project in the supplied VTU scheme; use fifth semester in the report draft, subject to college final review | Resolved for drafting; final proof pending |
| TC-02 | Four student entries on front matter and signature blocks | Submitted synopsis identifies a three-member team; adapt placeholders to three, in private report only | Resolved for drafting; private entry pending |
| TC-03 | Programme/department shown as CSE in department template | For the working draft, use the programme wording in the submitted synopsis, preserving the department-specific wording where appropriate; update if the Guide/HOD requests a change | Drafting decision set; final review pending |
| TC-04 | Academic year shown as 2025–2026 in template | Submitted synopsis consistently uses 2026–2027; use this as the drafting baseline and confirm at final college review | Resolved for drafting; final proof pending |
| TC-05 | Certificate refers to a project seminar and seminar requirements | Adapt the template wording to the BCD586 mini project in the working draft; preserve signature/approval areas and revise wording if directed by the Guide/HOD | Drafting approach set; final wording/sign-off pending |
| TC-06 | Declaration table repeats Name 1 | Replace placeholders with three correct entries and fifth-semester wording in the private draft; keep unsigned and incorporate Guide/HOD corrections | Drafting approach set; final text pending review |
| TC-07 | Contents order and preliminary page references disagree with actual front matter | Regenerate actual contents/lists after report layout and pagination | Pending implementation |
| TC-08 | Chapter 3–6 titles are blank | Use the seven-chapter outline in Section 3.3 for drafting; adjust chapter titles/order if the Guide/HOD requests changes | Provisional drafting outline adopted; review pending |
| TC-09 | Faculty names, roles, qualifications and guide fields are pre-filled or placeholders | Use the submitted synopsis for guide details in the private draft; verify and correct official signatories during Guide/HOD review; no signatures or approval presumed | Drafting reference set; formal verification pending |
| TC-10 | Body typography, spacing, margins, page limit, reference style and binding not prescribed | Preserve the HOD-provided template styling; use consistent provisional styling for new chapters; make department-requested adjustments during review | Working baseline set; detailed rules may change |
| TC-11 | Submission method, copy count, presentation duration and deadline not specified | Do not invent these details; capture them in P1.06/P5.01 when announced and review again before submission | Deferred to scheduling/submission checks |

### 3.2.1 Synopsis evidence and traceability

The submitted six-page synopsis supplies: project title and three-member team on p. 1; descriptive-analytics abstract, introduction and problem statement on p. 2; objectives and a literature survey citing Cortez and Silva, Arnold and Pistilli, and Moodle on p. 3; a client-server system-flow diagram on p. 4; canonical CSV fields, the UCI grade-scale/studytime caveat, technology stack and indicative hardware/software requirements on p. 5; expected outcome and nine references on p. 6. Treat these as **submitted synopsis content**, not independent implementation verification or final approval. The schematic is a useful starting point for P2.06 but must be checked against current source code and documented validation branches.

The synopsis calls the UCI source study-time field categorical, with canonical `studytime` left blank in UCI-derived CSV. The prepared demonstration files retain original category codes by team direction, and Sprint 7 categorical handling was observed in both dashboards. This differs from frozen Section 3.3 and the submitted synopsis; document and reconcile the discrepancy under P1.10 without silently changing either baseline. The synopsis describes expected outcomes, not proven efficiency improvements; do not claim measured time savings without evidence. Verify actual bibliographic details and links before incorporating the nine provisional references into Chapter 2.

**P1.05 complete for documentation planning (team decision, 9 December 2026).** The HOD-provided template is the working format. Adapt project-specific text and placeholders in the private report draft, then incorporate Guide/HOD feedback during later review. Completion of P1.05 does **not** establish approval of the final report, certificate language, chapter titles or submission arrangements. Remaining details are tracked under P1.06, P4.01/P4.09, P6.06–08 and P7.01.

### 3.3 Working report outline (subject to Guide/HOD review)

Follow the preliminary page order in Section 3.1. Chapters 1, 2 and 7 and the unnumbered closing sections use the template titles; Chapters 3–6 are working titles because the template leaves them blank. Do not fix page ranges before layout.

| Section | Proposed contents |
| --- | --- |
| Chapter 1 — Introduction | Background, problem statement, objectives, scope and intended users |
| Chapter 2 — Literature Review | Relevant educational data analytics literature, existing approaches, comparative discussion and project gap |
| Chapter 3 — System Requirements and Analysis | Existing and proposed system; functional/non-functional requirements; hardware/software requirements; scope and feasibility |
| Chapter 4 — System Design | Architecture, use cases, DFD, ER diagram, database design and application workflow |
| Chapter 5 — Methodology and Implementation | Dataset preparation and validation, authentication, dataset management, descriptive analytics, filtering, CSV export, deployment and backup |
| Chapter 6 — Testing and Validation | Testing approach, representative test cases, regression evidence, LAN/security verification, defect fixes and acceptance traceability |
| Chapter 7 — Result | Actual screenshots, verified sample analytics and export outputs, interpretation and limitations |
| Conclusion and Future Enhancement | Achievements, limitations and future work, without representing excluded functionality as implemented |
| References | Authentic research sources, UCI dataset citation and relevant technical documentation |

Appendices only if required or approved. Literature claims must have traceable references; the project does not claim predictive accuracy, causal effects, institution-wide production readiness or educational outcome improvements without evidence.

## 4. Workspace, Privacy and Version Control

### 4.1 Repository separation

The Sprint 10 tracker is intended for `EduAnalytics/docs/Sprint_10_VTU_Report_and_Presentation.md`. Academic working files are maintained privately **outside** the main Git repository. Proposed layout (not a statement of existing directories):

```text
Projects/
├── EduAnalytics/                    # Git-tracked application repository
│   ├── README.md
│   └── docs/
│       ├── MVP_Scope_and_Requirements.md
│       ├── Sprint_9_Testing_and_Quality_Assurance.md
│       ├── Sprint_10_VTU_Report_and_Presentation.md
│       ├── diagrams/                 # Optional reviewed technical assets only
│       └── screenshots/              # Optional reviewed synthetic-data assets only
├── EduAnalytics_Academic/           # Private, outside Git repository
│   ├── college_guidelines/
│   ├── report/
│   ├── presentation/
│   ├── diagrams/
│   ├── screenshots/
│   ├── evidence/
│   ├── references/
│   └── final_submission/
└── EduAnalytics_Backups/            # Existing external backup convention
```

Use restricted-access shared storage for academic collaboration if the team chooses. Keep versioned drafts and private backups. Do not put the academic workspace inside the main repository; if a temporary academic folder is inadvertently created there, exclude it and review staged files before committing.

### 4.2 Publication rules

| Material | Handling |
| --- | --- |
| Sprint 10 tracker, approved README updates | Commit/push progressively after review |
| Technical diagrams, sanitized screenshots and technical evidence | May be committed when verified, useful and approved for repository publication |
| College template, report drafts, final report, presentation, viva preparation | Private during development and evaluation; submit directly to the college |
| Sanitized final report/presentation | Optional publication only after evaluation, subject to college/guide policy and team agreement; not a sprint closure requirement |
| Public UCI research data and its reviewed adaptations, with source attribution and license | May be committed after review; see `data/README.md`; do not include private institutional data |
| USNs, signed certificates/declarations, signatures, private institutional student data, credentials, secrets, local databases/backups | Do not publish in the repository |

Do not embed private academic links or personal academic identifiers in the public tracker. Review screenshots, file metadata, exports, logs and diffs before publication. Use synthetic or properly pseudonymized and approved demonstration data. Repository commits do not constitute academic approval.

## 5. Phase Plan and Acceptance Criteria

Work on one pending action at a time. Inspect evidence, carry out the action, verify the result, update the action checkbox and record evidence in this document before proceeding. A checked task means its acceptance criteria have been demonstrated, not merely that work was attempted. A phase closes only after all required actions are complete or a formally approved disposition is recorded; a failed Must requirement remains a blocker until resolved or explicitly documented as such.

### Phase 1 — Documentation Planning and Evidence Collection

**Status:** In Progress

- [x] **P1.01** Identify the VTU mini-project evaluation criteria from the supplied scheme (pp. 5–6).
- [x] **P1.02** Establish the frozen Version 1.0 specification as the scope baseline.
- [x] **P1.03** Record team-reported Sprint 9 completion and push; independent Git verification is P1.07.
- [x] **P1.04** Inspect the supplied college report template and identify the preliminary page order, observed formatting, chapter placeholders and discrepancies (Section 3).
- [x] **P1.05** Establish the HOD-provided template as the working report format and agree to adapt EduAnalytics-specific wording, semester, team entries and chapters in a private draft. Record the team decision and defer requested corrections/formal approval to Guide/HOD review (Section 3.2).
- [x] **P1.06** Confirm private academic workspace and shared team responsibilities. Team representative confirmed workspace created outside Git, DOCX/PDF/PPTX as working formats, and that no submission deadline has been announced. Formal submission specifications remain pending announcement and will be checked before delivery (E10-008).
- [x] **P1.07** Record current Git branch, commit ID, remote tracking state and working-tree status; verify the delivered GitHub revision. Sprint 9 closure document content is to be inspected under P1.08/P1.10.
- [x] **P1.08** Collect current README, Sprint 3–9 records, optional Developer Administration record, source tree, database models and relevant tests (E10-010; collection complete, not exhaustive QA).
- [ ] **P1.09** Confirm both selected UCI source files (Mathematics and Portuguese), conversion method, provenance, grade scale, absence units, handling of optional fields and demonstration datasets. Sheet values, imports and unfiltered dashboard evidence verified; README prepared; local file review and commit/push verification pending (E10-011–014).
- [ ] **P1.10** Compile acceptance evidence, regression results and unresolved limitations; reconcile any discrepancies with actual implementation and frozen requirements.
- [ ] **P1.11** Approve report outline, presentation structure, deliverables, privacy rules and ownership with the team/guide as appropriate.

**Exit criteria:** Template and formatting decisions recorded, evidence baseline identified and traceable, dataset and implementation facts established, and documentation plan approved. No invented institutional details or unresolved required-input ambiguities treated as verified.

### Phase 2 — System Architecture and Technical Diagrams

**Status:** Pending

- [ ] **P2.01** Inspect the actual Flask entry point, configuration, routes, templates, static assets, services and database models.
- [ ] **P2.02** Prepare the system architecture diagram, including browser clients, host PC/Waitress, Flask application, processing and database boundaries.
- [ ] **P2.03** Prepare the use-case diagram for Administrator and Educator with verified role permissions.
- [ ] **P2.04** Prepare context and appropriate detailed data-flow diagrams for upload, validation, import, analytics and export.
- [ ] **P2.05** Prepare ER diagram and database dictionary from actual models, keys, relationships and constraints; distinguish proposed entities from implemented tables.
- [ ] **P2.06** Prepare the application workflow diagram with relevant validation/error branches.
- [ ] **P2.07** Review all diagrams against the baseline, save editable sources and export readable figures; publish only approved non-sensitive assets.

**Exit criteria:** Diagrams match implementation, use consistent labels and readable notation, and have captions/source references suitable for the report.

### Phase 3 — Application Screenshots and Dataset Evidence

**Status:** Pending

- [ ] **P3.01** Prepare an isolated demonstration environment and approved dataset without exposing real institutional records or credentials.
- [ ] **P3.02** Record dataset provenance, canonical CSV, conversion decisions and metadata; verify missing-data handling and valid record counts.
- [ ] **P3.03** Capture setup/login, Administrator and Educator views and account management as applicable.
- [ ] **P3.04** Capture dataset upload, preview, validation feedback, import success, dataset management and record details.
- [ ] **P3.05** Capture analytics overview, grade distribution, assessment comparison, supported study-time/absence analysis and interactive filtering.
- [ ] **P3.06** Capture filtered CSV export and independently reconcile matching records, headers and filter/dataset context.
- [ ] **P3.07** Independently verify representative summary statistics, chart interpretations and empty/missing-data behavior; preserve evidence of the selected dataset and filters.
- [ ] **P3.08** Review screenshot privacy, consistency, resolution and captions; organize approved files in the private workspace.

**Exit criteria:** Authentic screenshots and reproducible results are available, traceable to a known dataset and application revision; no unsupported numerical results or exposed personal data.

### Phase 4 — Project Report Preparation

**Status:** Pending

- [ ] **P4.01** Create the private editable report from the approved college Word template; populate the title page, certificate and declaration with approved details (unsigned until authorized).
- [ ] **P4.02** Draft Chapter 1 with problem, objectives and frozen scope.
- [ ] **P4.03** Research and write Chapter 2 with genuine, relevant and verified citations; avoid fabricated literature and unsupported research claims.
- [ ] **P4.04** Draft Chapters 3 and 4 with verified requirements, design, diagrams and database schema.
- [ ] **P4.05** Draft Chapter 5 with dataset preparation and actual implementation workflow.
- [ ] **P4.06** Draft Chapter 6 with test evidence, known limitations and defect disposition.
- [ ] **P4.07** Draft Chapter 7 with verified results, screenshots and interpretation.
- [ ] **P4.08** Draft Conclusion and Future Enhancement, Abstract and Acknowledgement; complete references and abbreviations.
- [ ] **P4.09** Apply approved formatting, figure/table captions and cross-references; generate contents and lists with actual page numbers.
- [ ] **P4.10** Export a review PDF and check that editable and PDF copies agree; retain privately.

**Exit criteria:** All approved sections are drafted, evidence-backed, cited and formatted; draft DOCX and PDF are ready for technical and guide review. No approval/signature is represented as obtained prematurely.

### Phase 5 — Presentation Preparation

**Status:** Pending

- [ ] **P5.01** Confirm presentation duration, slide requirements and team speaking allocation.
- [ ] **P5.02** Prepare slide narrative: problem, objectives, related work, proposed solution, scope and technology stack.
- [ ] **P5.03** Add architecture, methodology, core workflows, screenshots, representative analytics results and test evidence.
- [ ] **P5.04** Include limitations, future enhancements, conclusion and references as appropriate; distinguish descriptive analytics from prediction.
- [ ] **P5.05** Review slide readability, timing feasibility, technical consistency and handoff to the live demo; save PPTX and PDF copy if useful or required.

**Exit criteria:** A complete presentation matches the report and approved evaluation format. Full demonstration rehearsal and viva practice remain Sprint 11 activities.

### Phase 6 — Technical Review and Quality Assurance

**Status:** Pending

- [ ] **P6.01** Cross-check every implementation claim and diagram against source code and approved scope.
- [ ] **P6.02** Cross-check dataset provenance, grade scale, units, missing values, calculations and filter/export consistency against evidence.
- [ ] **P6.03** Verify historical QA evidence and rerun relevant tests if the baseline changes or a fresh run is needed; record date, environment, revision, command and actual result.
- [ ] **P6.04** Review requirements/acceptance traceability, including independent README setup, export context, LAN/firewall boundaries and limitations; record open gaps without claiming they passed.
- [ ] **P6.05** Verify references, citations, attribution, academic integrity and any applicable college AI-use disclosure requirements.
- [ ] **P6.06** Review front matter, names/roles privately, chapter order, page numbering, figures, tables, spelling, Word/PDF rendering and print readability.
- [ ] **P6.07** Review presentation/report agreement and privacy of all proposed public assets; address feedback and reverify corrections.
- [ ] **P6.08** Obtain team and applicable guide review of the final candidate; record decisions and outstanding issues.

**Exit criteria:** No unresolved issue prevents report/presentation handover; unresolved Must failures are clearly identified as release blockers, not silently waived. Academic materials are ready for approval with no fabricated evidence.

### Phase 7 — Final Approval and Sprint 11 Handover

**Status:** Pending

- [ ] **P7.01** Obtain explicit team approval and record applicable guide approval or pending formal academic signatures accurately.
- [ ] **P7.02** Finalize and privately archive report DOCX/PDF, presentation PPTX and supporting assets; verify final file versions and submission readiness.
- [ ] **P7.03** Update README and Sprint 10 tracker as appropriate without including private academic contents or identifiers.
- [ ] **P7.04** Review Git status and staged changes; after explicit approval, commit/push only approved tracker and technical assets, then record the actual commit and push verification.
- [ ] **P7.05** Record remaining limitations, academic submission state, demo assets and Sprint 11 handover actions; update phase/sprint status only after acceptance.

**Exit criteria:** Approved deliverables are preserved privately; approved repository updates are verified; Sprint 11 receives a clear handover. Public release of the academic report/presentation and completion of the actual evaluation are not required to close Sprint 10.

## 6. Dataset and Evidence Rules

The frozen canonical CSV header is:

```csv
student_name,g1,g2,g3,studytime,absences
```

`student_name` and `g3` are required; other values may be blank. UCI source `G1`, `G2`, `G3` map to lowercase fields; the source grade scale is 0–20. Use pseudonymous display labels, not fabricated real identities. UCI `studytime` codes are categories, not measured weekly hours. Under frozen Section 3.3, leave canonical `studytime` blank for UCI-derived records unless an explicitly approved schema change exists. Investigate any different implementation or documentation behavior rather than silently reconciling it. The actual UCI demonstration CSVs retain codes 1–4 and original absence counts; current analytics recognizes categorical study time using the source filename and valid observed codes. This is a recorded deviation from frozen Section 3.3, not an approved amendment. See Section 8.2.2 and O10-06. Use a separate dataset with verified measured hours if needed to illustrate numerical study-hour charts; no such additional dataset is claimed prepared. Do not confuse absence counts with attendance percentages or infer causality from correlation.

Record each results claim with dataset identifier/source, conversion method, scale, row count, selected filters, calculation method, revision and evidence reference. Do not substitute generated mockups for actual application screenshots. No fresh test pass is claimed until a run has been performed and recorded.

## 7. Deliverable Register

| ID | Deliverable | Location / format | Status |
| --- | --- | --- | --- |
| D10-01 | Sprint 10 tracking document | Repository / Markdown | Updated through dataset verification; untracked locally per E10-014 |
| D10-02 | Architecture diagram | Private / editable source + SVG or PNG | Pending |
| D10-03 | Use-case diagram | Private / editable source + SVG or PNG | Pending |
| D10-04 | Data-flow diagrams | Private / editable source + SVG or PNG | Pending |
| D10-05 | ER diagram and database dictionary | Private / editable source + figure/table | Pending |
| D10-06 | Application workflow diagram | Private / editable source + SVG or PNG | Pending |
| D10-07 | Application screenshots | Private / PNG | Two import and eight analytics screenshots supplied; private storage confirmation and remaining workflow/role/filter captures pending |
| D10-08 | Dataset, results and testing evidence | Reviewed public UCI CSV/README in `data/`; private QA evidence and screenshots | Both UCI conversions and unfiltered results verified; README prepared; local publication review and remaining QA pending |
| D10-09 | Mini-project report | Private / DOCX and PDF | Pending |
| D10-10 | Project presentation | Private / PPTX; PDF if useful/required | Pending |
| D10-11 | Closure and Sprint 11 handover | Repository / tracker record; private materials separately | Pending |

Technical assets D10-02–08 may be selectively published only after verification and privacy review. Public UCI dataset files and attributed adaptations are intended for `data/`; private screenshots and institutional records remain outside Git. Private deliverables are not expected to be pushed to GitHub.

## 8. Initial Evidence and Open Issues

### 8.1 Evidence log

| Evidence ID | Action | Date | Evidence and outcome |
| --- | --- | --- | --- |
| E10-001 | P1.01 | 2026-12-09 | Supplied VTU scheme, pp. 5–6: BCD586 evaluation and no SEE identified. |
| E10-002 | P1.02 | 2026-12-09 | Frozen MVP specification Sections 3–4, 8, 11–13 identified as scope, acceptance and delivery baseline. |
| E10-003 | P1.03 | 2026-12-09 | Team representative stated Sprint 9 is complete and pushed. Exact commit/remote state not yet verified; P1.07 remains open. |
| E10-004 | P1.04 | 2026-12-09 | Supplied nine-page MyCEM Word template inspected (text, page previews and Word formatting); findings and proposed chapter outline in Section 3. No guide approval claimed. |
| E10-005 | P1.05 (source review) | 2026-12-09 | Team representative confirms report template was provided by department HOD; reviewed submitted six-page `EduAnalytics Synopsis (V1).pdf`: title/degree/year/team and guide, workflow and references. Synopsis submitted to guide, not documented as approved. Remaining TC items are open. |
| E10-006 | P1.05 (planning closure) | 2026-12-09 | Team representative explicitly chose to use the HOD-provided report template, adapt EduAnalytics wording for the draft, then implement Guide/HOD corrections during later review. P1.05 closed for planning; no final college approval claimed. |

| E10-007 | P1.07 | 2026-12-09 | Team-provided PowerShell evidence: `main`; local `HEAD` and `origin/main` at `b932da7122416bb62a8d4ef0094ef34874ac4f12`; `git ls-remote origin HEAD` returned same SHA; last commit `Improve README project documentation` dated 2026-11-08. `git status --short --branch` showed only untracked `docs/Sprint_10_VTU_Report_and_Presentation.md`. The file inventory confirms Sprint 9 document exists, but its closure content was not independently read in this check (P1.08/P1.10). |

| E10-008 | P1.06 | 2026-12-09 | Team representative explicitly confirmed the private `EduAnalytics_Academic` workspace is created and verified outside the repository, the three members will collaborate on report and presentation, and DOCX, PDF and PPTX are the agreed working formats. Submission deadline has not been announced; final institutional formats, copy counts and presentation duration await department instruction. No direct filesystem verification was performed by the assistant. P1.06 closed for planning; submission rules remain an open dependency. |
| E10-009 | P1.08 (initial source inventory) | 2026-12-09 | Uploaded README and frozen MVP specification directly reviewed; prior local PowerShell output establishes Sprint 3–9 document names and `app/`, `scripts/`, `tests/` directories at repository revision `b932da7`. Contents of Sprint 3–9 records, Flask entry points, SQLAlchemy models and tests have not yet been inspected. Public GitHub page could not be retrieved during this review; P1.08 remains open. |

| E10-010 | P1.08 (source collection) | 2026-12-09 | Repository read-only review at delivered baseline `b932da7`: README, Sprint 3–9 and Developer Administration documentation, source tree, Flask factory/blueprints, models and test definitions inspected. Six tables identified; historical QA evidence and potential discrepancies recorded in Section 8.2.1. P1.08 complete for collection, not a fresh regression or exhaustive acceptance audit. |
| E10-011 | P1.09 (dataset preparation) | 2026-12-09–13 | Original Mathematics and Portuguese Google Sheets and separate processed sheets inspected; 395 and 649 rows respectively. Retained grades, study-time categories and absence counts compared row by row with original sheet values, with generated display labels and exact six upload headers. Zero invalid or missing processed records; source sheets unchanged. Actual local file bytes and original `student.txt` not independently verified. |
| E10-012 | P1.09 (application evidence) | 2026-12-13 | Team supplied two import-completion screenshots and four unfiltered dashboard screenshots per subject. Imports complete, 395 and 649 records, scale 20; independently computed summary metrics match displayed values. Charts visually consistent; UCI categorical study-time handling observed. Absence labels use days and application academic-year metadata 2026–27 is demonstration context, not UCI collection year. Filtered export, individual chart points and full regression not verified by these screenshots. |
| E10-013 | P1.09 (dataset documentation) | 2026-12-13 | `data/README.md` prepared with source attribution/license, manual Google Sheets mapping, exact headers, verified statistics and limitations. Team questioned need for a conversion script; decision recorded to skip optional script and retain documented manual reproduction steps. Private screenshot directory/naming proposed; actual local storage not independently confirmed. |
| E10-014 | P1.09 (working-tree check) | 2026-12-13 | Team-provided `git status`: branch `main`, reported up to date with `origin/main`, only untracked `data/` and `docs/Sprint_10_VTU_Report_and_Presentation.md`, nothing staged. This does not establish the individual files present under `data/`, current SHA, live remote HEAD, commit or push. Review exact six dataset files and tracker before staging; verify delivery after commit. |

For subsequent entries record action ID, actual date, evidence location or non-sensitive reference, outcome, reviewer and any follow-up. Keep confidential evidence in the private workspace.

### 8.2 Phase 1 evidence-collection packet (prepared 9 December 2026)

The team has adopted the HOD-provided report template, the submitted synopsis establishes the academic drafting baseline, and the frozen MVP specification and supplied README provide a source-based feature inventory. **The initial planning inputs have since been supplemented by source review, verified sheet values and actual application screenshot evidence (E10-010–014).** This packet makes the remaining actions reproducible without inventing completion evidence.

| Action | What is available now | Evidence still required for closure |
| --- | --- | --- |
| P1.06 | Team confirms private academic workspace created/verified outside Git, shared team collaboration, DOCX/PDF/PPTX working formats; submission deadline not announced (E10-008) | Completed for planning; confirm official submission/binding requirements when announced (P5.01/P7.02) |
| P1.07 | Verified 9 December 2026: `main`, commit `b932da7122416bb62a8d4ef0094ef34874ac4f12`, matching local `HEAD`, `origin/main`, and remote `HEAD`; untracked Sprint 10 tracker only | Git delivery/revision verified; inspect contents of Sprint 9 closure under P1.08/P1.10 |
| P1.08 | Repository source and historical records inspected (E10-010; Section 8.2.1) | Completed for evidence collection; acceptance reconciliation remains P1.10 |
| P1.09 | Both source/processed sheets verified, actual imports and unfiltered dashboard metrics checked, README prepared, optional script skipped (E10-011–014; Section 8.2.2) | Review local dataset file list and staged contents; commit/push reviewed files and verify delivery. Reconcile study-time contract and absence-unit labels in P1.10; full Phase 3 checks remain pending |
| P1.10 | Historical Sprint 9 result of 171 tests passed and source/QA review findings recorded; both live UCI dashboards supplied | Reconcile stale Sprint 9 status, independent setup, backup/firewall evidence, dynamic optional grades, export context, categorical study-time contract and absence labels; record dispositions and retest as needed. No fresh test run assumed |
| P1.11 | Seven-phase sprint plan, working seven-chapter outline, proposed deliverables and privacy rules | Explicit team approval of plan/owners; guide review of report draft later; unresolved institutional submission rules tracked without invented dates |

**Read-only PowerShell evidence collection from the local project root:**

```powershell
# Run locally in EduAnalytics; review output before sharing
Get-Location
git branch --show-current
git rev-parse HEAD
git status --short --branch
git remote -v
git log -1 --format=fuller
git ls-remote origin HEAD
Get-ChildItem docs -File | Select-Object Name
Get-ChildItem . -Directory | Select-Object Name
Get-ChildItem -Recurse -File -Include '*student-mat*','*student-por*','*.csv' |
    Select-Object FullName,Length
```

Do not paste passwords, environment-variable secrets, database contents, private student CSV rows or student identifiers into public tracking notes. If Git remote access fails, record the failure instead of treating the push as verified. Review the command results against actual files before changing any P1.06–P1.11 checkboxes.

### 8.2.1 Repository source and QA evidence (P1.08)

Read-only review of the delivered baseline `b932da7` established the following; details remain subject to acceptance reconciliation in P1.10 and diagram review in Phase 2.

- Flask application factory registers authentication, administration, dataset, analytics, developer and setup blueprints; SQLite foreign keys are enabled. Waitress is used for Windows host startup.
- Actual models in `app/models.py`: `Institution`, `User`, `Dataset`, `StudentRecord`, `UploadError`, `AuditEvent`. Institution-to-user, user-to-dataset, dataset-to-student-record and dataset-to-upload-error are one-to-many; the error dataset foreign key is nullable. Audit actor ID is not a declared foreign key. Dataset institution access is through the uploader; this is not evidence of multi-institution management.
- Sprint 5 recorded a historical 395-record UCI import, with categorical study time left blank. Sprint 9 recorded a separate six-record synthetic QA dataset. Neither proves the current dataset files; E10-011–012 supply separate evidence for the new demonstrations.
- Sprint 9 records 171 tests passed on 8 November 2026 (31.50 s), Windows/Android independent browser sessions, role restrictions, invalid-row exclusion and logout retest. Some checklist/header/summary fields remain stale despite the documented closure decision. No fresh test run or independent separate Windows-user setup is established.
- `app/datasets/routes.py` derives upload headers from configured assessment labels, with literal asterisks on required columns. Configured G1/G2 values are validated numerically; blank values may be rejected even though the frozen contract describes optional values. Review in P1.10.
- `app/analytics/routes.py` uses the same accessible dataset and filters for CSV export; the exported filename identifies the dataset and timestamp, but clear filter-context metadata is not established. Review against the frozen export requirement.
- `app/analytics/routes.py` and `app/analytics/services.py` support UCI categorical study-time codes when recognized by filename and values; absence groups currently use day-based labels. Source inspection and dashboard evidence establish a documentation/semantic discrepancy, not a completed corrective change.

### 8.2.2 UCI dataset verification packet (P1.09)

Source: Cortez, P. (2008). *Student Performance* [Dataset]. UCI Machine Learning Repository. <https://doi.org/10.24432/C5TG7T>. CC BY 4.0; see `data/README.md` for attribution, mappings and limitations. The original files are semicolon-separated; manual Google Sheets preprocessing preserves row order and five source attributes, creates `MAT Student 001`–`395` and `POR Student 001`–`649` display labels, and exports comma-separated CSV with generated headers:

```csv
Student Name *,First Period Grade *,Second Period Grade *,Final Grade *,Study Time,Absences
```

| Source / processed file | Records | Scale | Invalid / missing processed rows |
| --- | ---: | --- | ---: |
| `raw/student-mat.csv` → `processed/uci_mathematics.csv` | 395 | 0–20 | 0 |
| `raw/student-por.csv` → `processed/uci_portuguese.csv` | 649 | 0–20 | 0 |

Both files represent subject-specific records, not necessarily 1,044 unique individuals or a verified single class. The five retained source values match row by row in the Google Sheets. The application accepts both files, with source-filename recognition and original study-time categories 1–4 (under 2, 2–5, 5–10, over 10 hours/week). These codes are not exact hours. Absences preserve original counts, not verified days. No conversion script is required; the team chose documented manual preprocessing. The source sheets were not edited.

| Unfiltered reference statistic | Mathematics | Portuguese |
| --- | ---: | ---: |
| Records | 395 | 649 |
| Average G1 | 10.91 | 11.40 |
| Average G2 | 10.71 | 11.57 |
| Average G3 | 10.42 | 11.91 |
| Median G3 | 11 | 12 |
| Standard deviation G3 (rounded) | 4.58 | 3.23 |
| Q1 / Q3 | 8 / 14 | 10 / 14 |
| Minimum / maximum G3 | 0 / 20 | 0 / 19 |
| Grade-band counts (very low, low, moderate, good, high) | 39, 63, 162, 107, 24 | 16, 49, 308, 230, 46 |
| Study-time category counts (1–4) | 105, 198, 65, 27 | 212, 305, 97, 35 |
| Absence group counts (0, 1–5, 6–10, >10) | 115, 134, 80, 66 | 244, 234, 122, 49 |
| Average absence count | 5.71 | 3.66 |

Summary statistics independently calculated from processed sheets and compared with unfiltered dashboard screenshots (13 December 2026); charts were visually consistent. The screenshots are not proof of individual plotted values, all filters, export correctness or missing-data behavior. The local running application revision was not separately established for these screenshots. Retain the original screenshots privately (two import, four per subject); proposed paths are `screenshots/datasets/` and `screenshots/analytics/{mathematics,portuguese}/` in the external academic workspace. Local archival confirmation is pending. Use corrected screenshots for final report if labels change.

| P1.09 subtask | Status |
| --- | --- |
| Source datasets selected and inspected | Complete |
| Both processed sheets populated | Complete |
| Retained values and headers verified | Complete |
| Both live imports verified | Complete |
| Mathematics unfiltered dashboard verified | Complete |
| Portuguese unfiltered dashboard verified | Complete |
| Dataset README prepared | Complete; local copy/staged review pending |
| Conversion script | Not required; skipped by team decision (not counted) |
| Local file review and Git delivery verification | Pending |

**P1.09 subtask progress: 7/8 (87.5%)**, excluding optional script. Keep P1.09 open until review and Git delivery evidence are recorded. The Phase 3 workflow, privacy and filter/export checks are not closed by this early evidence.

### 8.3 Open issues and dependencies

| ID | Issue | Disposition |
| --- | --- | --- |
| O10-01 | HOD template adopted for drafting and synopsis establishes project wording and academic baseline; final certificate text, programme labels, signatories, styling refinements, deadlines and submission rules may still require changes | Working draft to be reviewed in P4.01/P4.09 and P6.06–08; record deadline as unannounced under P1.06; obtain formal submission details via P5.01/P7.02; formal approval in P7.01. Keep identifiers private |
| O10-02 | Repository baseline verified at `b932da7`; source and Sprint 9 reviewed. Sprint 9 closure narrative conflicts with stale header/checklists/progress fields | Reconcile in P1.10; do not infer release failure from stale fields |
| O10-03 | Both UCI sheet conversions, imports and unfiltered dashboard metrics verified; README prepared; local files and publication not yet verified | Complete local file/staged review and Git delivery in P1.09; verify filtered export, missing-data behavior and screenshot archive in Phase 3 |
| O10-04 | README describes independent Windows-user setup as unverified; frozen acceptance requires a new team member to follow setup independently | Review evidence P1.10/P6.04; coordinate verification with team, track any remaining blocker |
| O10-05 | Effective backup-folder access permissions and host firewall boundary need evidence review | Retain documented limitations; no real institutional data until reviewed; P6.04 |
| O10-06 | Frozen Section 3.3 and submitted synopsis require blank UCI study time, but demonstration CSVs retain categories supported by implementation; absence groups incorrectly label unverified counts as days; configured G1/G2 optional-value behavior and export filter context also need reconciliation | P1.10 controlled disposition and relevant retests; P3.06–07, P6.02–04. Do not silently amend frozen scope or claim unit verification |
| O10-07 | Private report/presentation not yet produced or reviewed | Phases 4–7 |
| O10-08 | Demo imports use academic year 2026–27; actual UCI collection year is not verified; source covers two schools | Document demonstration context, not historical source year; avoid single-class claims. Review metadata before final screenshots (P3.02/P6.02) |

These are open verification items or documentation dependencies, not findings that the application is defective. Record actual defects separately if discovered, including severity, expected/actual behavior, fix decision and retest evidence.

## 9. Definition of Done

- [ ] All seven phases meet their exit criteria, with evidence and approved decisions recorded.
- [ ] College-format report is complete and reviewed, with accurate diagrams, authentic screenshots, verified results and genuine references.
- [ ] Presentation is complete, readable and consistent with the report.
- [ ] Frozen MVP requirements and limitations are accurately represented; no Must-requirement failure is hidden.
- [ ] Applicable academic integrity, privacy and submission rules are satisfied or unresolved requirements explicitly recorded before approval.
- [ ] All three team members review the deliverables and explicit approval is recorded; guide approval/signatures are represented only when actually obtained.
- [ ] Academic materials are archived privately; repository publication is limited to reviewed tracker/technical material.
- [ ] Approved repository changes are committed/pushed and delivery is verified.
- [ ] Sprint 11 handover is documented; live demo and viva rehearsal are not claimed complete in Sprint 10.

## 10. Progress Record and Next Action

| Phase | Status | Completed actions | Completion date |
| --- | --- | ---: | --- |
| 1 — Documentation planning and evidence collection | In Progress | 8/11 | Pending |
| 2 — System architecture and technical diagrams | Pending | 0/7 | Pending |
| 3 — Application screenshots and dataset evidence | Pending | 0/8 | Pending |
| 4 — Project report preparation | Pending | 0/10 | Pending |
| 5 — Presentation preparation | Pending | 0/5 | Pending |
| 6 — Technical review and quality assurance | Pending | 0/8 | Pending |
| 7 — Final approval and Sprint 11 handover | Pending | 0/5 | Pending |

**Phase completion:** 0/7 (0%).  
**Action completion:** 8/54 (14.8%). Phase 1 action completion: 8/11 (72.7%). This is an unweighted count of checklist actions, not an effort estimate.  
**Current action:** P1.09 — dataset verification and publication review. Both UCI conversions, live imports and unfiltered dashboard metrics verified; `data/README.md` prepared; optional script skipped. Review local file inventory and staged changes, commit/push approved dataset files and tracker, and record matching local/remote SHA before closing P1.09. P1.10 acceptance reconciliation and P1.11 planning approval remain open.  
**Sprint approval:** Pending.  
**Sprint 10 commit/push reference:** Pending; 13 December `git status` reports untracked `data/` and tracker, nothing staged (E10-014). No repository writes performed by the assistant.  
**Sprint 11 handover:** Pending.

### 10.1 Change log

| Date | Change | Evidence |
| --- | --- | --- |
| 2026-12-09 | Initial tracker drafted; seven-phase plan, college template analysis, private academic workspace policy and initial evidence established | E10-001–004 |
| 2026-12-09 | Reviewed guide-submitted synopsis and recorded HOD-template provenance; partial evidence collected for P1.05 | E10-005 |
| 2026-12-09 | Adopted HOD template for drafting by explicit team decision; P1.05 completed for planning, pending academic reviews retained; progress 5/54 | E10-006 |
| 2026-12-09 | Prepared Phase 1 source/evidence matrix and read-only local verification commands; P1.06–P1.11 remain unchecked pending actual evidence | Section 8.2 |
| 2026-12-09 | Verified repository baseline, remote `HEAD` match and documentation inventory; closed P1.07, retained Sprint 9 content review under P1.08/P1.10; progress 6/54 | E10-007 |
| 2026-12-09 | Closed P1.06 from explicit team confirmation of private workspace, shared responsibilities and DOCX/PDF/PPTX working formats; deadline not announced. Began P1.08 with uploaded README/MVP review; source and Sprint 9 contents still pending; progress 7/54 | E10-008–009 |

| 2026-12-09 | Completed P1.08 source/evidence collection; recorded model/QA/contract findings and retained reconciliation under P1.10; progress 8/54 | E10-010 |
| 2026-12-09–13 | Verified both UCI sheet conversions and actual imports, independently calculated dashboard reference statistics and reviewed screenshots; prepared dataset README, skipped optional script | E10-011–013 |
| 2026-12-13 | Reviewed team-provided Git status; dataset directory and tracker untracked, local file inventory and commit/push verification pending. P1.09 remains open (7/8 subtasks); overall progress 8/54 | E10-014 |

---

**Current status: IN PROGRESS — PHASE 1.**
