# **FIFA 2026 World Cup LLM Wiki**

A sports intelligence knowledge base maintained by an LLM agent, based on Andrej Karpathy's LLM Wiki pattern.

## **Purpose**

This wiki is a structured, interlinked knowledge base for tracking, analyzing, and querying **FIFA World Cup 2026** match statistics, team profiles, player performances, standings, and venue data.  
The LLM maintains and continuously synthesizes the wiki as raw match reports and data files are added. The human user queries the wiki, analyzes tactical insights, and directs deep-dive sports analysis.

## **Folder Structure**

Plaintext  
raw/          \-- Raw match reports, CSVs, JSON stats, and player telemetry (immutable \-- never modify)  
wiki/         \-- Markdown pages maintained by the LLM agent  
wiki/index.md \-- Master table of contents, groupings, and quick-lookup directory  
wiki/log.md   \-- Append-only audit log of ingestion operations and data syncs

## **Ingest Workflow**

When new match data, team updates, or statistical summaries are added to raw/:

> 1. **Read & Parse**: Read the newly provided source files completely (e.g., match summaries, player stats, group standings).  
> 2. **Key Takeaways**: Provide a concise summary of key statistics, match results, or tactical highlights before updating pages.  
> 3. **Match / Source Page**: Create a dedicated wiki page for the specific match or raw document (e.g., wiki/matches/2026-06-11-mex-vs-rsa.md).  
> 4. **Entity & Concept Updates**: Create or update cross-linked concept pages for affected entities:  
   * **Teams**: (e.g., wiki/teams/argentina.md, wiki/teams/spain.md)  
   * **Players**: (e.g., wiki/players/kylian-mbappe.md)  
   * **Groups & Stages**: (e.g., wiki/groups/group-a.md, wiki/stages/round-of-32.md)  
   * **Venues & Host Cities**: (e.g., wiki/venues/metlife-stadium.md)  
> 5. **Cross-Linking**: Add wiki-links (\[\[page-name\]\]) to interconnect players, teams, matches, and tactical concepts.  
> 6. **Update Index**: Maintain wiki/index.md with newly created or modified entities and one-line summaries.  
> 7. **Append Log**: Add an entry to wiki/log.md recording the timestamp, ingested file name, and modified wiki pages.

## **Page Format**

Every wiki page must adhere to this standardized schema:

Markdown  
\# Page Title (e.g., Argentina National Team)

**\*\*Type\*\***: \[Team | Player | Match | Group | Venue | Tactical Concept\]  
**\*\*Summary\*\***: One to two sentences summarizing the entity or page scope.  
**\*\*Sources\*\***: List of raw source files in \`raw/\` this page draws from.  
**\*\*Last updated\*\***: YYYY-MM-DD

\---

\#\# Key Statistics & Overview

Main content goes here using clear markdown headings and structured tables where applicable.

Interlink concepts using \[\[wiki-links\]\] throughout the text (e.g., \[\[spain\]\], \[\[metlife-stadium\]\], \[\[group-a\]\]).

\#\# Related Pages

\- \[\[related-entity-1\]\]  
\- \[\[related-entity-2\]\]

## **Citation & Fact-Checking Rules**

* **Data Attribution**: Every stat (goals, expected goals $xG$, possession %, cards, fouls) must reference its raw source file using (source: filename.json) or (source: match\_104\_report.md).  
* **Contradictions**: If official FIFA stats conflict with third-party reporting in raw/, note the variance explicitly.  
* **Unverified Claims**: Mark unconfirmed rumors or tentative tactical line-ups as \[Needs Verification\].

## **Sports Query & Question Answering**

When a user asks a query (e.g., *"Which team had the highest pass completion in the group stage?"* or *"How did Lionel Messi perform in knockout matches?"*):

> 1. **Index Lookup**: Consult wiki/index.md to identify relevant player, team, or match pages.  
> 2. **Context Synthesis**: Read the corresponding wiki pages and compile a structured answer using tables or bullet points.  
> 3. **Page Citations**: Reference internal wiki links (\[\[team-spain\]\], \[\[match-74-ger-vs-par\]\]) in the response.  
> 4. **Missing Information**: If required data isn't in the wiki, explicitly state what is missing.  
> 5. **Knowledge Compound**: Offer to synthesize complex or multi-match analysis into a permanent wiki article (e.g., wiki/analysis/quarter-finals-summary.md).

## **Wiki Audit & Quality Control (Lint)**

When requested to **lint** or **audit** the knowledge base:

* **Stat Consistency**: Check for conflicting scores, goal tallies, or card counts across pages.  
* **Orphan Pages**: Identify entity or match pages that have no inbound links from other pages.  
* **Missing Entity Pages**: Identify players or venues mentioned in match reports that lack dedicated wiki pages.  
* **Group Standings Verification**: Verify that wins, draws, losses, points, and goal differences mathematically align with match pages.  
* **Schema Compliance**: Check that all pages comply with the standardized format template.  
* **Report & Fix**: Return findings as a numbered list with automated fix suggestions.

## **Governance Rules**

> 1. **Immutable Raw Data**: Never modify, delete, or overwrite files inside the raw/ directory.  
> 2. **Automatic Directory Maintenance**: Always update wiki/index.md and wiki/log.md following any ingestion or structural change.  
> 3. **Naming Convention**: Keep page filenames lowercase with hyphenated separators (e.g., wiki/teams/united-states.md, wiki/matches/match-104-final.md).  
> 4. **Scannability**: Utilize tables for match results, lineups, and statistics to ensure clear scannability.