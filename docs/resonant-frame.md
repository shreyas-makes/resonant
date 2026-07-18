---
shaping: true
---

# Resonant — Demo frame

## Source

> Build an IOS app with SwiftUI, App Intents, and Simulator.
>
> this is the product spec: use shaping to slice into demoable slices.. I have roughly 5 hours to demo, and need to plan the next steps..

> I am aiming for a Codex hackathon demo in another 4 and a half hours

> Yeah, this should not use Catalyst, but use SwitftUI please, the catalyst info is wrong

> why iphone? meant to show this on mac, i can use ipad instead then. i want to not just stop at copying the aesthetic, want this to be a skill which I can load for a project.. so it is easier to demo..

> yeah, this could be the final slice?
>
> i meant the new slice..

> why name the skill as "quiet archive", that's one of the aesthetics created, but the app can help you create various aesthetics, with the skill, the user can pick which aesthetic, and then load that.. tht's the goal

> this info for the skill is fetched from the app every time the skill is invoked.

## Problem

The full Resonant vision spans capture, observation, annotation, search, composition, compilation, storage, CLI, and agent integration. Building those layers horizontally would leave no coherent demonstration in the available 4½ hours. Stopping at copied guidance would also leave the central claim unproven: the compiled taste must become something an agent can actually use in a project. The earlier iPhone and Catalyst directions are stale for this Mac demo.

## Outcome

A native macOS SwiftUI app demonstrates one complete, polished chain from curated evidence and human judgement to structured compiled guidance. A thin repo-local Resonant skill fetches the named aesthetic from the app-managed local catalog every time it is invoked, proving Codex can use the latest guidance in a project without copying the aesthetic into that project. One App Intent also exposes compilation outside the app.
