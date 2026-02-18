# GitHub Repository Setup Instructions

## 🚀 Creating the GitHub Repository

1. **Create a new repository on GitHub:**
   - Go to https://github.com/new
   - Repository name: `goose-attribution-setup`
   - Description: "Shell configuration for Goose AI attribution tracking"
   - Make it **Public** (so engineers can easily access it)
   - Don't initialize with README (we already have one)

2. **Push this repository:**
   ```bash
   cd ~/Development/goose-attribution-setup
   git remote add origin https://github.com/squareup/goose-attribution-setup.git
   git branch -M main
   git push -u origin main
   ```

## 📢 Slack Message Template

Copy and paste this into your team Slack channel:

```
🤖 **Goose AI Attribution Setup Available!**

Hey team! I've created a simple setup for proper AI attribution when using Goose. This helps with our aittributor pilot tracking.

**🚀 One-command setup:**
```
curl -fsSL https://raw.githubusercontent.com/squareup/goose-attribution-setup/main/setup.sh | bash
```

**📖 What it does:**
• Adds `gc-goose "message"` command for commits with AI attribution
• Sets environment variables for aittributor pilot detection
• Automatically includes `Co-authored-by: Goose <goose@block.xyz>` and `Ai-assisted: true`

**📚 Full docs:** https://github.com/squareup/goose-attribution-setup

**🔍 Quick test after setup:**
```
gc-goose "test: Verify goose attribution works"
git log -1 --pretty=format:"%B"  # Should show attribution
```

Takes 30 seconds to set up, works across all repos! 🎉
```

## 📋 Alternative Distribution Methods

### Internal Tool Distribution
If you have an internal tools repository:

```bash
# Add as a submodule
git submodule add https://github.com/squareup/goose-attribution-setup.git tools/goose-attribution

# Or copy the setup script
cp setup.sh /path/to/internal/tools/goose-setup.sh
```

### Team Documentation
Add this to your team's onboarding docs:

```markdown
## Goose AI Attribution Setup

When working with Goose AI assistant, set up proper attribution:

1. Run: `curl -fsSL https://github.com/squareup/goose-attribution-setup/setup.sh | bash`
2. Use: `gc-goose "your commit message"` instead of `git commit -m`
3. Verify: `echo $GOOSE_AI_ASSISTANT` should output `true`

This ensures proper tracking for our AI attribution pilot.
```

## 🔄 Updates and Maintenance

To update the setup for all users:

1. **Update the scripts** in this repository
2. **Push changes** to GitHub
3. **Notify team** to re-run setup script
4. **Version the releases** using GitHub releases for major changes

## 🎯 Success Metrics

Track adoption by checking for:
- Commits with `Co-authored-by: Goose <goose@block.xyz>`
- Environment variable usage in team repositories
- Feedback from engineers using the setup

## 📞 Support

For questions or issues:
- Create GitHub issues in this repository
- Reach out in #goose-users Slack channel
- Contact the aittributor pilot team for integration questions
