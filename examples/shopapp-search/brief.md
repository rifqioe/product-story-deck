# ShopApp Smart Search: product brief (fictional)

This brief is made up for the product-story-deck example. ShopApp, Atlas and every number below are fictional.
The deck takes every fact from this page, so its numbers have a source like they would in a real deck.

## Product

ShopApp is a mobile app where customers buy mobile data packages and get help.
Smart Search is its new search bar: customers type what they want in their own words ("cheap night data for streaming"),
with typos, and get the right packages plus help articles on one screen.

## Where we started (before)

- The old search matched letters, not meaning. "cheep nite data" returned nothing.
- 38% of searches ended with no results (Q1 2026, in-app tracking).
- Customers who got no results opened chat or called care instead: about 2,100 contacts a week.

## How it works

The request path follows the Shop Search HLD v3 (see the architecture-to-simple-flow example spec):
ShopApp -> Kong Gateway (WAF, OAuth2) -> Atlas search engine (spelling fix, cache) -> Gemini Flash query understanding
(intent, embedding) -> short or long query routing -> OpenSearch keyword + meaning search (BM25, k-NN) -> Ranker
(RRF, learning to rank) -> good-enough check -> results. A cached query skips the LLM. A low score rephrases once.

## Impact so far (pilot, 6 weeks, 20% of users)

- Searches with no results: 38% -> 9% (-29 points).
- Package purchases that started from search: 41,200 -> 58,900 a month (+43%).
- Help: 1 in 4 help searches now ends on an article, not in chat.
- Hand-offs to chat from search: about 1,400 a day, with the query already filled in.

All figures are indicative, from in-app tracking during the pilot (fictional).

## Next (not live)

- Voice search: say the request instead of typing it.
- Search that remembers: suggestions from the packages a customer bought before.

## Roadmap

- App: live for 20% of users, 100% next quarter.
- Web shop: next, same engine.
- Chat assistant: next, uses the same understanding step.

## Audience and format (decided, nobody to ask)

- Audience: leadership deciding on the full rollout.
- 8 slides, English slides and English speaker notes.
- One device flow: the search journey, on a phone.
