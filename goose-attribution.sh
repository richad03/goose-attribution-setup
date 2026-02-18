#!/bin/bash
# Goose AI Attribution Shell Functions
# Source this file to add Goose attribution capabilities to your shell

# Environment variables for aittributor pilot detection
export GOOSE_AI_ASSISTANT=true
export AI_ASSISTANT_NAME="Goose"
export AI_ASSISTANT_EMAIL="goose@block.xyz"

# Goose commit function with automatic attribution
goose-commit() {
    if [ -z "$1" ]; then
        echo "Usage: goose-commit 'Your commit message'"
        echo ""
        echo "Examples:"
        echo "  goose-commit 'feat: Add new user authentication'"
        echo "  goose-commit 'fix: Resolve database connection issue'"
        echo "  goose-commit 'docs: Update API documentation'"
        return 1
    fi
    
    echo "🤖 Committing with Goose AI attribution..."
    git commit -m "$1

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true"
    
    if [ $? -eq 0 ]; then
        echo "✅ Commit successful with AI attribution!"
    fi
}

# Goose commit amend function with automatic attribution
goose-commit-amend() {
    if [ -z "$1" ]; then
        echo "Usage: goose-commit-amend 'Your amended commit message'"
        echo ""
        echo "Examples:"
        echo "  gca-goose 'fix: Correct typo in user interface'"
        echo "  gca-goose 'feat: Add user authentication (updated)'"
        return 1
    fi
    
    echo "🤖 Amending commit with Goose AI attribution..."
    git commit --amend -m "$1

Co-authored-by: Goose <goose@block.xyz>
Ai-assisted: true"
    
    if [ $? -eq 0 ]; then
        echo "✅ Commit amended successfully with AI attribution!"
    fi
}

# Convenient aliases
alias gc-goose='goose-commit'
alias gca-goose='goose-commit-amend'

# Helper function to check if Goose is active
is-goose-session() {
    echo "🔍 Checking Goose AI assistant status..."
    echo ""
    
    if [ "$GOOSE_AI_ASSISTANT" = "true" ]; then
        echo "✅ Goose AI assistant is ACTIVE"
        echo "📧 Attribution email: $AI_ASSISTANT_EMAIL"
        echo "🏷️  Assistant name: $AI_ASSISTANT_NAME"
        echo ""
        echo "Available commands:"
        echo "  gc-goose 'message'   - Commit with Goose attribution"
        echo "  gca-goose 'message'  - Amend with Goose attribution"
        return 0
    else
        echo "❌ Goose AI assistant NOT DETECTED"
        echo "🔧 Run the setup script to configure Goose attribution"
        return 1
    fi
}

# Function to show last commit with attribution
show-goose-commit() {
    echo "📋 Last commit with attribution:"
    echo ""
    git log -1 --pretty=format:"%B" | head -20
    echo ""
    echo "---"
    echo "🔍 Checking for AI attribution..."
    
    if git log -1 --pretty=format:"%B" | grep -q "Co-authored-by: Goose"; then
        echo "✅ Goose attribution found!"
    else
        echo "❌ No Goose attribution found"
        echo "💡 Use gc-goose or gca-goose for automatic attribution"
    fi
}

# Alias for showing commits
alias show-ai-commit='show-goose-commit'

echo "🤖 Goose AI attribution functions loaded!"
echo "📖 Run 'is-goose-session' to verify setup"
