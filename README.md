# The Last Seat | SQL & JavaScript

You have $600 to get more high school students to a college-readiness event. Will you fund the plan that draws the largest expected crowd or the one that holds up best in heavy rain?

## Try it

Open index.html in a browser. Change the planning goal, adjust the budget, or require transport support for two schools. Use **Export decision CSV** to retain the recommendation, scenario totals, and funded actions.

The $600 expected-turnout plan adds 61.1 expected attendees and 24 in the worst scenario. The worst-case plan adds 41.2 expected attendees and 49 in the worst scenario. Both spend the full $600. The expected-turnout plan funds five schools, while the worst-case plan funds three, including two with transport support.

## Audit the result

The JavaScript evaluates all 1,024 subsets from ten school-level actions. It filters out plans that violate the budget or minimum transport rule. The primary planning metric determines the winner. Ties use the other metric, then lower cost, then a deterministic ordering of subsets. The SQLite query independently calculates both recommendations. Run it in any SQLite client or with `sqlite3 -header -column :memory: < allocation.sql`.

The schools, costs, attendance lifts, and scenario probabilities are fictional. The case assumes fixed costs, additive gains from disjoint schools, and sufficient event capacity. A live pilot could use actual attendance counts to test incrementality and calibrate the assumptions.

## Publish on GitHub Pages

Upload index.html, allocation.sql, and README.md to the root of a new public repository. In Settings → Pages, select **Deploy from a branch**, then select **main** and **/ (root)**. Add the resulting GitHub Pages URL as the media link for the project on LinkedIn.

## Résumé bullet

Developed a JavaScript decision simulator and SQLite audit query to compare 1,024 college-outreach funding plans, quantifying expected turnout and worst-case attendance under budget and transport constraints.

## LinkedIn project description

Built an interactive college-outreach simulation to test how a $600 budget could improve attendance when weather and scheduling are uncertain.

- Compared 1,024 funding combinations across three simulated turnout scenarios.
- Quantified the trade-off between maximizing expected attendance and improving turnout in the worst scenario.
- Developed a JavaScript dashboard with CSV export and an independent SQLite query to audit recommendations.

## Interview walkthrough

Use the $600 default case first. Explain the objective switch and why rain changes the value of transport support. Then set the budget below $300 and enable the two-school transport rule. Show how the app reports an infeasible plan. End by explaining what attendance and cost data you would collect to validate the assumptions.
