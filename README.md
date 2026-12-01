# Advent of Code 2026 – The Helm Challenge

![Helm](https://img.shields.io/badge/Helm-0F1689?style=for-the-badge&logo=helm&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![Go Templates](https://img.shields.io/badge/Go_Templates-00ADD8?style=for-the-badge&logo=go&logoColor=white)

## About

Solving Advent of Code 2026 using Helm as a programming language.

Because deploying Kubernetes applications just wasn't enough.

This project explores the capabilities and limitations of Helm's templating engine by applying it to algorithmic programming challenges.

The primary objective is to develop a deeper practical understanding of Helm, Go Templates, data structures, reusable templates, and software design principles.

## Rules and constraints

- All puzzle calculations are performed using Helm.
- No external programming languages for solving puzzles.
- Prioritize readable and maintainable solutions.
- Refactor and document reusable patterns.

## Progress

| Day | Puzzle                                            | Part 1 | Part 2 |
| --- | ------------------------------------------------- | ------ | ------ |
| 01  | [Dusty Shed](https://adventofcode.com/2026/day/1) | ⭐     | ⭐     |

## Requirements

- Helm
- Git (optional)

## Usage

Run the chart locally:

```bash
helm template day01 ./day01
```

Validate the chart:

```bash
helm lint ./day01
```

The solutions are rendered as Kubernetes ConfigMaps.

## Concepts explored

- Go Template syntax and variable scope
- Dictionaries and lists
- Conditional logic and iteration
- Data manipulation
- Named templates
- Serialization and deserialization
- Input validation and error handling
- DRY and separation of concerns
- Algorithm design

## Puzzle inputs

Puzzle inputs and original puzzle descriptions are intentionally excluded from this repository.

Visit [Advent of Code](https://adventofcode.com/) to obtain your own inputs.

---

_Just because you can do it with Helm doesn't mean you should. But here we are._
