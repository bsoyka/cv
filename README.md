# My curriculum vitae

This repository holds the source for my curriculum vitae (CV) document. You can
see the live version at [bsoyka.me/cv.pdf](https://bsoyka.me/cv.pdf).

I intend for this to be a very living and comprehensive document, with frequent
updates to reflect what I'm up to in the world. It is not a trimmed, one-page
resume, but rather a broader list of the things I've spent my time on.

[![GitHub last commit](https://img.shields.io/github/last-commit/bsoyka/cv)](https://github.com/bsoyka/cv/commits/main/)
[![GitHub commit activity](https://img.shields.io/github/commit-activity/m/bsoyka/cv)](https://github.com/bsoyka/cv/commits/main/)

## How it works
Every time I push changes to this repo, the following occurs automatically
through GitHub Actions:
1. [RenderCV](https://docs.rendercv.com/) compiles
   [the source YAML file](Ben_Soyka_CV.yaml) to a PDF, in the main color from
   [my brand](https://assets.bensoyka.com/brand.json).
2. The new PDF is pushed to
   [my brand repository](https://gh.bsoyka.me/bsoyka).
3. That repository syncs its assets to Amazon S3, and CloudFront serves the new
   CV document worldwide.

All of this happens within about a minute, enabling me to quickly publish
changes to this document with minimal effort.

When my brand's colors change, my brand repository rebuilds the CV by itself.

## Tooling reference

The only prerequisite for working on this project is
[mise-en-place](https://mise.jdx.dev/). mise will automatically use
[uv](https://docs.astral.sh/uv/) to install Python 3.14, RenderCV, and any other
dependencies, creating a virtual environment for the project.

To build the CV document, run `mise build`. This will output a
[Typst](https://typst.app/) source document and its resulting PDF file, both
within a directory called `rendercv_output/`.

```mermaid
flowchart LR
  subgraph cv["bsoyka/cv"]
    YAML@{ shape: doc, label: "YAML Source" }

    subgraph actions["GitHub Actions, on push"]
        Mise["mise-en-place"]
        Uv["uv"]
        Python
        RenderCV@{ shape: process }
        Compiled@{ shape: docs, label: "Compiled Typst file and resulting PDF document" }
        Push@{ shape: process, label: "git commit and push" }
    end
  end

  subgraph brand["bsoyka/bsoyka"]
    PDF@{ shape: doc, label: "Published copy of PDF" }
  end

  YAML --> RenderCV
  RenderCV --> Compiled
  Compiled --> Push
  Push --> PDF

  Mise -->|Install| Uv
  Uv -->|Install| Python
  Uv -->|Install| RenderCV
  Python --> RenderCV
```

To watch the source file for changes and continuously build the output, run
`mise build --watch`.
