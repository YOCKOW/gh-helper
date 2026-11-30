# What is `gh-helper`?

It's a tool that supports `gh` cli. Note that it is expected that this tool is used in GitHub Actions.

## How to install?

1. Clone this repository: `git clone https://github.com/YOCKOW/gh-helper.git`
2. Add `/path/to/repository/gh-helper/bin` to `PATH` environment variable.

### Alternative

- Copy `./bin/gh-helper` into one of your `PATH` directories.


## Tools

You can invoke subcommands through `gh-helper`:

```console
gh-helper <subcommand> [options]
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



# Requirements

- [Zsh](https://www.zsh.org)
- [`gh` cli](https://cli.github.com)


# License

MIT License.
See "LICENSE.txt" for more information.
