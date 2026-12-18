# What is `gh-helper`?

It's a tool that supports `gh` cli. Note that it is expected that this tool is used in GitHub Actions.

## How to install?

1. Clone this repository: `git clone https://github.com/YOCKOW/gh-helper.git`
2. Add `/path/to/repository/gh-helper/bin` to `PATH` environment variable.

### Alternative

- Copy `./bin/gh-helper` into one of your `PATH` directories.

### "Composite Action" Available

Since there is "action.yml" at top of this repository,
you can install gh-helper like:

```yaml
jobs:
  my-test:
    runs-on: ubuntu-latest
    steps:
      - name: Install gh-helper
        uses: YOCKOW/gh-helper@v1
```


## Tools

You can invoke subcommands through `gh-helper`:

```console
gh-helper <subcommand> [options]
```

You can see help messages:

```console
gh-helper --help
gh-helpre <subcommand> --help
```


### `commit-is-verified`

View the boolean value (true or false) which indicates whether or not the commit is verified.

Sample command:

```console
gh-helper commit-is-verified --repo YOCKOW/gh-helper d168f37
```

Output Example: `true`


### `create-verified-commit`

Commit the staged changes and push them to GitHub server which will be verified.
This may be useful for bots to create verified commits without using certificates.
If you can create signed commits using a certificate as usual, this command is not necessary."

Sample command:

```console
gh-helper create-verified-commit --branch my-fancy-branch -m "My Fancy Commit."
```


### `get-owner`

Show owner's name of the repository.

Sample command:

```console
gh-helper get-owner
```

Output Example: `YOCKOW`


### `get-owner-and-repo-name`

Show owner's name and the name of the repository.

Sample command:

```console
gh-helper get-owner-and-repo-name
```

Output Example: `YOCKOW/gh-helper`


### `get-repo-name`

Show the name of the repository.

Sample command:

```console
gh-helper get-repo-name
```

Output Example: `gh-helper`


### `merge-pr`

Merge pull request after all status checks pass.
This may be useful if the repository in question can't enable auto-merge.

Sample command:

```console
gh-helper merge-pr 32
gh-helper merge-pr https://github.com/owner/repo/pull/45 --fail-fast -- --squash
```

### `remote-branch-exists`

View the boolean value which indicates whether or not the specified branch exists on remote.

Sample command:

```console
gh-helper remote-branch-exists "my-fancy-branch"
gh-helper remote-branch-exists --remote "origin" "my-another-fancy-branch" --exit-code
```


### `show-graphql-file-changes`

Show a description of GraphQL 'FileChanges' object for current staged files.

Sample command:

```console
gh-helper show-graphql-file-changes
```


# Requirements

- [Zsh](https://www.zsh.org)
- [`gh` cli](https://cli.github.com)


# License

MIT License.
See "LICENSE.txt" for more information.
