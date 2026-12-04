# Contributing Guidelines

I would love to have you contribute to this package! Please read the
headings below and make sure that you adhere to these guidelines if you
do decide to lend your creativity to this effort.

## Declare Your AI Use

As stated in this repository’s README, I use AI for specific,
clearly-defined tasks in this repository. If you use AI tools to help
your contribution, say so *explicitly* in your issue or pull request and
include the model you used. You are responsible for reviewing, testing,
and understanding everything that you submit.

## GitHub Issues

If you have an idea for a function, open a GitHub issue and tell me
about it! Be sure to include as much detail about what the function does
(and the limits of its power) as possible. I’ll read through your issue
and comment on it with any follow-up questions/comments I have.

## Pull Requests

If you have an actual script for your function, feel free to open a pull
request from your fork of this repository. A companion GitHub issue
would be a nice addition to this so please also make an issue, even if
you already have code that is ready for a pull request.

If you commit your function into the `R/` folder, you *must* run
`devtools::document()` and `devtools::check()` and resolve any flags
that either of those raise.

If that feels like a lot, commit your work into the `dev/` folder
instead. I can then handle the migration of the new tool(s) into the
package build.

## Contribution Credit

In return for your contribution to this package, I’ll give you the
following modes of credit:

1.  Add you as a contributor/author in the `DESCRIPTION` of the package
    with a link to one professional website of your choosing
2.  Add your name to the function description text (that will show up
    when people consult the help file)
3.  Add your name to the top-level README with a list of the function(s)
    that you contributed

## Style Guide

I can edit your work to make the style consistent with the rest of the
package. However, if you feel so moved to do that yourself, use the
following guidelines:

- Namespace all functions (except base R)
- Put object names in snake case (lowercase, separated by underscores)
- Comment major ‘chunks’ of code, even within a function body
- Use one script per function
- If the function prints a message:
  - Use [`message()`](https://rdrr.io/r/base/message.html), *not*
    [`print()`](https://rdrr.io/r/base/print.html)
  - Add a `quiet` parameter to the function that accepts a logical
    (defaults to `FALSE`) and silences the message when `TRUE`
