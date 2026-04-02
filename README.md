# ChooseGoose Homebrew

[Homebrew](https://brew.sh) tap for [ChooseGoose](https://github.com/bestie/choosegoose) —
a silly, script-friendly graphical menu program for macOS and Linux devices.

## Install
```sh
brew tap bestie/choosegoose
brew install choosegoose
```

Or in one command:
```sh
brew install bestie/choosegoose/choosegoose
```

## Usage

Given a newline separated list of items on stdin, ChooseGoose will present the user with an interactive menu and output their selection on stdout.

Select a file from the current directory (outputs to stdout)
```bash
$ ls | choosegoose
MY_SELECTED_FILE.md # or whatever you chose
```

Create an arbitrary list of items and capture the selection in a variable:
```sh
choice=$(printf "Duck\nGoose\nMoose" | choosegoose)
echo "You picked: $choice" # You should always choose 'Goose' of course.
```

Select a movie file and play with VLC
```bash
$ ls *.mp4 | choosegoose --hide-file-extensions | xargs vlc --play-and-exit
```

See the [main repo](https://github.com/bestie/choosegoose) for the full list of
flags and options.

## Uninstall
```sh
brew uninstall choosegoose
brew untap bestie/choosegoose
```

## Issues

Problems with the formula or tap? Open an issue here.
Bugs in ChooseGoose itself? Open an issue on the [main repo](https://github.com/yourname/choosegoose/issues).
