;; ScholarHive STX - Academic Research Collaboration Platform
;; Coordinate research projects and track contribution credits

;; Error codes
(define-constant ERR-ACCESS-DENIED (err u500))
(define-constant ERR-PROJECT-NOT-FOUND (err u501))
(define-constant ERR-INVALID-CONTRIBUTION (err u502))
(define-constant ERR-NOT-COLLABORATOR (err u503))

;; Data variables
(define-data-var project-counter uint u0)

;; Data maps
(define-map research-projects
  { project-id: uint }
  {
    topic: (string-ascii 50),
    lead-researcher: principal,
    ongoing: bool
  }
)

(define-map collaborators
  { project-id: uint, researcher: principal }
  { active: bool }
)

(define-map contribution-scores
  { project-id: uint, researcher: principal }
  { score: int }
)

;; Initialize research project
(define-public (initialize-project (topic (string-ascii 50)))
  (let
    (
      (project-id (+ (var-get project-counter) u1))
    )
    (map-set research-projects
      { project-id: project-id }
      {
        topic: topic,
        lead-researcher: tx-sender,
        ongoing: true
      }
    )
    (map-set collaborators
      { project-id: project-id, researcher: tx-sender }
      { active: true }
    )
    (map-set contribution-scores
      { project-id: project-id, researcher: tx-sender }
      { score: 0 }
    )
    (var-set project-counter project-id)
    (ok project-id)
  )
)

;; Add researcher to project
(define-public (enlist-researcher (project-id uint) (scholar principal))
  (let
    (
      (project (unwrap! (map-get? research-projects { project-id: project-id }) ERR-PROJECT-NOT-FOUND))
    )
    (asserts! (is-eq tx-sender (get lead-researcher project)) ERR-ACCESS-DENIED)
    
    (map-set collaborators
      { project-id: project-id, researcher: scholar }
      { active: true }
    )
    (map-set contribution-scores
      { project-id: project-id, researcher: scholar }
      { score: 0 }
    )
    (ok true)
  )
)

;; Record research contribution
(define-public (log-contribution (project-id uint) (contribution-value uint) (collaborator principal))
  (let
    (
      (contributor tx-sender)
      (split-value (/ contribution-value u2))
      (project (unwrap! (map-get? research-projects { project-id: project-id }) ERR-PROJECT-NOT-FOUND))
      (contributor-score (default-to 0 (get score (map-get? contribution-scores { project-id: project-id, researcher: contributor }))))
      (collaborator-score (default-to 0 (get score (map-get? contribution-scores { project-id: project-id, researcher: collaborator }))))
    )
    (asserts! (> contribution-value u0) ERR-INVALID-CONTRIBUTION)
    (asserts! (is-some (map-get? collaborators { project-id: project-id, researcher: contributor })) ERR-NOT-COLLABORATOR)
    (asserts! (is-some (map-get? collaborators { project-id: project-id, researcher: collaborator })) ERR-NOT-COLLABORATOR)
    
    (map-set contribution-scores
      { project-id: project-id, researcher: contributor }
      { score: (+ contributor-score (- (to-int contribution-value) (to-int split-value))) }
    )
    (map-set contribution-scores
      { project-id: project-id, researcher: collaborator }
      { score: (- collaborator-score (to-int split-value)) }
    )
    
    (ok true)
  )
)

;; Read-only functions
(define-read-only (lookup-project (project-id uint))
  (map-get? research-projects { project-id: project-id })
)

(define-read-only (lookup-score (project-id uint) (researcher principal))
  (default-to 0 
    (get score (map-get? contribution-scores { project-id: project-id, researcher: researcher }))
  )
)

(define-read-only (lookup-project-counter)
  (var-get project-counter)
)