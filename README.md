# Goose AI Attribution Setup

This repository contains shell configuration and setup scripts to enable proper AI attribution for commits made with Goose assistance.

## 🤖 What This Does

- Adds environment variables to detect Goose AI sessions
- Provides convenient commit functions with automatic AI attribution
- Ensures consistent attribution format for the aittributor pilot
- Works across all repositories and git workflows

## 🚀 Quick Setup (30 seconds)

### Option 1: One-Command Setup
```bash
curl -fsSL https://raw.githubusercontent.com/squareup/goose-attribution-setup/main/setup.sh | bash
```

### Option 2: Manual Setup
```bash
# 1. Clone this repo
git clone https://github.com/squareup/goose-attribution-setup.git
cd goose-attribution-setup

# 2. Run setup script
./setup.sh

# 3. Reload your shell
source ~/.zshrc  # or ~/.bashrc
```

## 📝 Usage

### New Commit Functions
```bash
# Instead of: git commit -m "Your message"
gc-goose "Your commit message"

# Instead of: git commit --amend -m "Your message"  
gca-goose "Your amended message"

# Full function names also work
goose-commit "Your commit message"
goose-commit-amend "Your amended message"
```

### Automatic Attribution
All commits made with these functions will automatically include:
```
Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true
```

### Environment Variables Set
```bash
GOOSE_AI_ASSISTANT=true
AI_ASSISTANT_NAME="Goose"
AI_ASSISTANT_EMAIL="goose@block.xyz"
```

## 🔧 What Gets Added to Your Shell

The setup script adds this configuration to your `~/.zshrc` or `~/.bashrc`:

```bash
# Goose AI Attribution Configuration
export GOOSE_AI_ASSISTANT=true
export AI_ASSISTANT_NAME="Goose"
export AI_ASSISTANT_EMAIL="goose@block.xyz"

goose-commit() {
    if [ -z "$1" ]; then
        echo "Usage: goose-commit 'Your commit message'"
        return 1
    fi
    git commit -m "$1

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true"
}

goose-commit-amend() {
    if [ -z "$1" ]; then
        echo "Usage: goose-commit-amend 'Your commit message'"
        return 1
    fi
    git commit --amend -m "$1

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true"
}

alias gc-goose='goose-commit'
alias gca-goose='goose-commit-amend'
```

## 🎯 For Aittributor Pilot Integration

This setup provides environment variables that the aittributor pilot can detect:

- `GOOSE_AI_ASSISTANT=true` - Indicates Goose is available
- `AI_ASSISTANT_NAME="Goose"` - Identifies the AI assistant
- `AI_ASSISTANT_EMAIL="goose@block.xyz"` - Attribution email

The pilot can check for these variables to automatically add attribution without requiring manual commit functions.

## 🔍 Verification

After setup, verify it's working:

```bash
# Check environment variables
echo $GOOSE_AI_ASSISTANT  # Should output: true
echo $AI_ASSISTANT_NAME   # Should output: Goose

# Test the function
gc-goose "test: Verify goose attribution setup"
git log -1 --pretty=format:"%B"  # Should show attribution
```

## 🤝 Team Distribution

Share this with your team:

1. **Slack message**: "🤖 Set up Goose AI attribution: `curl -fsSL https://github.com/squareup/goose-attribution-setup/setup.sh | bash`"
2. **Team meeting**: Demo the `gc-goose` command
3. **Documentation**: Link to this README in your team docs

## 📋 Files in This Repo

- `setup.sh` - Main setup script
- `goose-attribution.sh` - Shell functions (sourced by setup)
- `commit-msg-hook` - Optional git hook for automatic detection
- `README.md` - This documentation
- `examples/` - Example usage and commit messages

## 🛠️ Troubleshooting

### Function not found after setup
```bash
source ~/.zshrc  # Reload shell configuration
```

### Attribution not showing in commits
```bash
git log -1 --pretty=format:"%B"  # Check last commit message
```

### Environment variables not set
```bash
grep -A 20 "Goose AI Attribution" ~/.zshrc  # Check if added to config
```

---

**Questions?** Reach out in #goose-users or create an issue in this repo.
