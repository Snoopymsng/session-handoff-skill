# Example: Session Handoff — Personal Budget Dashboard — 2026-07-01

This is a realistic example of what a completed session handoff looks like.
The project is fictional but realistic. Use this as a reference for what to
expect when you run the skill on your own chat.

---

# Session Handoff — Personal Budget Dashboard — 2026-07-01

## Current Project
Project name: Personal Budget Dashboard
Project type: Web app (frontend)
Website/app/tool involved: React app, Chart.js, local JSON data file
Main platform or tools: VS Code, Node.js, GitHub, Claude

## Main Goal
Build a simple personal budget tracker that shows income, expenses, and
savings by month in a clean dashboard with charts. Must work offline and
save data locally in the browser.

## Original Request
The user asked for help building a budget dashboard from scratch using React
and Chart.js. First priority was the monthly summary view showing totals and
a bar chart comparing income vs expenses by month.

## What Has Been Done
- Scaffolded the React project with Vite
- Created the main `App.jsx` and `BudgetDashboard.jsx` components
- Built the `useBudgetData.js` hook to load and manage budget data from
  localStorage
- Created `data/sample-budget.json` with three months of sample data
- Installed Chart.js and react-chartjs-2
- Built the monthly bar chart component (`MonthlyBarChart.jsx`)
- Monthly totals display working (income, expenses, net savings)
- Basic styling applied using CSS modules

## Current State
- What is working: App loads, reads localStorage, monthly bar chart renders
  correctly for the three sample months
- What is unfinished: Category breakdown (pie chart) — component exists but
  data mapping is broken; export to CSV feature not started; mobile layout
  is unfinished (header overflows on small screens)
- Currently on: `CategoryPieChart.jsx` — the `data.reduce()` call is grouping
  by transaction ID instead of by category name
- Known bug: When localStorage is empty on first load, the app crashes with
  "Cannot read properties of undefined (reading 'map')" — needs a null check
  on line 14 of `useBudgetData.js`

## Important Decisions Made
- Store data in localStorage, not a backend — keeps it simple and offline
- Use Chart.js (not Recharts) — already confirmed, do not switch libraries
- No login or user accounts — single-user tool only
- Sample data stays in JSON, not hardcoded in components
- CSS modules only — no Tailwind or styled-components for this project

## Files, Pages, Folders, URLs, or Systems Touched
- `src/App.jsx`
- `src/components/BudgetDashboard.jsx`
- `src/components/MonthlyBarChart.jsx`
- `src/components/CategoryPieChart.jsx` ← currently broken
- `src/hooks/useBudgetData.js` ← has the null crash bug on line 14
- `src/data/sample-budget.json`
- `package.json`

## Problems, Risks, and Warnings
- `CategoryPieChart.jsx` data mapping is wrong — next session must fix this
  before working on anything else in the category view
- `useBudgetData.js` line 14 crashes on empty localStorage — easy fix but
  must not be forgotten
- CSV export has not been started — estimate 1–2 hours
- Mobile layout needs work after charts are fixed

## Exact Next Steps
1. Fix the null check crash in `useBudgetData.js` line 14 — wrap the map
   in a guard: `if (!data || data.length === 0) return []`
2. Fix `CategoryPieChart.jsx` — change the reduce key from
   `transaction.id` to `transaction.category`
3. Verify the pie chart renders correctly with sample data
4. Start mobile layout fixes (header overflow on small screens)
5. Begin CSV export feature after mobile layout is stable
