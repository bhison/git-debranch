# git-debranch

Interactive command line tool for deleting multiple Git branches with a beautiful terminal interface.

## Features

- 🎯 **Interactive Selection**: Use arrow keys and spacebar to select branches
- 🛡️ **Safe by Default**: Current branch is automatically disabled
- ✅ **Confirmation**: Type 'yes' to confirm before deletion
- 🎨 **Clean Interface**: Clear, intuitive terminal UI
- ⚡ **Fast**: No dependencies, pure Node.js

## Installation

### Global Installation (Recommended)

```bash
npm install -g git-debranch
```

### Alternative Installation

```bash
npm install -g @yourusername/git-debranch
```

## Usage

Navigate to any Git repository and run:

```bash
debranch
```

Or use the full name:

```bash
git-debranch
```

## Interactive Controls

- **↑/↓ arrows**: Navigate through branches
- **Space**: Select/deselect branch
- **Enter**: Confirm deletion
- **Ctrl+C**: Exit without changes

## Example

```bash
$ debranch

Select branches to delete (space to select, enter to confirm):

> [ ] feature/user-authentication
  [x] feature/payment-integration
  [ ] bugfix/login-issue
  [ ] hotfix/security-patch
  [ ] (current) main

Are you sure you want to delete the following branches?
  feature/payment-integration
Type 'yes' to confirm: yes

Selected branches deleted successfully.
```

## Requirements

- Node.js 12.0.0 or higher
- Git repository

## License

MIT
