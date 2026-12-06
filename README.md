# The Last Seat | SQL & JavaScript

Volunteering at Turn Up for College with NABA UNC Charlotte got me thinking about what it takes to get students to an event in the first place. For this project, I gave myself a hypothetical $600 outreach budget and asked where that money would do the most good if turnout was uncertain.

## Try the simulator

[Open The Last Seat](https://tgallo11-hash.github.io/the-last-seat/) or open `index.html` in your browser. Leave the budget at $600 and switch the planning goal from **Maximize expected turnout** to **Protect worst-case turnout**.

Both plans spend $600. The first gives you about 20 more expected attendees across the three scenarios. The second gets you 92 students in the lowest-turnout scenario, compared with 67 under the first plan. I'd lean toward the second if I wanted a plan that held up in heavy rain.

You can also adjust the budget, require transportation support for two schools, or export the selected plan as a CSV.

## How the numbers work

The JavaScript checks all 1,024 combinations of ten outreach options. It skips any plan that goes over budget or falls short of the transportation requirement, then ranks the remaining plans using the goal you selected. I included `allocation.sql` so you can run the same comparison separately in SQLite.

The schools, costs, and turnout estimates are fictional. If I were planning a real event, I'd want to track RSVPs, actual check-ins, and transportation use before treating these estimates as a basis for spending.
