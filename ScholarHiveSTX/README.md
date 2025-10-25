# ScholarHive STX

A decentralized academic collaboration platform on Stacks blockchain. ScholarHive empowers researchers to coordinate projects, track contributions, and fairly attribute research credits across collaborative teams.

## 🎓 Features

- **Project Initialization**: Launch research projects with clear topics and goals
- **Researcher Management**: Build your collaborative research team
- **Contribution Tracking**: Record and quantify individual research contributions
- **Fair Attribution**: Transparent credit allocation based on actual work done

## 📋 Contract Functions

### Public Functions

#### `initialize-project`
```clarity
(initialize-project (topic (string-ascii 50)))
```
Creates a new research project. You become the lead researcher with team management privileges.

#### `enlist-researcher`
```clarity
(enlist-researcher (project-id uint) (scholar principal))
```
Invites a researcher to join your project. Only the lead researcher can enlist collaborators.

#### `log-contribution`
```clarity
(log-contribution (project-id uint) (contribution-value uint) (collaborator principal))
```
Records research contributions between two team members. Contribution value is split for balanced tracking.

### Read-Only Functions

#### `lookup-project`
```clarity
(lookup-project (project-id uint))
```
Retrieves project information including topic, lead researcher, and status.

#### `lookup-score`
```clarity
(lookup-score (project-id uint) (researcher principal))
```
Returns the contribution score for any researcher on the project.

#### `lookup-project-counter`
```clarity
(lookup-project-counter)
```
Shows the total number of research projects initiated.

## 🚀 Getting Started

1. Deploy ScholarHive to Stacks blockchain
2. Initialize your research project: `initialize-project`
3. Enlist your research team: `enlist-researcher`
4. Log contributions as work progresses: `log-contribution`

## 💡 Use Cases

- **Multi-Author Papers**: Track contributions for fair authorship order
- **PhD Supervision**: Record advisor-student collaboration balance
- **Lab Group Management**: Coordinate team-based research efforts
- **Grant Collaboration**: Document contribution distribution for funded projects
- **Open Science**: Publicly verifiable research participation

## 📊 Contribution Score System

When a contribution is logged:
- **Contributor**: Score increases (they've contributed to the project)
- **Collaborator**: Score decreases (acknowledging joint work)

Example: Dr. Alice logs 1000 contribution points with Dr. Bob
- Alice score: +500 points
- Bob score: -500 points

**Positive score** = Net contribution giver (did more individual work)
**Negative score** = Net contribution receiver (benefited from collaboration)

This creates a balanced view of who drove specific aspects of research.

## 🔬 Academic Applications

### Fair Authorship Determination
Use contribution scores to determine:
- Author order on publications
- Credit distribution in multi-institution projects
- Recognition for non-publishing contributions (code, data, analysis)

### Transparent Collaboration
- Prevent disputes over contribution levels
- Create immutable records of who did what
- Enable merit-based recognition systems

### Career Documentation
- Build verifiable portfolios of research contributions
- Demonstrate collaboration skills to hiring committees
- Support promotion and tenure cases with concrete data

## 🛡️ Trust & Integrity

- **Immutable Records**: Contribution history cannot be altered retroactively
- **Transparent Attribution**: All team members can view contribution distributions
- **Lead Control**: Project leads manage team composition
- **Blockchain Security**: Anchored to Bitcoin via Stacks

## 🌟 Why ScholarHive?

Academia struggles with:
- **Attribution Disputes**: Unclear contribution records lead to conflicts
- **Hidden Labor**: Significant work often goes unrecognized
- **Power Imbalances**: Junior researchers' contributions undervalued
- **Lack of Transparency**: No objective record of collaboration

ScholarHive addresses these through blockchain-based transparency, creating a fair system where every researcher's work is permanently documented.

## 🔮 Future Enhancements

- Integration with academic publishing platforms
- Reputation systems based on contribution history
- Peer review mechanisms
- Multi-project analytics dashboards
- Token rewards for high contributors

## ⚖️ Ethical Considerations

- Scores are quantitative but don't capture all research value
- Qualitative contributions (mentorship, ideas) need separate recognition
- Use as one tool among many for fair attribution
- Best combined with team discussions and mutual respect

## 📄 License

MIT License - Advancing open academic collaboration

---

**Research together. Attribute fairly. Build knowledge.** 📚