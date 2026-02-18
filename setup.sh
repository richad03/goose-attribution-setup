#!/bin/bash
# Goose AI Attribution Setup Script
# Adds shell functions and environment variables for proper AI attribution

set -e

echo "🤖 Setting up Goose AI attribution..."

# Determine shell configuration file
SHELL_CONFIG=""
if [ -n "$ZSH_VERSION" ]; then
    SHELL_CONFIG="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ]; then
    SHELL_CONFIG="$HOME/.bashrc"
else
    # Default to zsh for most Square engineers
    SHELL_CONFIG="$HOME/.zshrc"
fi

# Create shell config if it doesn't exist
if [ ! -f "$SHELL_CONFIG" ]; then
    touch "$SHELL_CONFIG"
    echo "📝 Created $SHELL_CONFIG"
fi

# Check if already configured
if grep -q "GOOSE_AI_ASSISTANT" "$SHELL_CONFIG"; then
    echo "✅ Goose attribution already configured in $SHELL_CONFIG"
    echo "🔄 Reloading configuration..."
    source "$SHELL_CONFIG" 2>/dev/null || echo "⚠️  Please run: source $SHELL_CONFIG"
    exit 0
fi

echo "📝 Adding Goose attribution configuration to $SHELL_CONFIG..."

# Add the configuration
cat >> "$SHELL_CONFIG" << 'EOF'

# =============================================================================
# Goose AI Attribution Configuration
# Added by goose-attribution-setup
# =============================================================================

# Environment variables for aittributor pilot detection
export GOOSE_AI_ASSISTANT=true
export AI_ASSISTANT_NAME="Goose"
export AI_ASSISTANT_EMAIL="goose@block.xyz"

# Goose commit function with automatic attribution
goose-commit() {
    if [ -z "$1" ]; then
        echo "Usage: goose-commit 'Your commit message'"
        echo "Example: goose-commit 'feat: Add new feature with AI assistance'"
        return 1
    fi
    
    git commit -m "$1

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true"
}

# Goose commit amend function with automatic attribution
goose-commit-amend() {
    if [ -z "$1" ]; then
        echo "Usage: goose-commit-amend 'Your amended commit message'"
        echo "Example: gca-goose 'fix: Correct typo in documentation'"
        return 1
    fi
    
    git commit --amend -m "$1

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true"
}

# Convenient aliases
alias gc-goose='goose-commit'
alias gca-goose='goose-commit-amend'

# Helper function to check if Goose is active
is-goose-session() {
    if [ "$GOOSE_AI_ASSISTANT" = "true" ]; then
        echo "🤖 Goose AI assistant is active"
        echo "📧 Attribution email: $AI_ASSISTANT_EMAIL"
        return 0
    else
        echo "❌ Goose AI assistant not detected"
        return 1
    fi
}

EOF

echo "✅ Configuration added successfully!"
echo ""
echo "🔄 Reloading shell configuration..."
source "$SHELL_CONFIG" 2>/dev/null || {
    echo "⚠️  Could not auto-reload. Please run:"
    echo "   source $SHELL_CONFIG"
}

echo ""
echo "🎉 Setup complete! Goose AI attribution is now configured."
echo ""
echo "📖 Usage:"
echo "   gc-goose 'Your commit message'        # Commit with Goose attribution"
echo "   gca-goose 'Your amended message'      # Amend with Goose attribution"
echo "   is-goose-session                      # Check if Goose is active"
echo ""
echo "🔍 Verification:"
echo "   echo \$GOOSE_AI_ASSISTANT             # Should output: true"
echo "   echo \$AI_ASSISTANT_NAME              # Should output: Goose"
echo ""
echo "🤖 Environment variables set:"
echo "   GOOSE_AI_ASSISTANT=true"
echo "   AI_ASSISTANT_NAME=Goose"
echo "   AI_ASSISTANT_EMAIL=goose@block.xyz"
echo ""
echo "📚 For more info: https://github.com/squareup/goose-attribution-setup"
