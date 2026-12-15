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
| Sprint 10 status | In Progress — Phases 1–3 complete and delivered; Phase 4 complete (10/10; formatted Word report and review PDF verified); Phase 4 tracker delivery pending; Phase 5 next |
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
| [Sprint 9 QA record](Sprint_9_Testing_and_Quality_Assurance.md) | End-to-end, security, LAN, regression, retest and closure evidence | Delivered baseline verified; closure status corrected and committed at `57fcd65` (E10-026) |
| Sprint 3–8 records and Developer Administration documentation | Supporting implementation and verification evidence | Repository versions reviewed for evidence collection (E10-010) |
| Current source code, models, sample data and running application | Implementation-level verification, diagrams and results | Source reviewed; both UCI datasets and committed CSV mappings verified (E10-010–015); acceptance reconciliation recorded (E10-016); Phase 3 representative workflows, statistics, filters, exact CSV export, optional missing-data and empty-result evidence reviewed (E10-046–064) |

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

- Single Flask application, SQLite/Flask-SQLAlchemy, Pandas (NumPy also declared as a dependency), HTML/CSS/JavaScript, Jinja2 and Plotly.js 2.35.2; authentication with Flask-Login and Werkzeug password hashing; managed Windows startup with Waitress.
- Administrator and Educator roles, guided CSV preview/validation/import, dataset management, analytics dashboard, interactive filters and filtered CSV export.
- Manual database backup and recovery; optional local-only Developer Administration is not a core MVP user role.
- Same-LAN Windows and Android client sessions reported verified in Sprint 9. Independent installation was team-confirmed (E10-020); cross-network and production deployment and exhaustive backup-folder access restrictions remain unverified. The accepted development-only security limitations remain in force (E10-021). Automated backup scheduling is not implemented.
- Historical full regression results: Sprint 5 — 86; Sprint 6 — 136; Sprint 7 — 157; Sprint 8 — 170; Sprint 9 — 171 passed (8 November 2026). These are recorded runs, not cumulative counts. Sprint 10 final local regression: 181 passed in 47.71s (E10-024); corrected validator and tests committed at `57fcd65` (E10-026).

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

**Status:** Complete — 13 December 2026. All nine issues dispositioned for planning; corrected validator and expanded local regression passed (E10-020–024). Working plan confirmed under prior representative direction (E10-017, E10-025). Git delivery verified at `57fcd65` (E10-026).

- [x] **P1.01** Identify the VTU mini-project evaluation criteria from the supplied scheme (pp. 5–6).
- [x] **P1.02** Establish the frozen Version 1.0 specification as the scope baseline.
- [x] **P1.03** Record team-reported Sprint 9 completion and push; independent Git verification is P1.07.
- [x] **P1.04** Inspect the supplied college report template and identify the preliminary page order, observed formatting, chapter placeholders and discrepancies (Section 3).
- [x] **P1.05** Establish the HOD-provided template as the working report format and agree to adapt EduAnalytics-specific wording, semester, team entries and chapters in a private draft. Record the team decision and defer requested corrections/formal approval to Guide/HOD review (Section 3.2).
- [x] **P1.06** Confirm private academic workspace and shared team responsibilities. Team representative confirmed workspace created outside Git, DOCX/PDF/PPTX as working formats, and that no submission deadline has been announced. Formal submission specifications remain pending announcement and will be checked before delivery (E10-008).
- [x] **P1.07** Record current Git branch, commit ID, remote tracking state and working-tree status; verify the delivered GitHub revision. Sprint 9 closure document content is to be inspected under P1.08/P1.10.
- [x] **P1.08** Collect current README, Sprint 3–9 records, optional Developer Administration record, source tree, database models and relevant tests (E10-010; collection complete, not exhaustive QA).
- [x] **P1.09** Confirm both selected UCI source files (Mathematics and Portuguese), conversion method, provenance, grade scale, absence units, handling of optional fields and demonstration datasets. Both sheet conversions, imports, unfiltered dashboard evidence, committed CSV mappings and Git delivery verified (E10-011–015). Accepted source-unit and study-time limitations recorded under P1.10; closure is for dataset evidence, not requirements compliance.
- [x] **P1.10** Compile acceptance evidence, run a fresh baseline regression, and resolve or explicitly approve evidence-backed dispositions for R10-01–09; retest applicable changes and record final regression. All nine dispositions recorded; finite study-time validation corrected and ten new direct-validator cases included in the local full-suite result of 181 passed in 47.71s (E10-020–024; Section 8.2.3). Accepted discrepancies remain visible for final acceptance.
- [x] **P1.11** Adopt working report outline, presentation structure, deliverables, privacy rules and shared ownership for continued drafting. Existing representative direction and working-format/shared-responsibility decisions retained; reopened verification gate satisfied (E10-017, E10-024–025; Section 8.2.4). Individual allocations and formal whole-team/Guide/HOD approvals remain later gates.

**Exit criteria:** Template and formatting decisions recorded, evidence baseline identified and traceable, dataset and implementation facts established, and documentation plan approved. No invented institutional details or unresolved required-input ambiguities treated as verified.

**Exit decision (13 December 2026):** Phase 1 complete for planning after fresh baseline, nine issue dispositions and final local regression. P1.10 and P1.11 closed under the representative’s earlier request to complete Phase 1 after verification. The four closure changes were committed and delivery verified at `57fcd65` (E10-026). No final MVP, production-security or academic sign-off is claimed.

### Phase 2 — System Architecture and Technical Diagrams

**Status:** Complete — 13 December 2026; 7/7 actions. Eleven editable technical diagrams and one database dictionary prepared and reviewed; PNG exports confirmed by the team representative (E10-045). Final exported-file inspection, archive placement and retained proofreading/technical limitations will be checked in P6.01/P6.06–07 and P7.02. Phase 2 tracker delivery verified at `6d7d80a` on 14 December 2026 (E10-046).

- [x] **P2.01** Inspect the actual Flask entry point, configuration, routes, templates, static assets, services and database models. Source baseline `57fcd65`; module, data, deployment and diagram-boundary inventory recorded in Section 8.4 (E10-027).
- [x] **P2.02** Prepare the system architecture diagram, including browser clients, host PC/Waitress, Flask application, processing and database boundaries. Editable architecture source and SVG/PNG exports prepared; Canva working alternatives created and content reviewed (E10-028–030; Section 8.5). Final selection, visual proof and private archival confirmation remain P2.07.
- [x] **P2.03** Prepare the use-case diagram for Administrator and Educator with verified role permissions. Final team-edited Canva Page 4 reviewed against the source baseline; both actors, nine use cases and all 17 undirected associations verified (E10-031–032; Section 8.6). Final rendered-image review and private export/archive confirmation remain P2.07.
- [x] **P2.04** Prepare context and appropriate detailed data-flow diagrams for upload, validation, import, analytics and export. Team-created Canva Pages 5–7 prepared, reviewed against actual source and accepted for this action (E10-034–036; Section 8.7). Context accepted as a high-level summary; focused detailed DFDs cover academic data processing. Final cross-diagram proof and updated exports remain P2.07.
- [x] **P2.05** Prepare ER diagram and database dictionary from actual models, keys, relationships and constraints; distinguish proposed entities from implemented tables. Verified six implemented tables, 51 columns, six primary keys, four declared foreign keys and the unique email constraint against `app/models.py`; team-created editable Canva Page 8 and complete Markdown dictionary prepared and reviewed (E10-038–040; Section 8.8). Final rendered export and private archival confirmation remain P2.07.
- [x] **P2.06** Prepare the application workflow diagram with relevant validation/error branches. Three focused editable Canva workflows on Pages 9–11 prepared and reviewed to avoid duplication of the existing import and analytics pipelines (E10-042–043; Section 8.9).
- [x] **P2.07** Review all diagrams against the baseline, save editable sources and export readable figures; publish only approved non-sensitive assets. Saved 11-diagram collection and dictionary reviewed; team representative confirmed PNGs already exported. Closed for diagram preparation/review and team-confirmed export (E10-044–045; Section 8.10); independent final PNG readability and private archive checks deferred to P6.06–07/P7.02. Known diagram limitations remain documented for P6.01.

**Exit criteria:** Diagrams match implementation, use consistent labels and readable notation, and have captions/source references suitable for the report.

**Exit decision (13 December 2026):** Phase 2 complete for working academic deliverables under the representative's request to complete Phase 2 and subsequent confirmation that PNGs are already exported. Accept the saved-source review and team-reported export for closure; do not claim independent final PNG/print proof, exact local archive inventory, correction of the Page 3 typo or formal academic approval. Retained limitations and final checks are recorded in Section 8.10 (E10-045). Subsequent Phase 2 delivery verified at `6d7d80a` (E10-046); Phase 3 has since closed (Section 8.11).

### Phase 3 — Application Screenshots and Dataset Evidence

**Status:** Complete — 14 December 2026; 8/8 actions. Representative workflows, results and accepted limitations reviewed; 46 PNG screenshots and one verified CSV export inventoried in restricted-access Drive (E10-046–064; Section 8.11). Phase 3 tracker delivery verified at `73524fe` on 15 December 2026 (E10-065).

- [x] **P3.01** Prepare an isolated demonstration environment and approved dataset without exposing real institutional records or credentials. Existing demo-only installation reused; clean local `main` at `6d7d80a`, activated virtual environment, Python 3.15.0, database and both processed files verified by terminal output. Administrator, active Educator, imported counts and absence of real institutional records team-confirmed (E10-046–048). No new database isolation/security test claimed.
- [x] **P3.02** Record dataset provenance, canonical CSV, conversion decisions and metadata; verify missing-data handling and valid record counts. Reused P1.09 provenance, conversion and 5,220-value mapping evidence; two import details reviewed, both local CSVs contain 1,044 rows and zero blank/whitespace values across 6,264 fields (E10-049–051). Optional missing-data behaviour further examined under P3.07.
- [x] **P3.03** Capture setup/login, Administrator and Educator views and account management as applicable. Seven authentication and four account-management PNGs reviewed (E10-052–053). Separate creation/validation alert captures omitted; reactivation not captured. Generic rejected-login image does not independently identify the inactive account. Private identifiers retained only in restricted evidence.
- [x] **P3.04** Capture dataset upload, preview, validation feedback, import success, dataset management and record details. Nine dataset PNGs reviewed (E10-054–055): listing, configuration, upload, valid preview, header/grade validation, exclusion selection, import details and imported values. Successful invalid-row exclusion transaction not independently established by screenshot; existing QA evidence retained.
- [x] **P3.05** Capture analytics overview, grade distribution, assessment comparison, supported study-time/absence analysis and interactive filtering. Eight subject dashboard PNGs and nine Portuguese filter configuration/result PNGs reviewed. Independently checked four filter counts and averages against the committed Portuguese CSV at `6d7d80a` (E10-056–057).
- [x] **P3.06** Capture filtered CSV export and independently reconcile matching records, headers and filter/dataset context. Three export PNGs and actual `04_Filtered_Export.csv` reviewed. Six canonical headers, exactly two records and all 12 field values match independently calculated Portuguese combined-filter reference; filter context supplied by screenshots, not embedded in file (E10-058).
- [x] **P3.07** Independently verify representative summary statistics, chart interpretations and empty/missing-data behavior; preserve evidence of the selected dataset and filters. Unfiltered and filtered reference results reconciled; six validation PNGs reviewed, including zero-match filter and five-row synthetic optional-data import. Existing empty-filter qualitative messages retained by explicit team direction; no mandatory code correction or fresh regression implied. Optional-value averages not independently observed (E10-059–061).
- [x] **P3.08** Review screenshot privacy, consistency, resolution and captions; organize approved files in the private workspace. Complete private Drive inventory and sharing metadata verified: 46 expected PNGs and one export CSV, all reported not shared; root owner-only. No matching private academic/screenshot paths in current GitHub tree. Final figure captions and print sizing deferred to report preparation/review (E10-062–064).

**Exit criteria:** Authentic screenshots and reproducible results are available, traceable to a known dataset and application revision; no unsupported numerical results or exposed personal data.

**Exit decision (14 December 2026):** Phase 3 complete for representative evidence collection, results reconciliation and restricted-access archival (E10-064). Local baseline and demonstration-only data were team-confirmed; archive inventory and current repository separation were independently checked. Screenshots with account identifiers remain private; no consent to public release is inferred. The empty-filter interpretation is an explicitly accepted display limitation, not a resolved software defect. Omitted alert/reactivation captures, successful exclusion transaction, optional-value averages, original synthetic CSV and final figure/print proof remain qualified as in Section 8.11. No fresh regression, full acceptance audit or final academic approval is claimed. At this closure, Git delivery was pending; subsequently verified at `73524fe` (E10-065). Phase 4 is now complete.

### Phase 4 — Project Report Preparation

**Status:** Complete — 15 December 2026; 10/10 actions. All report sections drafted, 59-page formatted DOCX and matching review PDF prepared and verified (E10-066–080; Section 8.12). Formal academic approval, local archive confirmation and physical print proof remain pending. Tracker delivery pending.

- [x] **P4.01** Create the private editable report from the approved college Word template; populate the title page, certificate and declaration with approved details (unsigned until authorized).
- [x] **P4.02** Draft Chapter 1 with problem, objectives and frozen scope.
- [x] **P4.03** Research and write Chapter 2 with genuine, relevant and verified citations; avoid fabricated literature and unsupported research claims.
- [x] **P4.04** Draft Chapters 3 and 4 with verified requirements, design, diagrams and database schema.
- [x] **P4.05** Draft Chapter 5 with dataset preparation and actual implementation workflow.
- [x] **P4.06** Draft Chapter 6 with test evidence, known limitations and defect disposition.
- [x] **P4.07** Draft Chapter 7 with verified results, screenshots and interpretation.
- [x] **P4.08** Draft Conclusion and Future Enhancement, Abstract and Acknowledgement; complete references and abbreviations.
- [x] **P4.09** Apply approved formatting, figure/table captions and cross-references; generate contents and lists with actual page numbers.
- [x] **P4.10** Export a review PDF and check that editable and PDF copies agree; retain privately.

**Exit criteria:** All approved sections are drafted, evidence-backed, cited and formatted; draft DOCX and PDF are ready for technical and guide review. No approval/signature is represented as obtained prematurely.

**Exit decision (15 December 2026):** Complete for preparation of the private review candidate, not formal approval or submission. The representative accepted the working drafts and P4.09 formatting, then requested P4.10 and Phase 4 closure. Both report formats were created and checked; the exact final files were reopened for this update and the PDF compared with the P4.09 render. Preserve unsigned front matter, accepted implementation limitations and remaining P6/P7 review gates. Overall 36/54 actions, 66.7%; next P5.01. No application changes, fresh regression or remote write.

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

`student_name` and `g3` are required; other values may be blank. UCI source `G1`, `G2`, `G3` map to lowercase fields; the source grade scale is 0–20. Use pseudonymous display labels, not fabricated real identities. UCI `studytime` codes are categories, not measured weekly hours. Under frozen Section 3.3, leave canonical `studytime` blank for UCI-derived records unless an explicitly approved schema change exists. Investigate any different implementation or documentation behavior rather than silently reconciling it. The actual UCI demonstration CSVs retain codes 1–4 and original absence counts; current analytics recognizes categorical study time using the source filename and valid observed codes. This is a recorded deviation from frozen Section 3.3, not an approved amendment. See Section 8.2.2 and O10-06. Use a separate dataset with measured-hour semantics to illustrate numerical study-hour charts. P3.07 introduced a five-record synthetic demonstration dataset with numeric study hours and optional blanks (Section 8.11.7); it is not institutional or independently measured research data. The original synthetic CSV was not present in the reviewed archive. Do not confuse absence counts with attendance percentages or infer causality from correlation.

Record each results claim with dataset identifier/source, conversion method, scale, row count, selected filters, calculation method, revision and evidence reference. Do not substitute generated mockups for actual application screenshots. No fresh test pass is claimed until a run has been performed and recorded.

## 7. Deliverable Register

| ID | Deliverable | Location / format | Status |
| --- | --- | --- | --- |
| D10-01 | Sprint 10 tracking document | Repository / Markdown | Phases 1–3 delivered; latest verified commit `73524fe` (E10-065). Phase 4 closure recorded in this revision; commit/push pending |
| D10-02 | Architecture diagram | Private / editable source + PNG | Team-selected Page 1; final PNG retrieved and embedded as Figure 4.1 (E10-070). Accepted representation limitations retained; physical print and final technical proof P6.01/P6.06–07 |
| D10-03 | Use-case diagram | Private / editable Canva Page 4 + PNG | Final PNG embedded as Figure 4.2 (E10-070); physical print and final technical review pending |
| D10-04 | Data-flow diagrams | Private / editable Canva Pages 5–7 + PNG | Three final PNGs embedded as Figures 4.3–4.5 (E10-070); known context simplification retained |
| D10-05 | ER diagram and database dictionary | Private / editable Canva Page 8 + PNG; Markdown dictionary | ER figure 4.6 and all 51 database field entries included in Chapter 4 (E10-070); final technical/print and local archive review pending |
| D10-06 | Application workflow diagrams | Private / editable Canva Pages 9–11 + PNG | Final PNGs embedded as Figures 4.9–4.11 (E10-070); final technical/print review pending |
| D10-07 | Application screenshots | Private / PNG | 46 screenshots inventoried in restricted Drive (E10-052–064); 14 selected authentic screenshots embedded as Figures 7.1–7.14; final captions and page references checked (E10-073, E10-076–079). Final privacy/print proof P6.06–07 |
| D10-08 | Dataset, results and testing evidence | Reviewed public UCI CSV/README in `data/`; private QA evidence and screenshots/CSV | Both UCI mappings, 1,044 records, zero blank fields, representative statistics, four filter scenarios and exact two-row CSV export verified; missing/empty-data evidence reviewed with accepted limitations (E10-049–061). Historical 181-test run retained; no new Phase 3 regression. Synthetic input CSV not independently archived |
| D10-09 | Mini-project report | Private / DOCX and PDF | Prepared and verified review candidate, 59 pages in each format; seven chapters, 25 figures, 21 numbered tables, 16 references and 32 abbreviations (E10-066–080). Formal academic review, signatures, local archive and physical print proof pending |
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
| E10-015 | P1.09 (Git delivery and dataset closure) | 2026-12-13 | Team-provided PowerShell shows clean `main`, matching local and remote HEAD `e352e8f3bdc958cdd71990ae96c00fe5ef7030a5`. Independent GitHub tree and commit inspection confirms ten added files, including six expected dataset files, tracker and three optional `data/template/` form-copy helper files. Read both committed raw and processed CSV pairs: 395 Mathematics and 649 Portuguese rows, exact six generated headers, correct pseudonymous labels and all 5,220 retained source values matching in source row order. Read committed README and helper files; no private academic material evident in those additions. Helper execution not tested. Source files compared as committed, not byte-for-byte against an independently downloaded UCI archive. P1.09 complete for dataset evidence; P1.10 semantic/acceptance reconciliation remains open. |

| E10-016 | P1.10 (acceptance reconciliation) | 2026-12-13 | Read-only review at `e352e8f3bdc958cdd71990ae96c00fe5ef7030a5`: frozen MVP Sections 3, 4 and 11; Sprint 9 QA record; README; upload validation and analytics/export implementation. Historical 171 passed in 31.50 seconds (8 November 2026), both historical High defects closed, stale Sprint 9 status fields superseded by completion narrative and verified Git delivery. New UCI dashboard evidence retained separately. Contract deviations and unverified acceptance items classified with required fixes/checks, targets and gates in Section 8.2.3. No fresh test run, code changes, frozen-scope amendment or acceptance waiver performed. |
| E10-017 | P1.11 (working plan closure) | 2026-12-13 | Team representative requested completion of P1.10, P1.11 and Phase 1. Treat this as authorization to proceed with the existing working documentation plan, in conjunction with earlier HOD-template, private workspace, shared team responsibility and file-format decisions (E10-006, E10-008). Working report outline, presentation sequence, deliverables, shared work packages and review gates recorded in Section 8.2.4. No separate all-member vote, individual assignment, guide approval or formal academic sign-off evidenced. Phase 1 closed for planning only; blockers explicitly carried forward. |

| E10-018 | P1.10/P1.11 (reopening) | 2026-12-13 | Team representative requested fresh regression and answers to R10-01–09 before Phase 1 completion. Earlier planning-only closure superseded; P1.10 and P1.11 reopened pending verification and final plan confirmation. No new test result or correction claimed at reopening. See Section 8.2.3. |
| E10-019 | P1.10 (fresh baseline regression) | 2026-12-13 | Team-provided local Windows PowerShell output from activated `.venv`: branch `main`, reported up to date with `origin/main`, only unstaged modification `docs/Sprint_10_VTU_Report_and_Presentation.md`; HEAD `e352e8f3bdc958cdd71990ae96c00fe5ef7030a5`; reported Python 3.15.0 and pytest 9.1.1. `python -m pytest -q` completed with **171 passed in 48.40s**, no failures reported. Baseline established before corrections; no independent rerun or new remote check performed. R10-01–09 and post-correction regression remain pending. |
| E10-020 | P1.10 (team dispositions) | 2026-12-13 | Team representative clarified R10-01–07; retain existing behavior, demonstration year and export; independent README installation team-confirmed; correct Sprint 9 status fields. See current disposition table. |
| E10-021 | P1.10 (security inspection) | 2026-12-13 | Team supplied actual Windows firewall, listener/start/stop, backup folder and ten file ACLs and sandbox group membership; accepted existing configuration with development-only limitations. No permissions or rules changed; effective access/public exposure not exhaustively tested. |
| E10-022 | P1.10 (post-correction regression) | 2026-12-13 | User supplied `python -m pytest tests/test_dataset_upload.py -q`: 24 passed in 20.67s; `python -m pytest -q`: 171 passed in 46.26s. Corrected uploaded routes contains finite guard. Historical baseline preserved; no current Git revision independently established for local change. |
| E10-023 | P1.10 (document and targeted validator) | 2026-12-13 | Corrected uploaded Sprint 9 document status; directly executed exact extracted validator from uploaded corrected routes, ten input cases passed. Prepared persistent parameterized test file for local project. Local expanded suite not yet executed; no remote writes. |
| E10-024 | P1.10 (final expanded local regression and working tree) | 2026-12-13 | Team supplied activated `.venv` PowerShell output: `python -m pytest -q` completed with **181 passed in 47.71s**, no failures reported. Ten new parameterized direct-validator cases added to prior 171 tests. `git status` reports `main` up to date with `origin/main`, three unstaged modified files (`app/datasets/routes.py`, `docs/Sprint_9_Testing_and_Quality_Assurance.md`, `docs/Sprint_10_VTU_Report_and_Presentation.md`) and untracked `tests/test_studytime_validation.py`. No new SHA or remote verification; exact local diff not independently reviewed. |
| E10-025 | P1.10/P1.11 (Phase 1 closure) | 2026-12-13 | Nine issue dispositions recorded and expanded regression passed. Prior representative request to complete Phase 1 after verification is the basis for closing P1.10/P1.11; existing working plan retained, accepted development limitations and later formal approvals preserved. Phase 1 11/11; overall 11/54; next P2.01 after local commit/push review and verification. No claim of formal academic approval or full MVP compliance. |

| E10-026 | Phase 1 Git delivery | 2026-12-13 | Team supplied clean `main` and matching local/remote HEAD `57fcd65c8c7b1996fdf4d13e616c10bb458b5a9e`. Independent GitHub commit and file inspection confirmed exactly four changed files: dataset routes finite guard, new ten-case validator tests, corrected Sprint 9 and Phase 1-complete Sprint 10 tracker. Commit message: Complete Sprint 10 Phase 1 and strengthen study-time validation. Local 181-test result retained; no independent fresh test execution. |
| E10-027 | P2.01 (architecture source inspection) | 2026-12-13 | Read-only inspection of complete non-truncated GitHub tree at `57fcd65c8c7b1996fdf4d13e616c10bb458b5a9e`, application factory/extensions/models, authentication/setup/admin/dataset/analytics/developer routes, processing services, representative base/upload/dashboard templates, analytics JS, dependency manifest, lifecycle and backup/restore source. Recorded actual component boundaries, data flow, access controls, six models and diagram cautions in Section 8.4. P2.01 complete for source inspection; no diagrams yet approved or exported; no code or remote writes. |

| E10-028 | P2.02 (architecture deliverable) | 2026-12-13 | Report-oriented system architecture diagram prepared against `57fcd65`, with editable Draw.io, SVG and 3600 × 3240 PNG. Files produced in prior session; this update independently parsed both XML files and verified PNG dimensions/integrity. P2.02 preparation complete; final collective review, chosen export and private archive confirmation remain P2.07. |
| E10-029 | P2.02 (Canva working diagrams) | 2026-12-13 | Read the team's original single-page Canva whiteboard; direct editing unavailable because the connected tool marks its whiteboard page non-editable. Created a separate three-page Canva presentation through import; content and 109 separate elements across three editable pages verified. Corrections include external Plotly CDN, transaction commit/rollback, and CSV export branching after filters. The team requested a more contemporary appearance. Original whiteboard and first editable presentation preserved; no final visual sign-off. |
| E10-030 | P2.02 (Canva redesign and export plan) | 2026-12-13 | Canva-native redesign generation completed; saved three-page 1920 × 1080 presentation confirmed through connector metadata/content read. Content includes architecture and both pipelines. Text extraction exposes potential label/typography defects (database filename capitalization and stray text in import flow); verify branch connectors and correct any errors at P2.07. Team expressed preference for a modern design; recommendation is private editable Canva master plus separate SVG/PNG exports, optional PPTX backup. New design's full rendered visual quality, individual-element editability and local export/storage not independently confirmed. No private design URLs published in tracker. |

| E10-031 | P2.03 (source and diagram preparation) | 2026-12-13 | Read-only inspection of authentication, role decorators, administrator, dataset and analytics routes and protected home at `57fcd65`. Verified both core actors share authentication, home, dataset browsing/selection/import, analytics, filtering and CSV export; only Administrator lists, creates and activates/deactivates educator accounts. Initial diagram drafts and Canva alternatives prepared; team clarified that P2.03 must contain Administrator and Educator only, excluding the Developer role and abstract Academic user. No application changes or new tests. |
| E10-032 | P2.03 (final Canva verification) | 2026-12-13 | Team revised Page 4 of the private editable Canva diagrams presentation and corrected subtitle, system name, actor placement, connector destinations, all arrowheads and singular active-dataset label. Latest read-only structured-element review verified two actors, one administrator-only and eight shared use-case shapes, 17 associations (Administrator nine, Educator eight), both endpoint markers NONE on every line, and editable page at 1920 × 1080. Three administrator-side endpoints are positioned on the intended use cases but not snapped to shapes; this does not change the represented permissions. Team requested export naming: `04_Use_Case_Diagram.png`. Final rendered appearance, local export file and archival not independently verified; retain under P2.07. No private Canva link included. |

| E10-033 | P2.01–P2.03 (Git delivery and synchronization) | 2026-12-13 | Independently verified GitHub `main` at `a480c2a4be2e867fe97bbe657dc1d68a631f32dc` and commit changed-file list containing only `docs/Sprint_10_VTU_Report_and_Presentation.md`. Team-provided terminal output confirmed commit message Complete Sprint 10 system architecture and use-case diagrams, local fast-forward from `57fcd65`, matching HEAD/origin/main, empty tracker diff against the temporary stash, stash removal and clean working tree. The current uploaded tracker, normalized to LF, hashes to the verified remote blob `6db22161a22411a6221319d7c98a4a9d0a267a9f`. Private academic assets not included in that commit. |
| E10-034 | P2.04 (source verification and DFD plan) | 2026-12-13 | Reopened committed tracker, dataset, analytics, authentication and administrator routes, models and analytics services at `a480c2a`; confirmed role permissions, institution scope, metadata/template, transient session and preview state, transaction commit/rollback, preparation/filtering and independent dashboard/export branches. Prepared context plus two focused detailed DFDs; team chose to create its own editable Canva figures using supplied prompts rather than the uncommitted assistant drafts. Authentication/account management appear at context level; detailed figures intentionally cover the requested academic data paths rather than a complete balanced Level 1 decomposition. |
| E10-035 | P2.04 (team figures and initial export review) | 2026-12-13 | Team supplied seven PNG figures, numbered 01–07, and saved Canva design. Initial images reviewed and all seven PNGs independently opened/verified for format and 1920 × 1080 dimensions in this tracker update. Saved Canva Pages 5–7 contained context, dataset import and analytics/export DFDs; eight total design pages were reported, seven figures supplied. Source-based review identified context and import flow direction/label issues, architecture CDN/ORM/path issues and analytics rendering/wording issues. These exports predate later revisions; latest edited PNGs have not been supplied. |
| E10-036 | P2.04 (correction verification and representative acceptance) | 2026-12-13 | Read-only Canva review verified context arrows in both directions, I1/I2/I3 process identifiers, I2/D1 configured-metadata read and preview-token write, new D1-to-I1 Saved Configuration read, I3 reads of metadata/preview and write of accepted records, and corrected A1 institution-scope wording. Page 7 arrow geometry is based on supplied image review, not native line objects. Page 2 typos, recheck arrow and commit decision fixed; Page 3 server Jinja2 and browser Plotly rendering separated, remaining `Ploty.js` typo noted. Representative explicitly accepted Pages 1 and 5 without requiring all remaining proposed corrections. Record those as accepted working figures, not as fully corrected technical proof. P2.04 complete for preparation; final collective accuracy, updated export and archive review P2.07. No new application/test changes or Git writes. |

| E10-037 | P2.04 (Git delivery) | 2026-12-13 | Independently verified GitHub `main` at `14de9618eaf9f9c93085cdb3743232b63767ad42`, parent `a480c2a4be2e867fe97bbe657dc1d68a631f32dc`, commit message Complete Sprint 10 context and detailed data-flow diagrams, changed-file list containing only `docs/Sprint_10_VTU_Report_and_Presentation.md`. Committed tracker had 15/54 checked actions; uploaded tracker for this update hashes to the same Git blob `fadca760b200f335e1266192556dd257d21d976d`. No new local PowerShell verification was supplied for this commit; local HEAD and working-tree status not inferred. |
| E10-038 | P2.05 (schema source inspection) | 2026-12-13 | Reopened `app/models.py` at `14de961` (blob `26275e77f2b839ea11a0125795c632fd196cd833`, unchanged from implementation baseline), `app/extensions.py`, `app/datasets/routes.py` and `app/developer/audit.py`. Verified six models, 51 column declarations, six single-column primary keys, four declared foreign keys, nullable upload-error association, unique email, ORM-side defaults and standalone audit table. SQLite FK enforcement configured on connection; no explicit CHECK constraints or FK cascade-delete rules declared. Source/model verification only; live SQLite not queried. |
| E10-039 | P2.05 (database dictionary and ER preparation) | 2026-12-13 | Prepared `09_Database_Dictionary.md` with declared types, nullability, key/constraint, ORM default/update and purpose for every column, relationships and implementation notes. Reopened actual Markdown artifact and counted 51 column entries across all six tables; six PK entries confirmed. Supplied a single Canva ER prompt matching team design style. Dictionary distinguishes model declarations from SQLite enforcement and application validation, preserves accepted R10 limitations and excludes transient preview/session/analytics state and backup-only metadata from the live application schema. Recommended private storage with ER figure; actual team-local copy not independently confirmed. |
| E10-040 | P2.05 (team-created ER diagram verification) | 2026-12-13 | Read-only inspection of saved editable Canva Page 8 at 1920 × 1080: 155 elements (132 text, 23 shapes). Verified all six table cards, 51 field names and declared type labels, six PK markers, four FK markers, unique email and nullable upload_errors.dataset_id. Four relationship shape paths and cardinality labels checked against schema; audit_events unconnected, actor_userid not marked FK. No native line objects; relationship paths are shape geometry. Approved for preparation; latest rendered image, exported PNG bytes and local archive remain unverified. No Canva edits, code/migration changes, new tests or formal academic sign-off. |

| E10-041 | P2.05 Git delivery | 2026-12-13 | GitHub main independently verified at `89bb7bc71c63019076060805f1ea1da43105386f`, commit Complete Sprint 10 ER diagram and database dictionary; only tracker changed. The working tracker used for this update matches the committed blob `9bd2355df32d663fd62be2df6bc069218820d3ca`. Latest local HEAD and clean-tree state not supplied. |
| E10-042 | P2.06 (source and workflow scope) | 2026-12-13 | Read-only inspection of authentication, role decorators, admin, dataset, analytics, factory and setup routes at `89bb7bc`. Confirmed active-account login, role checks, administrator-only educator creation/status, validation and commit/rollback, manual active-dataset selection, authorized analytics and independent filtered export, invalid filter 400 and dataset 404, logout session cleanup. Team requested avoiding repeated import pipeline detail and splitting the application workflow into multiple figures; three focused workflow prompts provided. First-run setup and optional Developer Administration excluded from core user workflows. |
| E10-043 | P2.06 (workflow verification) | 2026-12-13 | Read-only saved Canva inspection: Page 9 Authentication and Navigation (60 elements), Page 10 Educator Account Management (78 elements), Page 11 Academic User Workflow (69 elements), each editable at 1920 × 1080. Checked labels, shape paths and available line endpoints. Core role, login, account validation, commit/rollback, import retry, manual dataset selection, access denial, filtering and export represented; retry/home outcomes sometimes conveyed by text rather than complete return connectors. Academic module navigation is an available-choice summary, not a compulsory sequential chain of dashboard/export actions. Reviewed and accepted for P2.06 preparation. No new application or Canva edits; final exported figures not inspected. |
| E10-044 | P2.07 (collection review and export gate) | 2026-12-13 | Saved Canva design has 12 pages: 11 intended editable diagrams (Pages 1–11, 1920 × 1080), extra Page 12 has one element and no text; exclude it. Reopened seven earlier supplied PNG files, all valid 1920 × 1080, and database dictionary. These are not proof of the latest revised exports. Page 3 still displays `Ploty.js`; Pages 1 and 5 retain representative-accepted limitations from E10-036. Review of saved element structure is not final rendered print proof. Connected Canva tools lack a full-resolution export action; team must export Pages 1–11 and confirm archive. No new export, publication, local archive confirmation or final academic approval claimed. P2.07 remains unchecked. |

| E10-045 | P2.07 (team export confirmation and Phase 2 closure) | 2026-12-13 | Following the representative's request to complete P2.07 and Phase 2, the representative explicitly confirmed that PNGs are already exported. Accepted this confirmation for export closure alongside the saved 11-diagram Canva review (E10-044) and dictionary evidence (E10-039). Clarified the remaining Page 3 typo: `Ploty.js Chart Rendering` should read `Plotly.js Chart Rendering`; no correction or re-export is independently established. Exact final PNG bytes, dimensions, filenames, print legibility and local archive placement were not independently inspected. Carry retained Pages 1/5 limitations, workflow simplifications, spelling and final file checks into P6.01/P6.06–07/P7.02; no redesign required for current closure. P2.07 and Phase 2 complete (7/7); overall 18/54. No Canva edit, new regression, repository publication, remote write or formal academic sign-off. |

| E10-046 | Phase 2 Git delivery | 2026-12-14 | Independently verified GitHub `main` at `6d7d80a6305e2d6226af03fa29e1c71ce3b1916f`, commit Complete Sprint 10 Phase 2 technical diagrams, only tracker changed. Uploaded base of this revision normalized to LF hashes to committed blob `77dc83d398cc8aaec42dd5ffec4ecf95682114c1`. Team terminal subsequently confirmed clean `main`, matching HEAD/origin/main at `6d7d80a`. Supersedes pending-delivery wording in E10-045. |
| E10-047 | P3.01 (environment) | 2026-12-14 | Team-provided activated Windows PowerShell `.venv`: clean `main` at `6d7d80a`, Python 3.15.0; `instance/eduanalytics.db` 53,248 bytes; processed Mathematics CSV 11,606 bytes and Portuguese CSV 19,229 bytes. File presence/size is not database-content or runtime process inspection. |
| E10-048 | P3.01 (readiness and closure) | 2026-12-14 | Representative explicitly confirmed demo-only database, available Administrator and active Educator, both imported UCI datasets (395/649 records) and no real institutional student records. Existing installation reused without reset. No independently queried database, new firewall/ACL proof, or secret material. P3.01 complete, overall 19/54. |
| E10-049 | P3.02 (provenance reconciliation) | 2026-12-14 | Reused E10-011–015 and `data/README.md`: UCI attribution/license, manual Google Sheets conversion, exact generated upload headers, pseudonyms, row order and all 5,220 retained values verified previously. Retained R10-01/02/03/04/05 limitations; no reimport or conversion script required. |
| E10-050 | P3.02 (metadata) | 2026-12-14 | Reviewed both dataset details screenshots: complete imports, Mathematics 395 and Portuguese Language 649, scale 20, first/second period and final-grade labels, demo year 2026–27, department not recorded and class section not displayed. Later evidence shows year not recorded in Home/newer imports; distinguish snapshots and do not claim source year. Uploader details private. |
| E10-051 | P3.02 (missing-value check and closure) | 2026-12-14 | Team supplied PowerShell Import-Csv counts for both local processed files. All six columns (Student Name *, First Period Grade *, Second Period Grade *, Final Grade *, Study Time, Absences) have zero blank/whitespace cells; 395 + 649 = 1,044 subject records, 6,264 populated cells. Does not independently prove database contents or optional missing-data runtime handling. P3.02 complete, overall 20/54. |
| E10-052 | P3.03 (authentication screenshots) | 2026-12-14 | Seven supplied PNGs reviewed: first-run setup, login, invalid login, Administrator and Educator Home, 403 restricted-access feedback and logout. Home shows 2 datasets, 1,044 subject records and 1 active educator; Manage Faculty visible only to Administrator. First-run screenshot does not independently prove fresh-instance isolation; no reset requested. Personal details remain private. |
| E10-053 | P3.03 (account management and closure) | 2026-12-14 | Four supplied PNGs reviewed: educator list, create form, inactive status and rejected login. Representative omitted separate success/error alerts and could not capture reactivation; accepted reduced collection with those scenarios explicitly not independently evidenced. Generic error does not establish which account attempted login. Existing QA/source evidence separate. P3.03 complete, 11 PNGs; overall 21/54. |
| E10-054 | P3.04 (dataset workflow) | 2026-12-14 | Reviewed eight private Drive PNGs: two dataset details, listing, configuration/template/upload, valid preview, header mismatch, grade-range error/exclusion selection and later import details. Screenshot 07 shows selection, not proof of successful exclusion transaction; preserve historical QA-001 evidence separately. Screenshot 08 shows newer import metadata and stops above values table. |
| E10-055 | P3.04 (imported values and closure) | 2026-12-14 | Reviewed `09_Imported_Student_Records.png`, Portuguese complete import, 649 records; pseudonymous names and assessment/study-time/absence columns visible. Nine PNGs accepted; separate active selection and transient success alert not required. P3.04 complete, overall 22/54. |
| E10-056 | P3.05 (unfiltered analytics) | 2026-12-14 | Read eight private Drive PNGs (four per subject), retained existing names and checked displayed representative statistics against Section 8.2.2. Mathematics 395, G3 average 10.42, median 11, SD 4.58; Portuguese 649, G3 average 11.91, median 12, SD 3.23. Distribution and assessment/study/absence/relationship views reviewed; no claim of every plotted point or causality. |
| E10-057 | P3.05 (filters and closure) | 2026-12-14 | Nine filter/configuration/result PNGs reviewed, actual dataset Portuguese. Independently retrieved committed `data/processed/uci_portuguese.csv` at `6d7d80a` (blob `176fdd975048249082555b668e22f31cb78fac8a`) and recomputed four selected subsets: G3 10–20: 549, avg 12.82; study code 2: 305, avg 12.09; absences >10: 49, avg 10.65; G3 9–20 AND study code 3 AND absences >10: 2, avg 11.50. Grade-group counts reconciled; total imported card distinct from filtered count. P3.05 complete, 17 analytics PNGs; overall 23/54. |
| E10-058 | P3.06 (CSV export and closure) | 2026-12-14 | Reviewed three export PNGs and directly read actual `04_Filtered_Export.csv` from Drive (listed 117 bytes). Six canonical headers, exactly two expected Portuguese records and all 12 field values match E10-057, no extra/missing rows. Decimal numeric formatting equivalent. Screenshot truncates name column visually; actual names intact. Filter metadata not in CSV, context from screenshots; R10-05 retained. P3.06 complete, overall 24/54. |
| E10-059 | P3.07 (empty filtered result) | 2026-12-14 | Reviewed configuration and result screenshots: Portuguese G3 20–20, zero matches, warning, unavailable average, zero counts and no observed crash. Existing Very low performance and Most students are in the Very low category messages remain with no matches; full-dataset grade count text also remains visible. These are display/interpretation limitations; no false numeric zero average inferred. |
| E10-060 | P3.07 (optional missing data) | 2026-12-14 | Reviewed four synthetic-data PNGs: preview, import details, analytics and quality. Five valid/imported records, G3 average 14.80, four good/high, zero lower group, zero missing G1/G2/G3, two missing study-time and two missing absence values. Blank optional values preserved. Expected study/absence averages computed from proposed input but not visible in evidence; original `missing_data_validation.csv` not in reviewed Drive archive. No per-row missing configured grades tested. |
| E10-061 | P3.07 (team disposition and closure) | 2026-12-14 | Assistant proposed QA-003 for empty-result labels; representative clarified that this is how the system works and elected to retain existing behaviour. Record accepted display limitation, not fixed or mandatory Phase 6 code change. Keep six existing validation PNGs; extra uploaded illustration not required as a seventh archive image. P3.07 complete for review, overall 25/54; no fresh regression or retest. |
| E10-062 | P3.08 (private archive inventory) | 2026-12-14 | Read entire restricted Drive screenshots hierarchy and all eight leaf folders. Exact expected 46 PNGs and one export CSV present: authentication 7, account_management 4, datasets 9, analytics/mathematics 4, analytics/portuguese 4, analytics/filters 9, exports 3 PNGs + 1 CSV, validation 6. All files reported not shared; root owner-only permission metadata, all subfolders not shared. Original synthetic CSV absent. No private links in public tracker; no local filesystem or fresh all-image byte-level check claimed. |
| E10-063 | P3.08 (repository separation) | 2026-12-14 | Independently read GitHub main recursive tree at `6d7d80a6305e2d6226af03fa29e1c71ce3b1916f`, non-truncated; no paths matching screenshots, EduAnalytics_Academic or selected export/validation filenames. This is a scoped path check of current committed tree, not a comprehensive content or Git-history privacy audit. |
| E10-064 | P3.08 (Phase 3 closure) | 2026-12-14 | Combined previous individual screenshot reviews, independently reconciled results/export and current Drive inventory/privacy checks. Phase 3 complete for evidence and archival, 8/8; overall 26/54, 48.1%; 3/7 phases complete. Original synthetic CSV, omitted screenshots, final captions/print proof and accepted limitations retained as explicit boundaries. Next P4.01; this tracker revision awaits review/commit/push. No code, Drive or remote changes; no new regression or formal academic approval. |

| E10-065 | Phase 3 Git delivery | 2026-12-15 | Verified GitHub main at `73524fe5a2215408db1b3e14c7611edd063380ac`, parent `6d7d80a`; commit Complete Sprint 10 Phase 3 application screenshots and dataset evidence, 14 December 2026 22:36 IST. Only tracker changed. Local Phase 3-complete file normalized to LF matches committed blob `e78cfcefa17cdb238c621fb88904c68a39760738`. Remote head rechecked during this update; current team local working tree not independently inspected. |
| E10-066 | P4.01 (front matter) | 2026-12-15 | Prepared private `EduAnalytics_Mini_Project_Report_Draft.docx` from HOD template and submitted synopsis. Nine pages; title page, unsigned certificate/declaration, three-member layout, fifth semester and 2026–27 academic year. Preliminary placeholders and working outline retained. Prior render reviewed; representative explicitly accepted P4.01 and P4.02 before P4.03. Official designations, guide qualifications and signatures await confirmation. |
| E10-067 | P4.02 (Introduction) | 2026-12-15 | Prepared Chapter 1 in `EduAnalytics_Mini_Project_Report_Chapter_1.docx`, 12 pages total, seven sections and approximately 877 words. Problem, objectives, users and frozen scope, with no predictive or educational-outcome claim. Original nine preliminary pages preserved in recorded render comparison. Representative accepted. |
| E10-068 | P4.03 (literature) | 2026-12-15 | Prepared Chapter 2 with seven sections, approximately 950 words, three synopsis literature sources and three added dashboard research papers plus UCI dataset citation. Seven references in the 16-page draft. Bibliographic/source links checked during drafting; some publications reviewed through abstracts or records, not full texts. Author–year style provisional; full citation/academic-integrity review P6.05. Representative accepted. |
| E10-069 | P4.04 (requirements and design) | 2026-12-15 | Chapters 3–4 prepared: 15 Must requirements, five non-functional categories, environment and feasibility, architecture, use case, DFD, schema, processing and user workflows. 35-page editable draft with nine new numbered tables; complete six-table/51-field dictionary documented. Existing 15 preceding pages preserved in recorded comparison. Representative accepted. |
| E10-070 | P4.04 (diagram exports) | 2026-12-15 | Retrieved all 11 private PNG exports, reported valid 1920 × 1080 each, embedded as Figures 4.1–4.11. Latest analytics pipeline export displays `Plotly.js` correctly, superseding the earlier Page 3 spelling observation for the embedded figure. Existing architecture/context simplifications retained and explained; no Canva edits. Independent final print and technical review still required. |
| E10-071 | P4.05 (methodology) | 2026-12-15 | Chapter 5 prepared at source revision `73524fe` (documentation-only over implementation baseline `57fcd65`): CSV preparation/mapping, authentication, validation, transactional import, pandas preparation, population standard deviation (`ddof=0`), linear quartiles, performance bands, assessment/group comparisons, correlation safeguards, filters, independent export and LAN/backup workflow. 42-page draft, two new tables; recorded comparison preserved 34 preceding pages. Representative accepted. |
| E10-072 | P4.06 (testing and validation) | 2026-12-15 | Chapter 6 prepared from Sprint 9 QA and Phase 3 evidence, eight sections and five tables; 47-page draft. Historical two High defects QA-001/002 closed; R10-09 finite guard fixed and tested. Recorded 181 passed in 47.71s on 13 December 2026, not a new run. Empty-filter display limitation retained; security boundaries, absent synthetic CSV and acceptance gaps documented. Representative accepted. |
| E10-073 | P4.07 (results) | 2026-12-15 | Chapter 7 prepared with 14 selected authentic screenshots from 46-image archive and five new tables; 57-page draft. Verified Mathematics 395, Portuguese 649 records; means 10.42 and 11.91 out of 20; grade distributions, grouped counts, filter/export reconciliation and missing/empty-data observations. No causal claim or claim of 1,044 unique students. Representative accepted. |
| E10-074 | P4.08 (remaining content) | 2026-12-15 | Prepared abstract/keywords, acknowledgement, conclusion/future enhancement, 32-entry abbreviation list and consolidated references. `EduAnalytics_Mini_Project_Report_Complete_Content.docx`, 59 pages. Retained 12 prior references and added official Flask, pandas, Plotly.js and SQLite documentation, cited in Chapter 5. Future work distinct from implemented MVP; acknowledgement wording subject to review. Representative accepted. |
| E10-075 | P4.08 (reference inventory) | 2026-12-15 | Consolidated 16 entries: five research papers, UCI dataset and MoodleDocs, five project records and four technical documentation sources. Official technical links checked during prior drafting. Final 16 entries directly counted in formatted DOCX at closure; final academic integrity, applicable AI-use disclosure, author details, attribution and citation style remain P6.05. |
| E10-076 | P4.09 (formatting) | 2026-12-15 | Prepared `EduAnalytics_Mini_Project_Report_Formatted.docx`: 59 pages, 15 contents entries, 25 figure entries, 21 table entries, 16 linked in-text references. Roman I–VI and Arabic 1–50; first three pages unnumbered. Editable linked lists, main PAGEREF fields and fixed Roman references. Template styling preserved, A4/TNR; user accepted P4.09. Full list reconciliation recorded in prior review, physical print proof pending. |
| E10-077 | P4.10 (PDF export) | 2026-12-15 | Exported formatted DOCX using LibreOffice to `EduAnalytics_Mini_Project_Report_Review.pdf`. Prior review recorded 59/59 pages identical to formatting render, 61 list entries verified, 193 valid internal links and 83 bookmarks. No blank pages reported. PDF is a review candidate, not signed or formally approved. |
| E10-078 | P4.10 (closure file verification) | 2026-12-15 | Reopened exact final DOCX and PDF for tracker update. Counted 25 figure captions, 21 numbered table captions, 15/25/21 list rows excluding headers, 32 abbreviation rows and 16 references directly in DOCX. PDF: 59 A4 pages (595.3 × 841.9 pt), 193 internal links targeting valid pages, 83 bookmarks. All 59 page texts and 72-dpi pixel samples equal the saved P4.09 PDF render. Comparison is against saved render, not new MS Word or physical-print proof. |
| E10-079 | P4.10 (private deliverable versions) | 2026-12-15 | Exact final DOCX size 3,708,185 bytes and PDF size 3,643,964 bytes; SHA-256 fingerprints recorded in Section 8.12. Recommended private report folder remains outside repository. Local team archive placement, current permissions on final report files and official signatures not independently confirmed. No private report contents, identifiers or Drive URLs included in tracker. |
| E10-080 | Phase 4 closure | 2026-12-15 | Representative accepted prior drafts and formatting, requested PDF export then tracker update/closure. Phase 4 complete for review candidate preparation, 10/10; 36/54 (66.7%) actions and 4/7 phases complete. Next P5.01 (presentation duration, slide requirements and team speaking allocation). No new regression, source change, formal sign-off, Drive mutation or remote write; this tracker revision awaits commit/push. |

For subsequent entries record action ID, actual date, evidence location or non-sensitive reference, outcome, reviewer and any follow-up. Keep confidential evidence in the private workspace.

### 8.2 Phase 1 evidence-collection packet (prepared 9 December 2026)

The team has adopted the HOD-provided report template, the submitted synopsis establishes the academic drafting baseline, and the frozen MVP specification and supplied README provide a source-based feature inventory. **The initial planning inputs have since been supplemented by source review, verified sheet values and actual application screenshot evidence (E10-010–014).** This packet makes the remaining actions reproducible without inventing completion evidence.

| Action | What is available now | Evidence still required for closure |
| --- | --- | --- |
| P1.06 | Team confirms private academic workspace created/verified outside Git, shared team collaboration, DOCX/PDF/PPTX working formats; submission deadline not announced (E10-008) | Completed for planning; confirm official submission/binding requirements when announced (P5.01/P7.02) |
| P1.07 | Verified 9 December 2026: `main`, commit `b932da7122416bb62a8d4ef0094ef34874ac4f12`, matching local `HEAD`, `origin/main`, and remote `HEAD`; untracked Sprint 10 tracker only | Git delivery/revision verified; inspect contents of Sprint 9 closure under P1.08/P1.10 |
| P1.08 | Repository source and historical records inspected (E10-010; Section 8.2.1) | Completed for evidence collection; dispositions recorded under P1.10 |
| P1.09 | Both source/processed sheets verified, actual imports and unfiltered dashboard metrics checked, README and committed files verified; optional script skipped (E10-011–015; Section 8.2.2) | Complete; accepted limitations recorded in P1.10; full Phase 3 checks remain pending |
| P1.10 | Historical QA and current source/contract reviewed; baseline 171 passed; nine dispositions; corrected validator and final expanded regression 181 passed (E10-016, E10-018–024) | Complete for planning; delivery verified (E10-026); preserve accepted discrepancies for final acceptance |
| P1.11 | Working report/presentation plan, deliverables, privacy policy and shared responsibility adopted (E10-017, E10-025; Section 8.2.4) | Complete for planning; formal academic approval remains a later gate |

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

Both files represent subject-specific records, not necessarily 1,044 unique individuals or a verified single class. The five retained source values match row by row in the Google Sheets and independently in the committed raw/processed CSV pairs at `e352e8f` (E10-015). The application accepts both files, with source-filename recognition and original study-time categories 1–4 (under 2, 2–5, 5–10, over 10 hours/week). These codes are not exact hours. Absences preserve original counts, not verified days. No conversion script is required; the team chose documented manual preprocessing. The source sheets were not edited.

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
| Dataset README prepared | Complete; committed copy reviewed |
| Conversion script | Not required; skipped by team decision (not counted) |
| Local file review and Git delivery verification | Complete; clean local tree reported, remote commit and committed file contents independently verified |

**P1.09 subtask progress: 8/8 (100%)**, excluding optional script. Closed for dataset evidence on 13 December 2026 (E10-015). The Phase 3 workflow, privacy and filter/export checks and P1.10 contract reconciliation are not closed by this evidence.

### 8.2.3 Acceptance reconciliation and follow-up gates (P1.10)

**Review date:** 13 December 2026. **Source revision:** [`e352e8f3bdc958cdd71990ae96c00fe5ef7030a5`](https://github.com/Sadeeya-Fathima/EduAnalytics/tree/e352e8f3bdc958cdd71990ae96c00fe5ef7030a5). The dataset/documentation commit adds ten files without changing existing application files. Historical Sprint 9 evidence refers to the earlier application baseline. A fresh team-executed Sprint 10 baseline at the recorded revision is now available (E10-019). Source inspection is not runtime execution. The current screenshot runtime revision was not independently captured. The frozen MVP remains Version 1.0; no code or requirements changes are authorized or implemented by this tracker update.

| Acceptance area (MVP Section 11) | Evidence and reconciliation | Status for final acceptance |
| --- | --- | --- |
| A — Authentication | Historical Sprint 9 login/logout, protected routes, role restrictions and authorization checks; QA-002 closed after protected-route browser retest | Historical pass; retain and recheck if baseline changes |
| B — Foundation | Source and model inspection (E10-010); historical tests and running application evidence | Historical/source-supported; Phase 2 diagram verification pending |
| C — Upload/validation | Both UCI imports and 1,044 committed row mappings verified (E10-011–015); QA-001 invalid-row exclusion fixed, 24 focused tests and browser retest reported. Configured G1/G2 blanks rejected despite frozen nullable contract | Partial; contract gap R10-04 remains |
| D — Dataset management | Both imports and unfiltered selected-dataset dashboards supplied; historical institution-scoped management and access checks | Historical and representative current evidence; full role/workflow capture P3.03–04 |
| E — Analytics | Independently checked unfiltered metrics for 395 Mathematics and 649 Portuguese records; categorical rendering observed; charts visually consistent; historical filters and empty-result tests | Partial; R10-01/R10-02, filtered/empty-data verification P3.05/P3.07 |
| F — Export | Sprint 9 reports matching filtered CSV; source reuses server-side filter logic and writes six canonical headers. Filename identifies dataset but active filters not recorded in the file or accompanying metadata in the reviewed route | Partial; R10-05 and live export reconciliation P3.06 |
| G — LAN/multi-user | Historical same-LAN Windows/Android sessions, role enforcement and host shutdown verified; Sprint 9 checks firewall/private scope, but no new independent rule/profile evidence in Sprint 10 | Historical pass with boundary verification outstanding (R10-08); no cross-network/public deployment claim |
| H — Quality/delivery | Historical full regression 171 passed in 31.50 s on 8 November 2026; QA-001/002 closed with retest evidence. Section 11.H independent README setup and final report remain unchecked. Fresh baseline: 171 passed in 48.40 s on 13 December 2026 (E10-019) | Open R10-07 and report delivery phases; final regression required after fixes |

**Historical QA reconciliation:** Sprint 9 Phase 7 completion evidence and final document status state complete/release-ready on 8 November 2026, with explicit commit approval; the header, Phase 7 boxes, Sections 9–10 summary/progress retain obsolete pending wording. Use the dated closure narrative plus actual delivered `b932da7` baseline and team confirmation, not the stale header. Preserve historical run count and limitations. Correct stale summary fields in a reviewed documentation-only change; do not overwrite history or invent a fresh test pass.

#### Disposition register

| ID | Finding and evidence | Required disposition / verification gate | Status |
| --- | --- | --- | --- |
| R10-01 | Frozen MVP §§3.2–3.4 and submitted synopsis require blank UCI `studytime`; committed UCI CSVs retain codes 1–4. `app/analytics/routes.py` lines 81–94 infers categorical mode from filename and filtered values; `services.py` lines 371–388 maps the ranges and suppresses hour average. Both dashboards display categories. The import validator still describes hours. | Retain verified demonstration data and report the deviation. Propose controlled contract alignment allowing documented categorical values distinct from actual hours, with source/type validation and stable classification independent of active filters; alternatively use strict blank-field conversion if change not approved. Team review of any contract amendment, update affected docs/synopsis wording with guide as appropriate, targeted categorical/invalid-code/filtered/empty-data tests. P3.02/P3.05/P6.02–04. | Open — contract/acceptance blocker; no amendment approved by this update |
| R10-02 | Frozen §§3.2–3.4 require verified absence units; `services.py` lines 391–404 labels groups as days even for UCI counts. Both screenshots confirm label issue. | Preserve original counts; use neutral count-based labels for unknown units, only use days when verified. Review chart labels, filters, findings, import instructions and exports; test group boundaries and refresh report screenshots. P3.05/P6.02–04. | Open — accuracy/acceptance blocker |
| R10-03 | Demonstration imports display academic year 2026–27; this is not established as UCI collection year. Source spans two schools; a single class is not established. `data/README.md` documents demo context. | Keep historical screenshots as evidence; do not claim historical year or one class. Use blank/unknown metadata in final demo where supported, or clearly identify demo context. Confirm before P3.02/P3.08/P6.02. | Documented; final metadata/screenshot check pending |
| R10-04 | Frozen §3.2 permits blank G1/G2; `app/datasets/routes.py` lines 177–188 attempts `float(value)` for configured G1/G2, rejecting blanks. Omitting a whole assessment column is supported when its label is blank, not equivalent to per-record missing grades. | Correct optional configured grade validation/storage or seek explicit controlled requirements disposition; regression cases for blank G1/G2 with valid G3, blank G3 rejection, out-of-range and omitted labels; check downstream missing-data handling and export. P3.02/P3.07/P6.03–04. | Open — contract/acceptance blocker |
| R10-05 | Frozen Module 6 item 4 requires dataset/filter context. `app/analytics/routes.py` lines 44–65 uses dataset name/id/timestamp filename; `services.py` lines 24–54 writes only canonical fields, no filter-context metadata. Historical matching-row tests do not prove context delivery. | Provide explicit filter context in a CSV-compatible filename or accompanying metadata without changing core record schema unnecessarily; verify authorized scoped export, exact filtered rows, context, empty results and formula-injection safeguards. P3.06/P6.03–04. | Open — contract/acceptance blocker |
| R10-06 | Sprint 9 header/checklists/summary stale; Phase 7 narrative and final document status state complete and release-ready. | Use reconciled history above. Update stale fields in a reviewed documentation-only revision; retain historical evidence. P6.03/P7.03. | Reconciled for planning; document cleanup pending |
| R10-07 | Frozen §11.H independent new-member README setup unchecked; separate Windows-user/machine setup explicitly unverified in README and Sprint 9. | Have another team member follow README on a separate Windows account/machine without undocumented assistance; record prerequisites, commands, issues and successful login/import/export or failure. P6.04; use demo data only. | Open — required acceptance evidence |
| R10-08 | Sprint 9 records trusted LAN/firewall checks; detailed effective host firewall scope and backup-folder ACLs not independently verified here; README explicitly notes backup permission limitation. | Inspect actual Windows firewall profile/rules and intended scope, backup directory effective ACLs and authorized access; preserve private evidence; keep firewall enabled and do not use real institutional records until controls reviewed. P6.04. | Open — security evidence / real-data restriction |
| R10-09 | Upload `studytime` validation checks `float(value) < 0` rather than finiteness (`routes.py` lines 189–200); potential non-finite values deserve a targeted negative test. No runtime exploit or failed test established by inspection. | Test NaN/infinity and malformed study-time values; reject non-finite input if accepted; record results and regression under P6.03. | Open — test candidate, not confirmed runtime failure |

**Planning disposition (superseded by E10-018):** Source review and initial reconciliation are complete, but P1.10 is reopened for fresh regression and issue resolution before Phase 1 closure. This does not close R10-01/02/04/05/07 or any outstanding security checks. Correctness/acceptance blockers must be resolved and retested or formally dispositioned by authorized team/guide before final acceptance. Do not change frozen scope silently. Keep major features excluded; prefer narrow corrections. Run focused tests for each approved change and then the full regression suite; record the actual command, environment, revision, date and output. Keep Phase 3 evidence checks distinct from prior unfiltered screenshot checks.

#### Phase 1 reopening and regression gate (E10-018)

Team representative requested a fresh regression run and answers to all R10-01–09 before marking Phase 1 complete. The earlier planning-only closure is superseded; retain its historical evidence and working plan. No code, requirements amendment, issue fix or test outcome is claimed by this update.

**Baseline run (local Windows project, activated virtual environment):**

```powershell
git status
git rev-parse HEAD
python --version
python -m pytest --version
python -m pytest -q
```

**Baseline result — PASS (E10-019, 13 December 2026 IST):**

| Parameter | Recorded evidence |
| --- | --- |
| Environment | Local Windows PowerShell, activated `.venv` |
| Branch / revision | `main` / `e352e8f3bdc958cdd71990ae96c00fe5ef7030a5` |
| Working tree | Only Sprint 10 tracker modified (unstaged); no application changes reported |
| Python / pytest | `3.15.0` / `9.1.1` (as reported by terminal) |
| Command | `python -m pytest -q` |
| Result | 171 passed in 48.40s |
| Evidence type | Team-provided terminal output, not an assistant-executed run |

The baseline matches the historical Sprint 9 test count of 171; elapsed time is not a controlled performance comparison. A passing baseline does not prove the nine issues are resolved. After each approved correction, run focused tests, then one final full regression. Keep evidence privately and avoid committing local databases, secrets or identifying screenshots.

**Next issue:** R10-01 — controlled study-time contract decision. Proposed, not yet approved: retain UCI codes 1–4 and distinguish categorical ranges from finite non-negative measured hours; retain six CSV fields, require unambiguous dataset-level interpretation, reject invalid codes, preserve optional blanks and keep classification stable across filters. Update frozen requirements through a recorded amendment only after explicit approval. No code or contract edited in E10-019.

| Issue | Proposed decision/check before closure | Evidence needed |
| --- | --- | --- |
| R10-01 | Seek explicit controlled approval to retain UCI category codes 1–4 and distinguish them from measured hours; otherwise use blank UCI study time per frozen contract. | Approved contract wording, stable categorical handling including filters/empty results, tests and aligned documentation |
| R10-02 | Preserve raw absence counts; use neutral count-based labels where units are unknown. | Reviewed labels, group tests and corrected application screenshot |
| R10-03 | Preserve old screenshots as demo evidence; leave unknown source year/class blank where supported, otherwise clearly identify demo context. | Verified final metadata or explicit documented demo-only disposition |
| R10-04 | Allow blank configured G1/G2 as NULL while retaining required G3 and range validation. | Upload, persistence, analysis/export and regression tests |
| R10-05 | Preserve canonical CSV columns; provide explicit dataset and applied-filter context in a compatible filename or accompanying metadata. | Filtered export comparison and context evidence |
| R10-06 | Correct stale Sprint 9 status fields without rewriting historical test results. | Reviewed documentation diff |
| R10-07 | Independent team member follows README on separate Windows account/machine. | Actual setup and workflow result |
| R10-08 | Inspect actual firewall scope and backup ACLs; retain real-data restriction until security evidence reviewed. | Private host verification evidence |
| R10-09 | Test NaN, positive/negative infinity, malformed and valid finite study-time inputs; fix acceptance of non-finite input if confirmed. | Focused validation tests and full regression |

**Closure gate:** baseline run, issue-by-issue evidence-backed resolutions or explicit authorized dispositions, final regression after corrections, then reconfirm P1.11 working plan. Do not advance Phase 2 or mark an issue resolved simply because existing tests pass.

#### Current dispositions and post-correction evidence (13 December 2026; E10-020–025)

The earlier proposal tables above are historical, superseded by the following team decisions. No raw or processed CSV filenames or values, application analytics, firewall settings or backup ACLs are to be changed for these dispositions.

| ID | Current decision and evidence | Status |
| --- | --- | --- |
| R10-01 | Retain existing UCI-specific categorical analytics and frozen institutional-hours definition; user explicitly accepted the discrepancy. Do not describe UCI categories as measured hours. | Accepted limitation |
| R10-02 | Retain application definition of absence days; reused UCI counts are demonstration inputs, not independently verified days. | Accepted limitation |
| R10-03 | Retain current 2026–27 demonstration academic year, not UCI source year. | Resolved |
| R10-04 | G1/G2 assessments are selected optionally in import configuration; configured grade columns require values. This is the interpretation of the team's clarification; frozen wording on blanks remains discrepant until controlled reconciliation. | Clarified; document limitation |
| R10-05 | Retain existing filtered CSV export. Source reuses active filters; filename identifies dataset, but explicit filter criteria metadata is absent. | Accepted limitation |
| R10-06 | Corrected Sprint 9 header, Phase 7 checklist, summary and progress; historical November results retained. Updated document committed and independently verified at `57fcd65` (E10-026). | Corrected and delivered |
| R10-07 | Team representative confirmed another member used README to install on their device. No separate log or machine details provided. | Team-confirmed |
| R10-08 | Team supplied firewall/profile/rule and backup ACL outputs. Firewall ON for all profiles, default BlockInbound/AllowOutbound; active Public Wi-Fi and Python 3.15 inbound TCP/UDP allowances on Any port/remote address. Backup folder outside Git, ten files inspected, no tracked database extensions found; inherited Codex sandbox group read/execute access alongside owner, SYSTEM and Administrators. Two local sandbox accounts identified. Team explicitly elected to retain configuration. No current client connectivity/shutdown retest or exhaustive effective-access proof; no public-exposure claim. Restrict use to authorized demonstration environment; do not use real institutional data before security review. | Accepted development limitation |
| R10-09 | Uploaded corrected `routes.py` contains `math.isfinite()` guard. Prior isolated validator checks passed 10/10. The supplied parameterized pytest tests the actual `_validate_csv` function for blank, zero, decimal, negative, NaN, both infinities, inf, overflow and text. User-reported local existing post-correction runs: 24 passed in 20.67s and 171 passed in 46.26s; expanded `python -m pytest -q`: **181 passed in 47.71s** (E10-024). Direct-validator coverage, not separate browser/end-to-end testing of every non-finite case. Correction and tests committed at `57fcd65` (E10-026). | Fixed, locally tested and delivered |

**Closure status:** All nine issues dispositioned for planning. R10-09 corrected and expanded local regression passed; R10-06 corrected document and R10-09 correction/tests delivered at `57fcd65` (E10-026). P1.10 and P1.11 closed. Frozen requirements and main/dataset README have not been amended; accepted discrepancies must remain explicit in report/acceptance documentation. Formal MVP/academic acceptance is not implied.

### 8.2.4 Working documentation plan and ownership (P1.11)

The team representative's instruction on 13 December 2026 to complete Phase 1 is interpreted as authorization to continue with the working plan below, together with the previously confirmed template/format/privacy/shared-responsibility decisions. This is not evidence of a separate vote by every member, individual task acceptance, guide approval or official academic formatting approval. The team shares responsibility; individual assignments and speaking allocation will be agreed within the team, not invented here.

| Planning item | Working decision |
| --- | --- |
| Report | Use HOD-provided template and the seven-chapter outline in Section 3.3; include preliminary pages, conclusion/future enhancement and references. Private editable DOCX and review/final PDF. Keep certificate/declaration unsigned until authorized; adapt to official review. |
| Presentation | Working narrative: title and problem; objectives/scope; related work and project gap; proposed architecture/technology; dataset and preprocessing; key application workflow; actual analytics results; QA and limitations; conclusion/future work; references and live-demo handoff. PPTX, optional/required PDF. No fixed slide count or duration assumed. |
| Diagrams | Architecture, use cases, context/detailed DFD, ER/database dictionary and workflow; editable sources plus readable exports, verified against actual implementation. |
| Evidence | Preserve original import/dashboard screenshots privately, verified UCI CSVs and `data/README.md` in Git, traceable test evidence and corrected screenshots; no real institutional data. |
| Work packages and ownership | Shared three-member team responsibility: technical diagrams/source evidence (Phase 2); dataset/screenshots/QA evidence (Phase 3/6); report drafting/layout and reference checks (Phase 4); presentation narrative/design and rehearsal allocation (Phase 5/11); joint review and approval (Phase 6/7). Individual leads and deadlines remain to be agreed by team; no personal identifiers in public tracker. |
| Review and publication | Draft technical claims against committed baseline and reconciled evidence; all-member review and applicable guide/HOD feedback before final handover. Commit only reviewed tracker/technical assets; private academic workspace outside Git. No formal approval/signature claimed. |
| Scheduling | Deadline, duration, copies/binding, submission method and institution-specific academic integrity/AI disclosure rules not yet confirmed. Verify with department at P5.01/P6.05/P7.02. |
| Phase order | Complete Phase 1 regression and issue dispositions first; Phase 2 diagrams next, then remaining Phase 3 evidence, report, presentation, QA and handover. Schedule narrow acceptance corrections and retests before final evidence capture/acceptance, with controlled review. |

**Planning status:** Working plan confirmed under prior representative direction after P1.10 verification (E10-017, E10-024–025). Final whole-team/guide approval and academic submission readiness remain pending at P6.08/P7.01–02. No report, slide deck, diagram or individual assignment is claimed complete by this decision.

### 8.3 Open issues and dependencies

| ID | Issue | Disposition |
| --- | --- | --- |
| O10-01 | HOD template adopted for drafting and synopsis establishes project wording and academic baseline; final certificate text, programme labels, signatories, styling refinements, deadlines and submission rules may still require changes | Working draft to be reviewed in P4.01/P4.09 and P6.06–08; record deadline as unannounced under P1.06; obtain formal submission details via P5.01/P7.02; formal approval in P7.01. Keep identifiers private |
| O10-02 | Sprint 9 closure narrative conflicts with stale header/checklists/progress fields | Historical closure supported; corrected document committed at `57fcd65` (E10-026) |
| O10-03 | Both UCI conversions, imports, committed mapping, representative statistics, filters, CSV export and private screenshot archive verified | Phase 3 complete (E10-049–064); optional missing-data observed checks and empty-result limitation documented; source synthetic CSV archive and final proof remain qualified |
| O10-04 | Independent Windows-user setup unverified; frozen acceptance requires a new team member to follow setup independently | R10-07: installation team-confirmed (E10-020); no independent logs |
| O10-05 | Effective backup-folder access permissions and host firewall boundary need evidence review | R10-08: configuration inspected and accepted for development; no real institutional data until reviewed (E10-021) |
| O10-06 | UCI study-time contract, absence units, configured G1/G2 blanks and export filter context are observed discrepancies | R10-01/02/04/05: team dispositions recorded; report discrepancies accurately, formal acceptance later. R10-09 finite guard and expanded local suite passed (E10-024); delivered at `57fcd65` (E10-026) |
| O10-07 | Private report review candidate prepared; presentation pending; neither formally approved | Report DOCX/PDF verified in Phase 4; presentation Phase 5; technical, academic and handover review Phases 6–7 |
| O10-08 | Earlier demonstration imports display 2026–27; later Home/import screenshots show unrecorded year or updated metadata; actual UCI collection year not verified; source covers two schools | Use consistent snapshot captions, distinguish demonstration context from source year and avoid single-class/unique-student claims (E10-050, E10-052, E10-054; P4.07/P6.02) |

| O10-09 | Empty filtered results show qualitative Very low labels and full-dataset context even when zero records match | Proposed QA-003 explicitly retained as accepted display limitation by representative (E10-059–061); no mandatory fix or resolved-defect claim; describe accurately in report/P6.02 |
| O10-10 | Some workflow alerts/reactivation and actual exclusion success not independently captured; original synthetic input CSV not in private Drive archive; optional-value averages not directly observed | Preserve boundaries in Section 8.11; retain original synthetic input if available, distinguish source/QA support from screenshot proof. No duplicate capture required for Phase 3 closure; final captions/privacy/print proof P4.07/P4.09/P6.06–07 |
| O10-11 | Report review candidate prepared; official front-matter details, signatures, final academic review, physical print proof and team-local archive remain unverified | P6.05–08/P7.01–02; keep unsigned and private; recheck both formats after any revision. |
| O10-12 | Presentation duration, slide requirements and individual speaking allocation not yet confirmed | P5.01; record actual guidance and team decisions rather than inventing limits or assignments. |

This register includes open evidence dependencies and accepted source/contract mismatches. Current dispositions in Section 8.2.3 supersede earlier proposals; formal acceptance remains separate. Phase 1 complete for planning and delivered (E10-026).

### 8.4 Architecture source inspection (P2.01)

**Baseline:** [57fcd65c8c7b1996fdf4d13e616c10bb458b5a9e](https://github.com/Sadeeya-Fathima/EduAnalytics/tree/57fcd65c8c7b1996fdf4d13e616c10bb458b5a9e), 13 December 2026. Classification for diagram purposes: modular monolithic web application with logical presentation, application/business-logic and persistence layers on one host, not separate microservices or physically separate tiers.

| Source / component | Implemented responsibility and diagram evidence |
| --- | --- |
| `setup.ps1`, `requirements.txt` | Create/reuse `.venv`, install dependencies, preserve/generate Windows user SECRET_KEY, initialize tables using factory. Manifest declares Flask, Flask-Login, Flask-SQLAlchemy, Flask-WTF, pandas, numpy, pytest and waitress; no exact Python package versions inferred. |
| `start.ps1`, `stop.ps1` | Managed Waitress startup with `--listen=0.0.0.0:5000 --call app:create_app`, readiness/URL reporting and managed process shutdown. HTTP on host loopback or authorized LAN; not HTTPS or public hosting. |
| `app/__init__.py`, `app/extensions.py` | Factory `create_app(test_config=None)`, SQLite URI `sqlite:///eduanalytics.db`, 5 MiB request limit, SECRET_KEY required, Flask-Login active-user loader, CSRFProtect, SQLAlchemy, six blueprints, table creation, protected home and error handlers. SQLite foreign keys enabled on connections. Default production environment, developer tools disabled and local-only by default. |
| `app/setup.py` | Loopback-only first-run institution and initial administrator creation; process lock, input checks, password hashing, commit/rollback; refuses repeat setup once a user exists. |
| `app/auth/routes.py`, `app/auth/decorators.py` | Login with hashed-password verification and active status, logout clears dataset session state, server-side allowed-role checks. Developer access additionally requires development configuration, explicit enablement and loopback by default. |
| `app/admin/routes.py` | Admin-only educator listing, account creation, active/inactive status; password hashing and transaction handling. Listing and institution selection are not filtered by the current institution in these routes; do not claim multi-tenant admin isolation. MVP assumes one institution per installation. |
| `app/datasets/routes.py` | Admin/Educator dataset listing and details, active selection, metadata-driven generated CSV template, validation, preview, exclusion, confirmation and transactional insertion. Institution scope via Dataset uploader's User.institution_id. UTF-8 comma-separated CSV, 10,000 records / 255 characters per field limits, finite nonnegative study-time validation, configured grade validation and optional absence counts. Session metadata and active dataset ID; token-keyed in-process `_PREVIEW_STORE`, not a staging database. Normal upload errors are preview feedback; normal confirm writes Dataset/StudentRecord, not UploadError rows. |
| `app/analytics/routes.py`, `app/analytics/services.py` | Authorized selected dataset -> SQLAlchemy retrieval -> temporary pandas DataFrame -> numeric coercion and full-dataset quality -> filters -> descriptive statistics, distribution, assessment summary/scatter, study/absence grouping, exploratory correlations and rule-based findings. UCI categorical logic remains as accepted R10-01 limitation. CSV export reuses server-side filter logic, six canonical columns, formula-like student names escaped, blank missing values, dataset/time filename; no explicit filter metadata. |
| `app/templates/base.html`, `app/templates/datasets/upload.html`, `app/templates/analytics/dashboard.html`, `app/static/analytics.js`, static tree | Jinja templates, local CSS/JS and branding, upload forms and preview, GET filter form, server-generated JSON (`window.analyticsData`) and Plotly rendering in browser. Dashboard loads Plotly 2.35.2 from `cdn.plot.ly`; external chart library dependency means offline chart rendering cannot be guaranteed. No need to depict CDN receiving student records: chart data comes from Flask, not the CDN. |
| `app/models.py` | Six implemented tables (see model inventory below). No separate student identity, assessment, course, attendance or filter table. |
| `app/developer/routes.py`, `services.py`, `audit.py` | Optional development-only database inspection, allowlisted record editing, diagnostics, backup creation and audit logging. Not core Administrator/Educator use cases; diagram as optional maintenance boundary. |
| `scripts/backup_database.py`, `scripts/restore_database.py`, script inventory | Live DB `instance/eduanalytics.db`; manual verified SQLite backups to sibling `EduAnalytics_Backups`; interactive restore and separate initialization/reset/developer-account utilities. Backup metadata table belongs to backup artifact, not live application ER schema. |

**Model inventory for P2.05 (not yet the full data dictionary):**

| Model / table | Primary key | Foreign key and relationship |
| --- | --- | --- |
| Institution / `institution` | `id` integer | One institution to zero or more users |
| User / `users` | `userid` string | Required `institution_id` -> institution.id; one user to zero or more uploaded datasets; email unique |
| Dataset / `datasets` | `id` integer | Required `uploaded_by` -> users.userid; one dataset to zero or more student records and upload errors |
| StudentRecord / `student_records` | `student` integer | Required `dataset_id` -> datasets.id; g3 required, g1/g2/studytime/absences nullable in storage |
| UploadError / `upload_errors` | `id` integer | Nullable `dataset_id` -> datasets.id; error_message required |
| AuditEvent / `audit_events` | `id` integer | Nullable `actor_userid` string is not a declared FK; standalone optional developer audit table |

**Diagram rules:** Show browser clients, host firewall boundary (accepted development limitation, not a verified restriction), Waitress, logical Flask modules, ORM, SQLite and external backup location. Show Plotly CDN as a chart-library dependency, not remote database processing. Core actors are Administrator and Educator; distinguish first-run host operator and optional Developer from core actors. Use confirmed upload/preview/exclusion/rollback, filtered analytics/export and denied-access branches. Do not depict machine learning, REST microservices, student/parent accounts, automated report delivery or direct browser-to-database access. Preserve R10 dispositions, including UCI categorical interpretation, absence-unit adaptation, configured G1/G2 requirements and filter-context gap. Formal diagrams and exhaustive model dictionary remain P2.02–P2.07. No code changes or new test execution undertaken for P2.01.

### 8.5 System architecture and supporting pipeline diagrams (P2.02)

**Date:** 13 December 2026. **Implementation baseline:** `57fcd65c8c7b1996fdf4d13e616c10bb458b5a9e`. **Status:** Architecture preparation complete; final visual review and export/archive confirmation deferred to P2.07. Three versions are retained as working alternatives, not three separate official architectures.

| Artifact / version | Purpose and evidence | Status |
| --- | --- | --- |
| `EduAnalytics_System_Architecture.drawio` / `.svg` / `.png` | Original report-oriented architecture diagram; editable Draw.io source, vector export and 3600 × 3240 PNG. XML parsing and PNG integrity/dimensions verified in this update. | Prepared; local team archive not confirmed |
| Team's original Canva whiteboard | Architecture and both pipelines; content read successfully. Connector does not permit direct whiteboard editing. | Preserved unchanged |
| `EduAnalytics — Technical Diagrams` (Canva presentation) | Three fixed pages: architecture, import and analytics pipelines; 109 individual elements and page editability verified. Import source PPTX is optional backup, not the final project presentation. | Editable working alternative; team requested refreshed visual styling |
| `EduAnalytics Architecture` (Canva presentation) | Contemporary redesign, generated natively in Canva, three saved pages at 1920 × 1080; page count and extracted text verified. | Latest design candidate; visual proof, connector-level editability and exact arrow directions pending |

**Required technical content:**

- Architecture: Administrator/Educator browsers on host or authorized LAN; HTTP TCP 5000 to Waitress on a single Windows host; Flask factory and authentication, administration, dataset, analytics, first-run setup and optional Developer modules; CSV validation and pandas processing, Jinja2 templates, SQLAlchemy ORM and SQLite `instance/eduanalytics.db`; manual backup/restore outside Git. Browser requests Plotly.js chart library via HTTPS from an external CDN; no database or student-record flow to CDN is implied. Do not claim verified firewall restriction or complete offline chart rendering.
- Dataset import: configure metadata, generate CSV template, upload, validate and preview, correct or exclude invalid rows and recheck remaining rows, confirm valid selection, transactional persistence with commit/success and rollback/error outcomes. Normal preview feedback is not a separate staging database or a persisted UploadError log.
- Academic analytics: authorize/select dataset, retrieve records, pandas preprocessing and quality checks, apply filters. Dashboard branch calculates descriptive statistics/relationships then renders Jinja2 output and browser Plotly charts; CSV branch generates filtered records directly without depending on statistical calculations. Preserve missing values and CSV formula-injection safeguards. No ML prediction is implemented.

**Version review:** The latest Canva design contains the three requested topics and required major component labels. Its extracted text includes inconsistent capitalization of the SQLite filename (`eduanalYTics.db`), possible stray glyphs (`İ?iŁ`) and repeated/ambiguous commit decision text in the import diagram. These are review items, not proven runtime defects. Correct labels to `instance/eduanalytics.db`, remove accidental text if present, check transaction decision and branch labels, and inspect the actual layout, readability and connector directions before final export. The first editable Canva version and original architecture source remain available as fallbacks. A content read does not substitute for rendered inspection. Team has not yet confirmed the final visual version or actual local archive.

**Working export convention:** Retain the editable Canva design privately and export separate figures as `01_System_Architecture.png`, `02_Dataset_Import_Pipeline.png`, `03_Academic_Analytics_Pipeline.png` under the existing private `EduAnalytics_Academic/diagrams/` directory. SVG equivalents are preferred when available and compatible; retain original Draw.io source and optional PPTX backup if useful. Do not publish private Canva links, unreviewed assets or academic files in Git. These are proposed file names/locations, not independently confirmed local files. Include the chosen architecture figure in Chapter 4 and reuse the selected figures for the presentation; suggested caption: *System Architecture of EduAnalytics*.

**Closure boundary:** P2.02 is complete for architecture preparation (E10-028), not final approval of the redesigned Canva version. The supporting import and analytics pipelines are useful inputs to P2.04/P2.06; they do not replace context/detailed DFDs or the complete application workflow. At P2.02 closure, P2.03 was next; it has since been completed (Section 8.6). P2.04 and P2.05 have since been completed for preparation (Sections 8.7–8.8); P2.06 has since been completed (Section 8.9); P2.07 and Phase 2 closed on team-confirmed export (Section 8.10). No application changes, fresh regression or formal academic approval are claimed.

### 8.6 Administrator and Educator use-case diagram (P2.03)

**Date:** 13 December 2026. **Source baseline:** `57fcd65c8c7b1996fdf4d13e616c10bb458b5a9e`. **Status:** Complete for diagram preparation and role/association verification (E10-031–032). The final team-edited Page 4 supersedes the earlier drafts, including versions with an abstract Academic user and optional Developer actor. P2.03 is limited to the two core MVP actors; first-run setup and optional Developer Administration remain distinct technical responsibilities, not additional actors in this figure.

| Use case (final figure) | Administrator | Educator | Verified implementation |
| --- | --- | --- | --- |
| Manage Educator Accounts (list, create, activate/deactivate) | Yes | No | `app/admin/routes.py`: educator list, create and status routes; `role_required("admin")` |
| Sign in / sign out | Yes | Yes | `app/auth/routes.py`: login with password and active-status checks; logout clears relevant session state |
| View Home | Yes | Yes | `app/__init__.py`: protected home route |
| Browse Datasets & Details | Yes | Yes | `app/datasets/routes.py`: management and detail routes |
| Select Active Dataset | Yes | Yes | `app/datasets/routes.py`: select route and authorized active dataset lookup |
| Configure and Import CSV | Yes | Yes | `app/datasets/routes.py`: metadata, template, upload, validation/preview, exclusion and confirmation |
| View Analytics Dashboard | Yes | Yes | `app/analytics/routes.py`: active/selected dataset dashboard routes |
| Apply Analytics Filters | Yes | Yes | `app/analytics/routes.py` and `services.py`: server-side request filters |
| Export Filtered CSV | Yes | Yes | `app/analytics/routes.py`: authorized CSV export reusing filters |

Both core roles use institution-scoped dataset access through the uploader's institution; administrator account-management permissions do not imply multi-tenant isolation. The figure represents user goals and permissions, not a sequential workflow or data flow. No student/parent actor, self-registration, account deletion/password reset or dataset editing/deletion is implied. Grouping sign-in/sign-out and educator-account operations is a deliberate diagram simplification, not a change to the routes or permissions.

**Final design verification:** Team-edited Canva Page 4, 1920 × 1080, contains Administrator on the left, Educator on the right and the nine use-case shapes within the central EduAnalytics System boundary. The final read-only inspection confirmed the subtitle `Role-based interactions for Administrator and Educator`, `Select Active Dataset` (singular), one Administrator-only use case, eight shared use cases and 17 solid undirected associations (nine from Administrator, eight from Educator). All 17 start/end markers are NONE. Three administrator-side connector ends are not snapped to the shapes but their coordinates align with the intended targets; check visually at P2.07. Editable page structure and label contents were verified; the actual rendered figure was not independently inspected. The representative's revisions supersede prior Canva drafts; no separate Guide/HOD approval is implied.

**Private deliverable:** Retain the editable Canva source privately. Export Page 4 only as `EduAnalytics_Academic/diagrams/04_Use_Case_Diagram.png`, preferably 2× (3840 × 2160) where available, with background retained and compression disabled; SVG is optional. Suggested report caption: *Use-Case Diagram of EduAnalytics*. The user requested the export filename; actual downloaded bytes, local storage and final print readability have not been independently confirmed. No design link or academic image is included in the public repository update. Review all figures together under P2.07.

**Closure (historical):** P2.03 complete; Phase 2 3/7, overall 14/54 at closure. P2.04 was next and is now completed in Section 8.7. The existing supporting pipeline figures do not replace formal context and detailed DFDs. No application code or test files changed and no fresh regression performed. The historical 181-test result remains E10-024.

### 8.7 Context and detailed data-flow diagrams (P2.04)

**Date:** 13 December 2026. **Source revision:** [`a480c2a4be2e867fe97bbe657dc1d68a631f32dc`](https://github.com/Sadeeya-Fathima/EduAnalytics/tree/a480c2a4be2e867fe97bbe657dc1d68a631f32dc), a documentation-only update over `57fcd65`. **Status:** Complete for DFD preparation and representative acceptance (E10-034–036). The team created the selected editable Canva figures after receiving individual prompts. The prior assistant drafts are superseded; no additional Canva edits or remote Git writes are claimed by this tracker update.

**Scope and notation:** The context figure represents the core system as a single process with Administrator and Educator as external entities. Both roles share dataset import, selection, analytics, filters and export; only Administrator manages educator accounts. First-run setup and optional Developer Administration are outside this core DFD scope. The two detailed figures are focused decompositions of the import and analytics/export data paths requested by P2.04, not a complete formally balanced Level 1 DFD of every context flow. Authentication and educator administration are represented at context level only. Directional arrows represent movement of data, not UML actor associations or a decision-based workflow.

| Figure / process | Verified source behaviour |
| --- | --- |
| Context — EduAnalytics System | Both actors send credentials, academic data and requests; receive session/account outcomes as applicable, templates, previews, dataset information, analytics and filtered CSV. Account management is Administrator-only. The accepted figure groups inputs/outputs at a high level. |
| I1 — Configure Dataset Metadata | `app/datasets/routes.py`: validates metadata and assessment labels, stores metadata and derived column configuration in session, reads saved configuration for the generated CSV template. |
| I2 — Validate CSV and Prepare Preview | Reads session metadata, validates CSV and prepares preview rows/errors/token; token-keyed `_PREVIEW_STORE` contains the temporary preview; session holds preview token. Preview/error feedback returned to actor. |
| I3 — Confirm and Import Records | Reads metadata and preview; verifies submitted token, excludes selected rows, rejects empty or invalid remaining rows, persists Dataset and StudentRecord in one transaction, returns record count or error; rollback on failure. Normal confirmation does not persist UploadError entries. |
| A1 — Authorize Dataset Access and Prepare Records | `app/datasets/routes.py`, `app/analytics/routes.py` and `services.py`: scope by uploader's institution matching current user's institution, not by uploader identity; retrieve authorized dataset and records; active dataset selection uses session; pandas preprocessing and full-dataset quality metrics. |
| A2 — Apply Analytics Filters | Applies server-side filters for grades, study time and absences; invalid filters return error feedback. |
| A3 — Calculate and Present Analytics | Calculates descriptive statistics, grade distributions, assessment summaries, study-time/absence groups, exploratory relationships and findings from filtered records with full-dataset quality context. Server Jinja2 output, browser Plotly.js rendering. |
| A4 — Generate Filtered CSV | Independent branch from filtered records; canonical six columns, missing values blank, formula-like student names protected. No dependency on calculated statistics or charts; no explicit filter-context metadata (R10-05). |

| Logical store | Actual implementation |
| --- | --- |
| D0 — Users and Institutions | Persistent SQLite `users` and `institution` tables; institution membership and uploader relationship support scope checks. |
| D1 — Session State | Temporary Flask session state, including metadata/preview token and active dataset ID; not a separate database table. |
| D2 — In-Memory Preview Store | Temporary process-local `_PREVIEW_STORE`; preview rows, validation errors and confirmation token. Not a persistent staging database. |
| D3 — SQLite Academic Data | Persistent `datasets` and `student_records` tables; no separate persistent analytics or filtered-report table. |

Repeated store identifiers represent the same logical store. The team retained the existing shapes rather than require a cosmetic notation redesign. Use the source description above to explain temporary and persistent storage in the report.

**Selected figures and current review disposition (E10-035–036):**

| Page / private export filename | Review and decision |
| --- | --- |
| 1 — `01_System_Architecture.png` | Representative explicitly accepted the existing figure. Known representation issues remain: CDN connection shown from server components rather than browser, missing explicit ORM-to-SQLite connector, displayed filename `EduAnalytics.db` rather than actual `instance/eduanalytics.db`. Do not describe these as corrected; use accurate source description in report and retain for P2.07/P6.01 accuracy review. |
| 2 — `02_Dataset_Import_Pipeline.png` | Metadata and Recheck typos corrected, loop arrow points back to preview, commit decision renamed `Commit successful?`; saved connector and text review passed. |
| 3 — `03_Academic_Analytics_Pipeline.png` | Separate server Jinja2 template rendering and client Plotly chart rendering verified in latest Canva elements; remaining spelling `Ploty.js` should read `Plotly.js` at final proof. CSV branch remains independent. |
| 4 — `04_Use_Case_Diagram.png` | Previously finalized two-role use case; supplied PNG reviewed; no new correction required. |
| 5 — `05_Context_DFD.png` | Representative explicitly accepted high-level context figure. All four data-flow arrow directions verified. Process 0 numbering and more explicit metadata, import-confirmation/result and dataset-detail labels were suggested but not implemented in the reviewed version; accepted as simplified context labels, not proof of exhaustive balance. |
| 6 — `06_Detailed_DFD_Dataset_Import.png` | I1/I2/I3 labels, corrected I2/D1 arrows and added Saved Configuration read from D1 to I1 verified from saved elements. Preview and accepted-row directions verified. Existing store shapes retained; optional footer not required for closure. |
| 7 — `07_Detailed_DFD_Analytics_Export.png` | Corrected wording `Enforce dataset access based on the uploader's institution.` verified. Independent dashboard and CSV branches reviewed in supplied PNG; connector objects not individually available from Canva for this figure. |

**Private evidence and export plan:** The seven supplied PNGs were verified as valid 1920 × 1080 images; they are the earlier exported versions, not proof of final revised exports. Retain the editable Canva master privately; re-export modified figures with the existing filenames under `EduAnalytics_Academic/diagrams/`. Actual local archive placement and latest PNG bytes remain unconfirmed. Inspect final rendered figures together under P2.07, and retain unresolved source/diagram discrepancies for P6.01 rather than treating representative acceptance as technical correction or academic approval. No private Canva URLs or academic images are included in this public tracker.

**Closure (historical):** P2.04 complete for preparation and representative acceptance. Phase 2 was 4/7; overall 15/54 at closure. P2.05 was next and has since been completed (Section 8.8). P2.06 and P2.07 were pending at this historical closure and have since been completed (Sections 8.9–8.10). No new regression executed; historical local result of 181 passed remains E10-024. P2.04 tracker delivery subsequently verified at `14de961` (E10-037).

### 8.8 ER diagram and database dictionary (P2.05)

**Date:** 13 December 2026. **Source revision:** [`14de9618eaf9f9c93085cdb3743232b63767ad42`](https://github.com/Sadeeya-Fathima/EduAnalytics/tree/14de9618eaf9f9c93085cdb3743232b63767ad42), documentation-only delivery of P2.04 over `a480c2a` (E10-037). **Implementation baseline:** `57fcd65`; `app/models.py` blob `26275e77f2b839ea11a0125795c632fd196cd833`. **Status:** Complete for ER preparation and schema/dictionary verification (E10-038–040). The team created one editable physical ER diagram using the supplied Canva prompt; the database dictionary is a separate supporting Markdown document, not another diagram.

| Implemented model / table | Columns | Primary key | Foreign key / constraint |
| --- | ---: | --- | --- |
| Institution / `institution` | 3 | `id` Integer | — |
| User / `users` | 11 | `userid` String(80) | `institution_id` -> `institution.id` (required); `email` unique |
| Dataset / `datasets` | 15 | `id` Integer | `uploaded_by` -> `users.userid` (required) |
| StudentRecord / `student_records` | 8 | `student` Integer | `dataset_id` -> `datasets.id` (required) |
| UploadError / `upload_errors` | 6 | `id` Integer | `dataset_id` -> `datasets.id` (nullable) |
| AuditEvent / `audit_events` | 8 | `id` Integer | No declared FK; nullable `actor_userid` is a text reference |
| **Total** | **51** | **6 single-column PKs** | **4 declared FKs; 1 explicit non-PK unique constraint** |

| Parent table | Child table | Parent per child | Children per parent |
| --- | --- | --- | --- |
| `institution` | `users` | 1 | 0..* |
| `users` | `datasets` | 1 | 0..* |
| `datasets` | `student_records` | 1 | 0..* |
| `datasets` | `upload_errors` | 0..1 | 0..* |

**Schema interpretation and constraints:** These are declared SQLAlchemy models, not a fresh introspection of the local live SQLite file. `app/extensions.py` enables `PRAGMA foreign_keys=ON` for SQLite connections. Declared string lengths do not establish SQLite length enforcement. `utc_now()` defaults and `updated_at` on-update are ORM-side, not database server defaults; `DateTime(timezone=True)` does not establish native SQLite timezone preservation. No explicit CHECK constraints, database enums or FK cascade-delete rules are declared. `users.password` stores a hash during ordinary account creation; no private credential values are reproduced. `student_records.student` identifies an imported record, not a separate student master entity; normal import assigns IDs starting at max(existing student)+1. `g1`, `g2`, `studytime` and `absences` are nullable in storage, whereas `g3` is required. Configured G1/G2 columns require numeric values during import (R10-04). Positive grade scale, grade ranges, finite/nonnegative study time and nonnegative integer absences are application validation rules, not database CHECK constraints. Retain R10-01/R10-02 study-time and absence-unit caveats.

**Implemented versus proposed:** `audit_events` is standalone in the physical ERD even though the optional Developer audit helper records actor text. `upload_errors` is implemented, but normal validation feedback resides in `_PREVIEW_STORE` and normal confirmation persists only datasets and student records; do not claim automatic persistence of preview errors. Dataset institution scope is derived through the uploader's membership, not a direct dataset institution foreign key. No separate student, attendance, subject, assessment, analytics-result or filter entity is implemented. Session state, in-memory preview, pandas records and generated CSVs are not database tables; backup-artifact metadata is not part of this live model inventory. No proposed entities added.

**ER figure review:** Saved Canva Page 8 uses six table cards with all 51 field names and declared SQL type labels, PK/FK/UNIQUE markers, nullable upload-error FK, the four relationship paths and correct explicit cardinalities (1 : 0..*, 1 : 0..*, 1 : 0..*, 0..1 : 0..*). `audit_events` remains unconnected. Read-only structured-element inspection verified 155 editable-page elements (132 text, 23 shapes), 1920 × 1080, with four connector paths implemented as shapes rather than native line objects. All required labels and relationship paths were checked; no further technical changes were requested. This is content/geometry verification, not independent inspection of final rendered PNG/print legibility or formal Guide/HOD approval. No private design URL is recorded.

**Database dictionary review:** `09_Database_Dictionary.md` records one row per declared column, with type, nullable flag, key/constraint, ORM default/on-update and purpose. The artifact was reopened during this tracker update: counts of 3, 11, 15, 8, 6 and 8 entries match all 51 model columns, with six PK entries. The dictionary distinguishes model constraints, application validation and actual SQLite enforcement, and is the supporting source for Chapter 4 database design tables and viva preparation. The dictionary's original preparation note predates the team's subsequent ER review; E10-040 records the later completion. No live database query, migration or new regression was performed.

| Private deliverable | Format and recommended location | Status |
| --- | --- | --- |
| `08_ER_Diagram.png` | Export Page 8 only; PNG, preferably 2× (3840 × 2160) if supported; `EduAnalytics_Academic/diagrams/` | Editable master verified; actual latest PNG not supplied, final legibility and archive pending P2.07 |
| `09_Database_Dictionary.md` | Markdown in `EduAnalytics_Academic/diagrams/`; integrate tables into Chapter 4 later | Prepared and reopened; team-local placement not independently confirmed |
| Editable ER master | Private Canva design, Page 8 | Saved editable content verified; retain privately |

The numbering is a working file convention: eight technical figures have now been prepared (01–08), the dictionary is supporting documentation (09), and P2.06 subsequently added three workflow figures (10–12; Section 8.9), replacing the original single-figure proposal. P2.07 is now closed for saved-source review and team-confirmed PNG exports (Section 8.10); independent final image and archive checks remain later gates. Previously accepted architecture/context limitations and the Page 3 spelling issue remain visible in Section 8.7.

**Closure:** P2.05 complete for diagram and dictionary preparation/source verification; Phase 2 5/7, overall 16/54. Next P2.06 — application workflow diagram with validation/error branches. No application source or database changes, new test execution, remote write or formal academic approval is claimed. Historical local regression remains 181 passed in 47.71s (E10-024). This P2.05 tracker revision is prepared for local review and subsequent authorized commit/push.

### 8.9 Application workflow diagrams (P2.06)

**Date:** 13 December 2026. **Source revision:** [`89bb7bc71c63019076060805f1ea1da43105386f`](https://github.com/Sadeeya-Fathima/EduAnalytics/tree/89bb7bc71c63019076060805f1ea1da43105386f). **Status:** Complete for preparation and saved-content review (E10-042–043). The team requested that the existing dataset import pipeline not be repeated and that the workflow be split across multiple readable figures. Three focused workflows supersede the single-page proposal; they count as one sprint action.

| Canva page / figure | Verified scope and implementation |
| --- | --- |
| 9 — Authentication and Navigation Workflow | `app/auth/routes.py`, `app/auth/decorators.py`, factory: login validates credentials and active status, failed login returns error, Home is protected, Administrator may manage educators and both core roles may access academic modules. Restricted role requests return 403. Logout clears authentication and relevant dataset session state. Home and sign-out are available navigation choices. |
| 10 — Educator Account Management Workflow | `app/admin/routes.py`: admin-only listing, creation and activation/deactivation. Creation checks required fields, password length of at least eight, confirmation, institution and unique user ID/email; hashes password and defaults new account to active. Status changes validate educator and active/inactive choice. Persistence failure rolls back; feedback returns to educator list. No deletion, reset or account-detail editing implied. |
| 11 — Academic User Workflow | `app/datasets/routes.py`, `app/analytics/routes.py`: new import or existing datasets; references prior import and analytics pipelines rather than repeating them. Import success does not automatically select a dataset. Authorized browsing/details/selection, unavailable dataset 404, invalid filter 400, dashboard and filtered CSV are supported. Export does not sign out the user. |

The figures summarize core user navigation, not all HTTP routes or automatic redirect paths. Some return/retry choices are conveyed by text rather than explicit connectors. Interpret the dashboard/filter/export choice block as available actions; filter validation occurs before processing each requested filtered result/export, not after its download. First-run setup is a separate host-only initialization task, and optional Developer Administration is outside the core actor workflow. No additional application functionality is implied.

**Closure:** P2.06 complete; Phase 2 6/7, overall 17/54. Final collective review and export were P2.07 and have since closed on team confirmation; final independent file/print/archive checks remain in later phases (Section 8.10). No application or test changes, no fresh regression and no academic sign-off.

### 8.10 Final diagram review and export (P2.07)

**Review and closure date:** 13 December 2026. **Status:** Complete for the working diagram collection and team-confirmed export (E10-044–045). Saved Canva Pages 1–11 were verified as editable 1920 × 1080 diagram pages; extra Page 12 is not part of the intended collection. The representative confirmed the PNGs are already exported. The database dictionary was prepared and reviewed separately (E10-039). The following register records the agreed naming convention for the private `EduAnalytics_Academic/diagrams/` workspace (outside Git); exact local filenames and placement have not been independently confirmed.

| Canva page | Private filename | Suggested report caption | Review disposition |
| ---: | --- | --- | --- |
| 1 | `01_System_Architecture.png` | System Architecture of EduAnalytics | Team-accepted; retain known CDN/ORM/database filename representation limitations from Section 8.7 for P6.01 |
| 2 | `02_Dataset_Import_Pipeline.png` | Dataset Import Pipeline | Prepared and reviewed; PNG export team-confirmed |
| 3 | `03_Academic_Analytics_Pipeline.png` | Academic Analytics Pipeline | Server/client rendering separation verified; PNG export team-confirmed; `Ploty.js` spelling correction deferred to final proof |
| 4 | `04_Use_Case_Diagram.png` | Use-Case Diagram of EduAnalytics | Prepared and reviewed; PNG export team-confirmed |
| 5 | `05_Context_DFD.png` | Context Data-Flow Diagram | Team-accepted high-level context; not exhaustive formal DFD balance; PNG export team-confirmed |
| 6 | `06_Detailed_DFD_Dataset_Import.png` | Detailed DFD — Dataset Import | Saved configuration read and preview flow verified; PNG export team-confirmed |
| 7 | `07_Detailed_DFD_Analytics_Export.png` | Detailed DFD — Analytics and Export | Prepared and reviewed; PNG export team-confirmed |
| 8 | `08_ER_Diagram.png` | Entity-Relationship Diagram | Six tables and 51 columns verified; PNG export team-confirmed |
| — | `09_Database_Dictionary.md` | Database dictionary (supporting tables, not a figure) | Prepared and reviewed; local placement not independently confirmed |
| 9 | `10_Authentication_Workflow.png` | Authentication and Navigation Workflow | Prepared and reviewed; PNG export team-confirmed |
| 10 | `11_Account_Management_Workflow.png` | Educator Account Management Workflow | Prepared and reviewed; PNG export team-confirmed |
| 11 | `12_Academic_User_Workflow.png` | Academic User Workflow | Prepared and reviewed; PNG export team-confirmed |

**Collection:** Eleven technical diagrams plus one supporting database dictionary (12 intended files). Retain the editable Canva master privately. Captions are working report suggestions, not final figure numbering. The export recommendation remains PNG at 2× (3840 × 2160) if supported; existing 1920 × 1080 images may be used if readable. Do not require duplicate exports solely for closure. Seven earlier supplied PNGs are historical export evidence as recorded in E10-035/E10-044; these are not independent verification of all current exports. The representative's statement establishes team-reported export, not the final image bytes, exact dimensions, filename inventory, local storage location or print readability. No private Canva link or academic file is published in this tracker.

**Deferred final-review checks:**

- P6.01: Preserve the accepted Page 1 architecture representation issues (CDN origin, missing explicit ORM-to-SQLite connector, database filename) and Page 5 context simplification; use the actual implementation descriptions in the report. Workflow return/retry choices are sometimes conveyed by labels rather than explicit connectors; dashboard/filter/export choices are not a compulsory sequence (Section 8.9).
- P6.06: Correct Page 3 `Ploty.js Chart Rendering` to `Plotly.js Chart Rendering` during final proofreading and refresh that PNG if corrected. Check legibility, clipping, figure captions and consistency at actual report size. At Phase 2 closure the typo was not confirmed corrected; the latest exported figure used in Chapter 4 was reviewed during P4.04 and displays `Plotly.js` correctly (E10-070). The current Canva master itself was not re-edited or independently rechecked.
- P6.07/P7.02: Check the intended 11 current PNGs and dictionary against the editable source, confirm exact filenames and private archive placement, and review privacy before any optional publication. No repository diagram publication is required.

**Exit decision:** Under the representative's earlier instruction to complete P2.07 and Phase 2, accept the team-confirmed export and saved-source review as sufficient for working-diagram closure. Independent final rendered-file and archival proof are explicitly deferred, not marked as verified. P2.07 and Phase 2 complete on 13 December 2026 (E10-045); Phase 2 7/7 (100%), overall 18/54 (33.3%), phases completed 2/7 (28.6%). Next P3.01 — prepare an isolated demonstration environment and approved dataset without exposing real institutional records or credentials. No new application changes, regression, remote write or Guide/HOD approval claimed; this Phase 2 tracker update awaits commit/push.

### 8.11 Application screenshots and dataset evidence (Phase 3)

**Date:** 14 December 2026. **Verified repository revision:** [`6d7d80a6305e2d6226af03fa29e1c71ce3b1916f`](https://github.com/Sadeeya-Fathima/EduAnalytics/tree/6d7d80a6305e2d6226af03fa29e1c71ce3b1916f); Phase 2 delivery was a tracker-only commit. Team terminal evidence shows clean local `main` and matching remote tracking revision at P3.01. The actual screenshot-serving process was not independently identified or inspected at every capture. **Status:** Phase 3 complete for the representative evidence and private archive (E10-046–064). This section supersedes older pending Phase 3 wording in historical evidence packets, without changing historical outcomes or frozen MVP requirements.

#### 8.11.1 Demonstration environment (P3.01)

| Verification | Observed evidence | Boundary |
| --- | --- | --- |
| Git revision | Clean local `main`, `6d7d80a`, matching `origin/main`; independent remote delivery verified | Current local output at P3.01, not every later capture |
| Runtime environment | Activated Windows PowerShell `.venv`, reported Python 3.15.0 | No new dependency audit or regression |
| Local database | `instance/eduanalytics.db`, 53,248 bytes | Existence/size only, no direct database query |
| Processed CSV files | `uci_mathematics.csv` 11,606 bytes; `uci_portuguese.csv` 19,229 bytes | Team terminal file listing |
| Accounts and data | Administrator and active Educator available; 395/649 UCI rows imported; demo-only data and no real institutional records | Explicit team confirmation, not independent data inspection |

Reuse the existing installation, without resetting or modifying the original UCI data. Restrict demonstration to authorized users and retain the R10-08 development-only security limitation. No public-hosting or comprehensive isolation claim. First-run setup screenshot is interface evidence, not proof of separate fresh-instance isolation.

#### 8.11.2 Dataset provenance and metadata (P3.02)

The prior UCI attribution (Cortez 2008, DOI `10.24432/C5TG7T`, CC BY 4.0), source-to-upload mapping, pseudonyms, manual conversion and 5,220 retained source values remain as recorded in Section 8.2.2 and `data/README.md`. The six actual upload headers include the literal required-field asterisks; the canonical export uses lowercase names without asterisks. The source `studytime` codes are ranges, not measured hours; absence values are counts, not independently verified days. The team dispositions for R10-01–05 remain in effect.

| Parameter | Mathematics | Portuguese |
| --- | --- | --- |
| Processed file | `uci_mathematics.csv` | `uci_portuguese.csv` |
| Imported records | 395 | 649 |
| Import status | Complete | Complete |
| Subject | Mathematics | Portuguese Language |
| Grade scale | 20 | 20 |
| Assessment labels | First Period Grade; Second Period Grade; Final Grade | Same |
| Academic year (earlier details) | 2026–27 (demonstration) | 2026–27 (demonstration) |
| Department / class section | Department not recorded; section not displayed | Same |
| Missing/whitespace cells in all six CSV columns | 0 | 0 |
| Populated fields | 2,370 | 3,894 |

Team-provided `Import-Csv` inspection confirmed all six columns have zero blank or whitespace-only cells in both local files (E10-051). Combined count = 1,044 subject records, not necessarily unique students, and 6,264 populated fields. Earlier metadata screenshot evidence and newer Home/import evidence are different snapshots; the latter includes year-not-recorded wording. Do not infer a source collection year, single class or unchanged live database from screenshots. Optional missing-value behaviour is separately examined in Section 8.11.7.

#### 8.11.3 Authentication and account management (P3.03)

Seven authentication PNGs and four account-management PNGs reviewed. Authentication includes first-run setup, empty login, invalid-login feedback, role-specific Home/navigation, 403 and logout. Administrator Home exposes Manage Faculty; Educator Home does not. The Home snapshots show two datasets, 1,044 subject records and one active educator at capture. Account management includes list, creation form, inactive status and generic login rejection. Separate creation/validation alert PNGs omitted at team direction; reactivation could not be captured. Generic invalid-login evidence alone cannot identify the attempted account. Do not claim all status changes or every validation path were demonstrated by these images; historical QA/source evidence is separate. Screenshots showing personal account details must remain private or be sanitized with appropriate permission for the report/publication.

#### 8.11.4 Dataset management (P3.04)

Nine dataset PNGs cover both original dataset details, dataset listing, configuration/template/upload, valid 395-record preview, header-mismatch feedback, grade-range error and row-exclusion selection, import details and Portuguese imported-values table. Screenshot 07 demonstrates invalid-row exclusion selection, not independently verified successful commit after exclusion. Prior Sprint 9 QA-001 retest is historical support, not evidence of this exact transaction. Screenshot 08 represents a later Portuguese import metadata snapshot; screenshot 09 includes pseudonymous record values and all three grades, study time and absences. Separate transient import-success and active-selection captures were not required; dashboard evidence illustrates the selected dataset. No unnecessary UCI reimport was required by this action.

#### 8.11.5 Analytics and filtering (P3.05)

Eight unfiltered subject dashboard PNGs (four each) and nine filter PNGs reviewed. Use Section 8.2.2 for unfiltered reference statistics, grade bands and group counts. UCI categorical study-time handling is visible. These are descriptive statistics and exploratory relationships, not causal or predictive findings. Individual chart points and all possible filter combinations were not exhaustively audited.

Independent filter check: read committed Portuguese CSV at `6d7d80a` (blob `176fdd975048249082555b668e22f31cb78fac8a`); apply inclusive G3 range, study category code equality and absence count >10; combine using AND. Actual team screenshots use Portuguese rather than the originally proposed Mathematics filters. Retain actual criteria.

| Filter scenario | Applied criteria | Records | Mean G3 | Good/high | Very low/low | Grade bands (very low, low, moderate, good, high) |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| Unfiltered | None | 649 | 11.91 | 276 | 65 | 16, 49, 308, 230, 46 |
| Final grade | 10–20 | 549 | 12.82 | 276 | 0 | 0, 0, 273, 230, 46 |
| Study time | Code 2 (2–5 hours/week) | 305 | 12.09 | 139 | 29 | 8, 21, 137, 118, 21 |
| Absence | >10 counts | 49 | 10.65 | 9 | 10 | 0, 10, 30, 8, 1 |
| Combined | G3 9–20 AND code 3 (5–10 hours/week) AND absences >10 | 2 | 11.50 | 0 | 0 | 0, 0, 2, 0, 0 |

Reference computation uses source rows, not an independent live database query. The selected filter counts and rounded averages match displayed results. Total Students denotes all 649 imported records; matching count is shown in the filter panel. Do not equate those populations. Existing UCI absence-unit caveat remains.

#### 8.11.6 Filtered CSV export (P3.06)

The three export screenshots establish combined-filter context, displayed result and visible CSV preview. The actual private export file `04_Filtered_Export.csv` was read directly from Drive (117 bytes listed) and matched the independently calculated E10-057 reference. The canonical six headers and two records are reproduced below using the public UCI-derived pseudonyms only; no private account information.

```csv
student_name,g1,g2,g3,studytime,absences
POR Student 236,12.0,12.0,12.0,3.0,12
POR Student 370,10.0,10.0,11.0,3.0,12
```

| Verification | Result |
| --- | --- |
| Header names/order | 6/6 match |
| Matching rows | 2/2; no unexpected/missing records |
| Field values | 12/12 match, equivalent decimal representation |
| Mean G1 / G2 / G3 | 11.00 / 11.00 / 11.50 |
| Study-time interpretation | UCI category 3, not three measured hours |
| Export context | Dataset/filter screenshots retained; no explicit filter metadata in CSV (accepted R10-05) |

CSV screenshot column width truncates the displayed names but raw file retains complete pseudonyms. Widening the screenshot column is optional; use the actual values for result tables. Exact match is for this one tested scenario, not a universal export accuracy or security claim.

#### 8.11.7 Results verification and accepted limitations (P3.07)

Unfiltered reference metrics (Section 8.2.2), individual/combined filters (Section 8.11.5) and actual filtered export (Section 8.11.6) were already reconciled. Six additional validation PNGs cover empty filtered results and optional missing values.

**Empty results:** Portuguese G3 filter 20–20; source maximum 19, therefore zero expected rows. Observed zero matches, no-matching-record warning, unavailable average, zero grade-group counts and no observed crash. Current dashboard still displays Very low performance under the unavailable average, Most students are in the Very low category beneath the empty distribution, and a full-dataset valid-grade context message. These labels do not establish any performance classification for an empty subset. The total imported count of 649 is distinct from matching rows. Assistant proposed QA-003 as a display/interpretation defect; representative clarified the behaviour is intentional/current and elected to retain it. **Accepted display limitation, not a corrected or mandatory Phase 6 defect.** No retest, code change or additional mandatory screenshot. Describe the numerical empty result accurately; do not cite the qualitative labels as findings.

**Synthetic optional missing-data scenario:** dataset name Missing Data Validation, Mathematics, grade scale 20; three configured assessment columns, optional Study Time and Absences. The proposed reproducible input is recorded below, not a claim of independently retrieved original CSV bytes. Synthetic measured-hour values are demonstration inputs, not UCI codes or measured real student activity.

```csv
Student Name *,First Period Grade *,Second Period Grade *,Final Grade *,Study Time,Absences
Demo Student 001,12,14,15,3,2
Demo Student 002,10,12,13,,4
Demo Student 003,15,16,17,5,
Demo Student 004,8,10,11,,
Demo Student 005,16,17,18,6,0
```

| Metric | Reference | Evidence status |
| --- | ---: | --- |
| Valid/imported rows | 5 | Observed 5 |
| Valid final grades | 5 | Observed 5 |
| Mean G3 | 14.80 | Observed 14.80 |
| Good/high; lower groups | 4; 0 | Observed 4; 0 |
| Missing G1/G2/G3 | 0/0/0 | Observed zero |
| Missing study time | 2 | Observed 2 |
| Missing absences | 2 | Observed 2 |
| Mean G1 / G2 | 12.20 / 13.80 | Reference arithmetic; not separately verified in submitted screenshots |
| G3 median / min / max | 15 / 11 / 18 | Reference arithmetic; not separately verified in submitted screenshots |
| Mean study time excluding blanks | 4.67 hours | Reference only; not observed |
| Mean absence value excluding blanks | 2 | Reference only; not observed |

Preview/import table and data-quality evidence support acceptance and preservation of missing optional study-time/absence values. Configured G1/G2 are populated, so this does not demonstrate per-record blank configured grades or resolve R10-04. The original `missing_data_validation.csv` is not present in the reviewed Drive folder; retain it if available. No new tests executed in Phase 3; last recorded local regression remains 181 passed in 47.71s (E10-024).

#### 8.11.8 Private screenshot register, captions and archival (P3.08)

The complete Drive hierarchy was enumerated on 14 December 2026; root `screenshots` is reported not shared and owner-only according to returned permission metadata. All folders and 47 files reported not shared. Exact current archive file names follow; `exports/` is the actual directory name, not the earlier proposed `export/`. Captions below are working suggestions, not final report figure numbering. Select only relevant figures for the report and presentation; use other images as private supporting evidence. Personal names/account IDs/email addresses are not reproduced here. Do not infer consent for public release or publish private Drive URLs.

| Private relative path | Working caption / evidence use |
| --- | --- |
| `authentication/01_Initial_Setup.png` | First-run setup form |
| `authentication/02_Login_Page.png` | Sign-in interface |
| `authentication/03_Invalid_Login.png` | Invalid-credential feedback |
| `authentication/04_Administrator_Home.png` | Administrator Home and navigation |
| `authentication/05_Educator_Home.png` | Educator Home and navigation |
| `authentication/06_Unauthorized_Access.png` | Restricted-access feedback (403) |
| `authentication/07_Logout.png` | Sign-out feedback |
| `account_management/01_Educator_List.png` | Educator account listing |
| `account_management/02_Create_Educator_Form.png` | Educator creation form |
| `account_management/03_Educator_Deactivated.png` | Inactive educator status |
| `account_management/04_Inactive_Account_Login.png` | Generic rejected sign-in; reported inactive-account scenario |
| `datasets/01_Mathematics_Dataset_Details.png` | Mathematics complete import (395 records) |
| `datasets/02_Portuguese_Dataset_Details.png` | Portuguese complete import (649 records) |
| `datasets/03_Dataset_List.png` | Dataset management listing |
| `datasets/04_CSV_Template_and_Upload.png` | Metadata and CSV configuration/upload |
| `datasets/05_Valid_CSV_Preview.png` | Validated Mathematics CSV preview |
| `datasets/06_Invalid_CSV_Preview.png` | CSV header mismatch feedback |
| `datasets/07_Invalid_Row_Exclusion.png` | Grade-range error and exclusion selection |
| `datasets/08_Dataset_Record_Details.png` | Later Portuguese import details |
| `datasets/09_Imported_Student_Records.png` | Imported pseudonymous academic values |
| `analytics/mathematics/01_performance_overview.png` | Mathematics unfiltered overview |
| `analytics/mathematics/02_grade_distribution_assessments.png` | Mathematics distribution and assessments |
| `analytics/mathematics/03_studytime_attendance.png` | Mathematics study-time and absence groups |
| `analytics/mathematics/04_detailed_statistics_relationships.png` | Mathematics statistics and exploratory relationships |
| `analytics/portuguese/01_performance_overview.png` | Portuguese unfiltered overview |
| `analytics/portuguese/02_grade_distribution_assessments.png` | Portuguese distribution and assessments |
| `analytics/portuguese/03_studytime_attendance.png` | Portuguese study-time and absence groups |
| `analytics/portuguese/04_detailed_statistics_relationships.png` | Portuguese statistics and exploratory relationships |
| `analytics/filters/01_Analytics_Filter_Panel.png` | Available filters |
| `analytics/filters/02_Final_Grade_Filter.png` | G3 range selection (10–20) |
| `analytics/filters/02_Final_Grade_Filter_Result.png` | G3 range result (549) |
| `analytics/filters/03_Study_Time_Filter.png` | Study category 2 selection |
| `analytics/filters/03_Study_Time_Filter_Result.png` | Study category result (305) |
| `analytics/filters/04_Absence_Filter.png` | Absence count >10 selection |
| `analytics/filters/04_Absence_Filter_Result.png` | Absence filter result (49) |
| `analytics/filters/05_Combined_Filters.png` | Combined criteria selection |
| `analytics/filters/05_Combined_Filters_Result.png` | Combined filter result (2) |
| `exports/01_Export_Filter_Configuration.png` | Applied export criteria |
| `exports/02_Filtered_Analytics_Result.png` | Matching filtered analytics |
| `exports/03_Exported_CSV_Contents.png` | Downloaded CSV preview |
| `exports/04_Filtered_Export.csv` | Actual verified export (supporting data, not a figure) |
| `validation/01_Empty_Filter_Configuration.png` | G3 20–20 selection |
| `validation/02_Empty_Filter_Result.png` | Empty results and accepted display limitation |
| `validation/03_Missing_Data_CSV_Preview.png` | Five-row synthetic preview with optional blanks |
| `validation/04_Missing_Data_Import_Complete.png` | Synthetic import completion and values |
| `validation/05_Missing_Data_Analytics.png` | Synthetic grade analytics |
| `validation/06_Missing_Data_Quality.png` | Missing optional-value summary |

| Leaf folder | PNG count | Other files |
| --- | ---: | --- |
| `authentication/` | 7 | — |
| `account_management/` | 4 | — |
| `datasets/` | 9 | — |
| `analytics/mathematics/` | 4 | — |
| `analytics/portuguese/` | 4 | — |
| `analytics/filters/` | 9 | — |
| `exports/` | 3 | 1 CSV |
| `validation/` | 6 | — |
| **Total** | **46** | **1 CSV (47 files total)** |

Earlier reviews inspected individual screenshot content and readability. Final archive enumeration confirms expected paths, MIME types, nonzero file sizes and reported sharing status, not a fresh byte-level inspection of all archived images or local filesystem. Current GitHub `main` tree at `6d7d80a` was non-truncated and had no paths matching the academic/screenshot folders or selected export/validation filenames (E10-063). This is not exhaustive history/content inspection. Keep evidence private, review any account identifiers and use sanitized report copies as appropriate. Confirm final captions, actual figure sizing, print readability, correct snapshots and report/presentation consistency at P4.07/P4.09/P6.02/P6.06–07. Do not conflate the screenshot archive with the separate eleven-diagram/dictionary collection whose final PNG proof remains deferred.

**Phase 3 exit decision:** All eight actions complete under the recorded evidence and representative decisions; 26/54 actions, 48.1%; three of seven phases complete. Closure is for screenshot/result evidence and private archive only, not full MVP compliance, formal academic sign-off, final report publication or production deployment. No fresh regression, code changes, Drive modifications or remote write. Historical Phase 2 delivery verified; at closure Phase 3 tracker delivery was pending. Phase 3 delivery subsequently verified at `73524fe` (E10-065); Phase 4 completed as recorded in Section 8.12.

### 8.12 Project report preparation and review candidate (Phase 4)

**Date:** 15 December 2026 (IST). **Status:** Complete for drafting, formatting and review PDF preparation (E10-066–080). Application implementation remains the corrected `57fcd65` baseline; report source review used the documentation-only descendant `73524fe`. No new application tests, source changes or requirement amendments were performed in Phase 4. Formal report review and approval remain Phase 6/7 gates.

#### 8.12.1 Report development and acceptance record

| Action | Working document (private, editable Word) | Outcome | Total pages at action |
| --- | --- | --- | ---: |
| P4.01 | `EduAnalytics_Mini_Project_Report_Draft.docx` | HOD-template front matter, three student entries and unsigned certificate/declaration; working chapter outline | 9 |
| P4.02 | `EduAnalytics_Mini_Project_Report_Chapter_1.docx` | Introduction, problem, objectives, scope, users, significance and organization | 12 |
| P4.03 | `EduAnalytics_Mini_Project_Report_Chapter_2.docx` | Literature and project gap, seven initial references | 16 |
| P4.04 | `EduAnalytics_Mini_Project_Report_Chapters_3_and_4.docx` | Requirements, architecture, all 11 diagrams, complete 51-field dictionary | 35 |
| P4.05 | `EduAnalytics_Mini_Project_Report_Chapter_5.docx` | Actual implementation methodology, descriptive statistics and deployment | 42 |
| P4.06 | `EduAnalytics_Mini_Project_Report_Chapter_6.docx` | QA methodology, representative tests, defects and limitations | 47 |
| P4.07 | `EduAnalytics_Mini_Project_Report_Chapter_7.docx` | Verified outputs, 14 selected authentic screenshots, comparisons and filter/export results | 57 |
| P4.08 | `EduAnalytics_Mini_Project_Report_Complete_Content.docx` | Abstract, acknowledgement, conclusion/future work, abbreviations and consolidated references | 59 |
| P4.09 | `EduAnalytics_Mini_Project_Report_Formatted.docx` | Linked contents/figure/table lists, captions, cross-references and verified pagination | 59 |
| P4.10 | Same formatted DOCX and corresponding review PDF | Export and review, final file verification | 59 each |

Intermediate page counts and layout comparisons are recorded drafting evidence, not fresh reproduction of each historical render during this update. The representative explicitly accepted P4.01–P4.09 through successive instructions and requested the P4.10 export and closure update. This establishes working-draft acceptance, not formal approval by all team members, Guide, HOD or other signatories. Preserve the original template and intermediate versions privately as needed; no academic file publication requested.

#### 8.12.2 Content, figures and results traceability

- Chapter 1: frozen MVP scope and descriptive analytics, not predictive accuracy or proven improvements in student outcomes. Chapter 2: the original synopsis literature plus Schwendimann et al., Matcha et al. and Paulsen/Lindsay dashboard research; UCI dataset attribution and MoodleDocs retained. Some sources were reviewed using abstracts/bibliographic records; final citation verification remains P6.05.
- Chapter 3: all 15 Must functional requirements and five non-functional requirement categories, hardware/software and feasibility discussion; no invented measured minimum hardware specification. Chapter 4: all six implemented tables, 51 columns, six primary keys, four declared foreign keys, dictionary details and 11 authentic diagram exports. Figure 4.1 architecture, 4.2 use case, 4.3 context DFD, 4.4 import DFD, 4.5 analytics/export DFD, 4.6 ER, 4.7 import pipeline, 4.8 analytics pipeline, 4.9 authentication, 4.10 account management, 4.11 academic workflow. All 11 PNGs retrieved during P4.04; Page 3 export spelling observed corrected; retained architecture/context representation limitations remain for P6.01.
- Chapter 5: data provenance and field mapping, authentication/roles, import and temporary preview, transaction commit/rollback, analysis preparation, inclusive numeric grade filtering and independent CSV export. The source uses population standard deviation (`ddof=0`), linear-interpolated quartiles and paired correlation safeguards. Dataset quality is calculated before filtering; do not confuse full-dataset counts with filtered results. Preserve UCI category-code, absence-unit and configured G1/G2 limitations. The older source-statistics entries and actual population convention must be reconciled to the displayed precision at P6.02; do not label the population statistic as sample standard deviation.
- Chapter 6: historical Sprint 9 QA and December 181-test regression, representative functional checks and accepted development-only security limitations. No new run. Proposed QA-003 is a representative-accepted display limitation, not a fixed defect or mandated code change. Original synthetic CSV remains unavailable in reviewed archive; optional-value averages were not directly observed.
- Chapter 7: 14 selected screenshots (Figures 7.1–7.14) from the private 46-PNG archive: sign-in, educator Home, valid preview, invalid/excluded-row preview, Mathematics and Portuguese overviews, grade/assessment comparison, study-time/absence groups, detailed statistics, combined filters, two-record dashboard and actual CSV view, zero-match dashboard and synthetic quality counts. Figures are illustrative evidence of the recorded scenarios, not exhaustive validation. Mathematics 395 and Portuguese 649 records (1,044 subject records, not unique people), G3 means 10.42 and 11.91 out of 20; good/high counts 131 and 276. Combined Portuguese filter yielded two rows, mean 11.50, exact six CSV headers and 12 matching field values (Section 8.11). Do not claim causality, verified historical absence days, zero-defect operation or measured educational benefit.
- Remaining sections: abstract, acknowledgement, conclusion and future enhancement, 32 abbreviations and 16 references. The final four added technical sources are official Flask, pandas, Plotly.js and SQLite documentation. Future report formats, integrations, automated backups and predictive analytics are proposals only. Conventional acknowledgement wording and provisional author–year citation style await team/college review.

#### 8.12.3 Final format and navigation

| Section | Printed page(s) |
| --- | --- |
| Title page, certificate, declaration | Unnumbered (3 physical pages) |
| Abstract / Acknowledgement | I / II |
| Table of Contents / List of Figures / List of Tables | III / IV / V |
| List of Abbreviations | VI |
| Chapter 1 — Introduction | 1–3 |
| Chapter 2 — Literature Review | 4–6 |
| Chapter 3 — System Requirements and Analysis | 7–10 |
| Chapter 4 — System Design | 11–25 |
| Chapter 5 — Methodology and Implementation | 26–32 |
| Chapter 6 — Testing and Validation | 33–37 |
| Chapter 7 — Result | 38–47 |
| Conclusion and Future Enhancement | 48 |
| References | 49–50 |

**Format:** A4, Times New Roman, body 12 pt justified with 1.5 spacing; chapter headings 16 pt bold centered, section headings 14 pt bold, numbered captions 11 pt bold centered. These are working template-based decisions, not an independently issued institutional specification. Lists retain editable linked tables, 15 contents entries, 25 figure entries and 21 table entries. Main report page references use updateable Word fields; preliminary Roman references are fixed. If pagination changes, update fields (`Ctrl+A`, `F9` in Word), verify links and re-export/recheck the PDF. The previous layout review recorded all 61 list references reconciled, including 16 in-text references linked. Physical print legibility and any different word-processor rendering remain separate checks.

#### 8.12.4 Review candidate files and verification

Recommended location: `EduAnalytics_Academic/report/` outside the Git repository. Final files were directly reopened for this tracker update; no local team archive or sharing status inferred.

| Private filename | Format | Pages | Size (bytes) | SHA-256 |
| --- | --- | ---: | ---: | --- |
| `EduAnalytics_Mini_Project_Report_Formatted.docx` | Editable master | 59 (recorded render) | 3,708,185 | `f9c1f5d9bd051b5eff0a4c8b010924af29d1f3b5183696ec6e8a42c6567072e2` |
| `EduAnalytics_Mini_Project_Report_Review.pdf` | Review candidate | 59 | 3,643,964 | `693d83158ad65b592bae98df48fa355d71dbdf221a476e0c300e9db527242a9e` |

| Check | Outcome / evidence boundary |
| --- | --- |
| DOCX caption and list inventory | Directly counted 25 figure and 21 table captions, 15/25/21 contents/figure/table data rows and 32 abbreviation entries; 16 reference paragraphs |
| PDF structure | Directly opened 59 A4 pages (595.3 × 841.9 pt), 193 internal links with valid page targets, 83 bookmarks |
| PDF agreement | All 59 extracted page texts and 72-dpi rendered pixel samples exactly equal the saved P4.09 formatting PDF; not a fresh export with Microsoft Word |
| Layout review | Prior P4.09–10 render previews reviewed, no new export defects reported; physical print proof pending |
| Academic/privacy | Unsigned private working candidate; no report or private screenshot publication, college approval, or submission claimed |

**Remaining gates:** P5.01 confirm presentation duration, slide format and team allocation; P6.01–04 verify source/diagrams/statistical claims and acceptance boundaries (retest if required); P6.05 check references, attribution, citation style and applicable AI-use disclosure; P6.06–07 verify official front-matter details, visual/print readability, privacy and report/presentation agreement; P6.08/P7.01 obtain actual team and guide decisions; P7.02 verify final private archive and readiness, including both report versions after any edits. Submission deadline and institutional specifications remain unconfirmed. This report is not an authorized final submission.

**Phase 4 exit decision:** Complete (10/10) for private review-candidate preparation and export, 36/54 actions (66.7%), 4/7 phases (57.1%). Phase 3 delivery verified at `73524fe`; this Phase 4 tracker revision is prepared for local review and commit/push. Next P5.01. No fresh regression, code changes, remote writes or formal academic approval.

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
| 1 — Documentation planning and evidence collection | Complete | 11/11 | 2026-12-13 |
| 2 — System architecture and technical diagrams | Complete | 7/7 | 2026-12-13 |
| 3 — Application screenshots and dataset evidence | Complete | 8/8 | 2026-12-14 |
| 4 — Project report preparation | Complete | 10/10 | 2026-12-15 |
| 5 — Presentation preparation | Pending | 0/5 | Pending |
| 6 — Technical review and quality assurance | Pending | 0/8 | Pending |
| 7 — Final approval and Sprint 11 handover | Pending | 0/5 | Pending |

**Phase completion:** 4/7 (57.1%).  
**Action completion:** 36/54 (66.7%). Phase 1: 11/11 (100%). Phase 2: 7/7 (100%). Phase 3: 8/8 (100%). Phase 4: 10/10 (100%). Remaining: 18 actions. This is an unweighted count of checklist actions, not an effort estimate.  
**Current action:** P5.01 — confirm presentation duration, slide requirements and team speaking allocation. Phases 1–4 complete; Phase 4 tracker commit/push pending. Phase 5 actions remain unchecked.  
**Sprint approval:** Pending.  
**Sprint 10 commit/push reference:** `73524fe5a2215408db1b3e14c7611edd063380ac` — Complete Sprint 10 Phase 3 application screenshots and dataset evidence (14 December 2026; delivery verified 15 December 2026, E10-065). Earlier Phase 2 `6d7d80a` (E10-046), P2.05 `89bb7bc` (E10-041), P2.04 `14de961` (E10-037), P2.01–P2.03 `a480c2a` (E10-033), Phase 1 `57fcd65` (E10-026), dataset delivery `e352e8f` (E10-015). Latest local working-tree state not verified. Phase 4 tracker update prepared, not committed/pushed.  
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
| 2026-12-13 | Verified Git delivery at `e352e8f`, all committed raw/processed mappings and README, and reviewed additional form templates. Closed P1.09 for dataset evidence; progress 9/54; next P1.10 | E10-015 |

| 2026-12-13 | Reconciled acceptance evidence and historical Sprint 9 closure; recorded concrete contract gaps, required acceptance checks and follow-up gates. Closed P1.10 for review, not correction; progress 10/54 | E10-016 |
| 2026-12-13 | Adopted working documentation plan for progression under representative direction; retained shared ownership, private deliverables and later formal approvals. Closed P1.11 for planning and Phase 1 (11/11); overall 11/54; next P2.01 | E10-017 |

| 2026-12-13 | Reopened Phase 1 by team representative direction; retained planning evidence, reset P1.10/P1.11 pending fresh regression and issue dispositions; 9/54 actions | E10-018 |
| 2026-12-13 | Recorded fresh baseline regression at `e352e8f`: 171 passed in 48.40s; no application changes reported. Begin R10-01 contract decision; final regression and Phase 1 closure pending; progress remains 9/54 | E10-019 |
| 2026-12-13 | Recorded team issue decisions, firewall/ACL inspection and accepted limitations, post-correction 24/171 passing tests, corrected Sprint 9 document and isolated validator ten cases passed. Local targeted test and final expanded regression pending; progress 9/54 | E10-020–023 |
| 2026-12-13 | Recorded local expanded regression: 181 passed in 47.71s; all nine issues dispositioned. Closed P1.10/P1.11 and Phase 1 under earlier representative direction; progress 11/54. Four local changes await staging, commit/push and delivery verification. Next P2.01 | E10-024–025 |

| 2026-12-13 | Verified Phase 1 delivery at `57fcd65`, four expected files and corrected documents/tests | E10-026 |
| 2026-12-13 | Inspected actual application architecture at `57fcd65`; completed P2.01 and recorded diagram source inventory. Phase 2 1/7; overall 12/54; next P2.02 | E10-027 |

| 2026-12-13 | Completed P2.02 architecture preparation; recorded original Draw.io/SVG/PNG deliverables, Canva alternatives, modern redesign and pending visual/export checks. Phase 2 2/7; overall 13/54; next P2.03 | E10-028–030 |

| 2026-12-13 | Completed P2.03 after final team-edited Canva Page 4 verification: two core actors, nine use cases, 17 undirected associations and corrected labels. Private export naming recorded; rendered proof/archive remain P2.07. Phase 2 3/7; overall 14/54; next P2.04 | E10-031–032 |

| 2026-12-13 | Verified delivery and local synchronization at `a480c2a`; tracker only, redundant stash safely removed | E10-033 |
| 2026-12-13 | Completed P2.04: source-verified context and focused import/analytics DFDs; seven initial PNGs verified, representative accepted Pages 1 and 5, latest Page 3/6 corrections reviewed. Retained known representation issues and final export/accuracy review under P2.07. Phase 2 4/7; overall 15/54; next P2.05 | E10-034–036 |

| 2026-12-13 | Verified P2.04 Git delivery at `14de961`; tracker only; uploaded base matches committed blob | E10-037 |
| 2026-12-13 | Completed P2.05: verified six models, 51 columns, six PKs, four FKs and unique email; prepared and reopened database dictionary; reviewed team-created editable ER Page 8. Final PNG/archival pending P2.07. Phase 2 5/7; overall 16/54; next P2.06 | E10-038–040 |

| 2026-12-13 | Verified P2.05 delivery at `89bb7bc`; tracker-only commit; exact base blob matched | E10-041 |
| 2026-12-13 | Completed P2.06 with three team-created workflows, avoiding duplication of existing pipelines; Phase 2 6/7, overall 17/54 | E10-042–043 |
| 2026-12-13 | P2.07 collection review: 11 intended diagram pages and existing dictionary, seven earlier valid PNGs; latest export/visual proof/private archive pending | E10-044 |
| 2026-12-13 | Representative confirmed PNGs already exported; P2.07 and Phase 2 closed for working deliverables. Retain Page 3 spelling and accepted diagram limitations, defer independent final file/print/archive checks. Phase 2 7/7; overall 18/54; next P3.01; tracker delivery pending | E10-045 |

| 2026-12-14 | Verified Phase 2 tracker delivery at `6d7d80a` and team local clean/synchronized environment; P3.01 closed on demo-only readiness confirmation; overall 19/54 | E10-046–048 |
| 2026-12-14 | Reconciled UCI provenance, metadata and local zero-blank CSV counts (1,044 records, 6,264 populated values); P3.02 complete, overall 20/54 | E10-049–051 |
| 2026-12-14 | Reviewed seven authentication and four account-management PNGs; reduced capture set accepted, omitted scenarios qualified; P3.03 complete, overall 21/54 | E10-052–053 |
| 2026-12-14 | Reviewed nine dataset-management PNGs including invalid-preview/exclusion selection and imported values; P3.04 complete, overall 22/54 | E10-054–055 |
| 2026-12-14 | Reviewed eight subject dashboard and nine Portuguese filter PNGs; independently checked four filter subsets against committed CSV; P3.05 complete, overall 23/54 | E10-056–057 |
| 2026-12-14 | Read actual two-row filtered export and matched six headers/all 12 values; three screenshots reviewed; P3.06 complete, overall 24/54 | E10-058 |
| 2026-12-14 | Verified representative results, zero-match filter and five-row synthetic optional-data scenario; representative retained existing empty-result labels; six validation PNGs reviewed, limitations recorded; P3.07 complete, overall 25/54 | E10-059–061 |
| 2026-12-14 | Verified complete restricted Drive archive (46 PNGs, 1 CSV), current repository separation and working caption register; P3.08 and Phase 3 complete, overall 26/54; next P4.01; tracker delivery pending | E10-062–064 |

| 2026-12-15 | Verified Phase 3 delivery at `73524fe`; exact LF-normalized base blob matched | E10-065 |
| 2026-12-15 | Created and reviewed unsigned private front matter; drafted Chapter 1; accepted by representative; Phase 4 2/10, overall 28/54 | E10-066–067 |
| 2026-12-15 | Drafted literature review and verified source metadata; representative accepted; overall 29/54 | E10-068 |
| 2026-12-15 | Drafted requirements/design, all 11 PNG diagrams and 51-field dictionary; representative accepted; overall 30/54 | E10-069–070 |
| 2026-12-15 | Drafted methodology and implementation against committed source; representative accepted; overall 31/54 | E10-071 |
| 2026-12-15 | Drafted testing/validation chapter from historical and representative evidence; representative accepted; overall 32/54 | E10-072 |
| 2026-12-15 | Drafted results with 14 selected screenshots, verified subject/filter/export results; representative accepted; overall 33/54 | E10-073 |
| 2026-12-15 | Completed remaining written sections and 16-reference bibliography; representative accepted; overall 34/54 | E10-074–075 |
| 2026-12-15 | Finalized formatting, 61 list entries and pagination; representative accepted; overall 35/54 | E10-076 |
| 2026-12-15 | Exported review PDF; reopened final files, verified exact saved-render agreement and inventory; closed Phase 4 (10/10); overall 36/54, 66.7%; next P5.01; tracker delivery pending | E10-077–080 |

---

**Current status: IN PROGRESS — PHASES 1–3 DELIVERED (11/11, 7/7, 8/8); PHASE 4 COMPLETE (10/10, TRACKER DELIVERY PENDING); 36/54 ACTIONS (66.7%); 181 HISTORICAL LOCAL TESTS PASSED; NEXT P5.01.**
