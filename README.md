# Ruby from Basics to Project Practice - Code Listings

## 📖 Buy the Book · 购买本书

This repository is the companion code for the book. All editions & purchase links: **[https://author.xiangru.uk/books/ruby](https://author.xiangru.uk/books/ruby)**

- Kindle（繁體中文）: https://www.amazon.com/dp/B0H6BYXJXB

English | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | [Español](README.es.md)

## About This Book

This is a hands-on Ruby and Rails introductory book for readers with zero programming background. It follows the proven two-stage structure of *Python Crash Course* — "language fundamentals + progressive projects" — and its subtitle is "Language Fundamentals × 7 Progressive Projects." It takes you from your first line of code to independently building usable command-line tools, data-management scripts, and web applications, leaving you with a portfolio you can put straight on your resume.

The book is based on the Ruby 3.3+ / Ruby 4.0 version baseline, aligned with the direction officially promoted by Ruby. Part 1 (Chapters 1-20) covers the language fundamentals systematically: setting up the development environment, variables and constants, strings, arrays and hashes, control flow, methods and closures, regular expressions, file operations and IO, error handling, classes and objects, modules and Mixin, metaprogramming, unit testing, and Gem management. Part 2 (Chapters 21-40) puts those fundamentals to work through seven complete projects of progressive complexity: Todo CLI → number-guessing game → contact manager → Sinatra blog → Rails social app → e-commerce API → Alibaba Cloud deployment, covering the full chain from command-line tools to web applications and on to cloud deployment.

This book is for beginners with no programming background who want Ruby as their first language; developers with a background in Python, JavaScript, Java, or similar languages who want to get up to speed with Ruby/Rails quickly; learners who want to move into web development but don't know where to start; and enthusiasts interested in Ruby's clean syntax and metaprogramming.

## What Makes This Book Different

**First, up-to-date versions and a complete system.** The book is pinned to the Ruby 3.3+ / Ruby 4.0 baseline and covers the full knowledge map from basic syntax to web development and metaprogramming — it does not stop at outdated versions.

**Second, driven by progressive projects.** The seven progressive projects move from command-line tools to web applications to cloud deployment, with difficulty rising step by step and a steady payoff of accomplishment; what you take away is a portfolio you can put straight on your resume — no more "learn it and forget it."

**Third, driven by a decision framework.** Symbol vs String, include vs extend, blocks vs Proc — the book teaches not just syntax but the engineering rationale behind each choice, so readers can make sound judgments in real projects.

**Fourth, code as documentation.** Every code file corresponds to an explicitly numbered "代码清单 N-M" (Listing N-M) in the book; file names include the chapter number and a content summary, so you can trace back to the context directly in the matching chapter — readability over showmanship.

## Case Repositories

| Repository | Description |
| :--- | :--- |
| [ruby-book](https://github.com/zcqiand/ruby-book) @ v1.0.0-20261002 | Code listing repository for the whole book, based on Ruby 3.3+ / Ruby 4.0, covering the language fundamentals and the seven progressive projects (Todo CLI → number-guessing game → contact manager → Sinatra blog → Rails social app → e-commerce API → Alibaba Cloud deployment); each listing is a standalone runnable script |

> The companion code repository is named according to the "代码清单 N-M" (Listing N-M) convention, with a frozen tag; after cloning, you can run and verify each listing one by one.

## About the Code Listings

All code listings in the book are collected in this directory, corresponding to the "代码清单 N-M" (Listing N-M) caption blocks in the manuscript.

### Environment

```bash
# Requirements: Ruby 3.3+ (the book's version baseline is Ruby 3.3+ / Ruby 4.0)
ruby --version
# Run a single listing file: each listing is a standalone Ruby script that can be executed directly after cloning this repository
ruby src/代码清单2-1_*.rb
# The project chapters (Chapters 21-40) depend on third-party Gems; enter the corresponding project directory and install dependencies first
bundle install
```

### Directory Structure

```
src/
├── 代码清单1-* … 代码清单40-*   # Chapters 1-40, 496 listing files in total (named 「代码清单N-M_ 描述.扩展名」, i.e. ListingN-M_description.ext)
└── extracted_code_manifest.json   # Index of all listings (title/lang/chapter_file/line/extracted_file/source)
```
