# lianza.org

Static site built with [Hugo](https://gohugo.io/) (0.173.1 or newer). See `CLAUDE.md` for more detail.

#### Setup
Install Hugo (`brew install hugo`, or a [release binary](https://github.com/gohugoio/hugo/releases) on Linux), then:

    git submodule update --init

#### Running
    hugo server -D

#### Adding a project
    hugo new projects/my-project

#### Publishing
    ./commit-gh-pages-files.sh
    git push origin gh-pages
