# 🚀 Deployment Guide

Complete guide to deploy your Scientific Calculator to GitHub and Vercel.

---

## 📋 Prerequisites

Before deploying, make sure you have:

- ✅ Git installed ([Download](https://git-scm.com/downloads))
- ✅ GitHub account ([Sign up](https://github.com/join))
- ✅ Vercel account ([Sign up](https://vercel.com/signup))
- ✅ Node.js installed (optional, for Vercel CLI) ([Download](https://nodejs.org/))

---

## Part 1: Deploy to GitHub

### Step 1: Create GitHub Repository

1. Go to [GitHub](https://github.com)
2. Click **"New repository"** (green button)
3. Fill in details:
   - **Repository name**: `scientific-calculator`
   - **Description**: `Scientific Calculator built with JFlex and CUP`
   - **Visibility**: Public
   - **DO NOT** initialize with README (we already have one)
4. Click **"Create repository"**

### Step 2: Initialize Git Locally

Open PowerShell in your project directory (`h:\cc\CalculatorProject`) and run:

```powershell
# Initialize Git repository
git init

# Add all files
git add .

# Create first commit
git commit -m "Initial commit: Scientific Calculator with JFlex and CUP"

# Rename branch to main
git branch -M main
```

### Step 3: Connect to GitHub

Replace `yourusername` with your actual GitHub username:

```powershell
# Add remote repository
git remote add origin https://github.com/yourusername/scientific-calculator.git

# Push to GitHub
git push -u origin main
```

**If prompted for credentials:**
- Username: Your GitHub username
- Password: Use a [Personal Access Token](https://github.com/settings/tokens) (not your password)

### Step 4: Verify on GitHub

1. Go to `https://github.com/yourusername/scientific-calculator`
2. You should see all your files!

---

## Part 2: Deploy to Vercel

### Method 1: Vercel Web Interface (Easiest)

1. **Go to [Vercel](https://vercel.com)**
2. **Sign in** with GitHub
3. **Click "Add New Project"**
4. **Import your GitHub repository**:
   - Select `scientific-calculator`
   - Click **"Import"**
5. **Configure Project**:
   - Framework Preset: **Other**
   - Root Directory: `./`
   - Build Command: (leave empty)
   - Output Directory: (leave empty)
6. **Click "Deploy"**
7. **Wait for deployment** (usually 30-60 seconds)
8. **Get your live URL**: `https://scientific-calculator-xxx.vercel.app`

### Method 2: Vercel CLI

#### Install Vercel CLI

```powershell
npm install -g vercel
```

#### Login to Vercel

```powershell
vercel login
```

Follow the prompts to authenticate.

#### Deploy

```powershell
# Navigate to project directory
cd h:\cc\CalculatorProject

# Deploy to Vercel
vercel
```

**Follow the prompts:**
- Set up and deploy? **Y**
- Which scope? (Select your account)
- Link to existing project? **N**
- What's your project's name? **scientific-calculator**
- In which directory is your code located? **.**
- Want to override the settings? **N**

**Deploy to production:**

```powershell
vercel --prod
```

#### Get Your URL

After deployment, Vercel will provide a URL like:
```
https://scientific-calculator-xxx.vercel.app
```

---

## Part 3: Update README with Live Links

### Step 1: Get Your URLs

- **GitHub**: `https://github.com/yourusername/scientific-calculator`
- **Vercel**: `https://scientific-calculator-xxx.vercel.app`

### Step 2: Update README.md

Replace placeholders in `README.md`:

1. Find: `https://your-vercel-url.vercel.app`
   - Replace with: Your actual Vercel URL

2. Find: `https://github.com/yourusername`
   - Replace with: Your actual GitHub username

3. Find: `your.email@example.com`
   - Replace with: Your actual email

### Step 3: Commit and Push

```powershell
git add README.md
git commit -m "Update README with live deployment URLs"
git push
```

---

## Part 4: Enable GitHub Pages (Optional)

If you want to host on GitHub Pages as well:

1. Go to your repository on GitHub
2. Click **Settings** → **Pages**
3. Under "Source":
   - Branch: **main**
   - Folder: **/ (root)**
4. Click **Save**
5. Wait 1-2 minutes
6. Your site will be live at: `https://yourusername.github.io/scientific-calculator/calculator_ui.html`

---

## 📸 Taking Screenshots

For your README, take screenshots:

### Screenshot 1: Main Interface
1. Open `calculator_ui.html` in browser
2. Perform a calculation (e.g., `3 + 4 * 2`)
3. Take screenshot
4. Save as `docs/calculator-main.png`

### Screenshot 2: History Feature
1. Perform multiple calculations
2. Show history panel with items
3. Take screenshot
4. Save as `docs/calculator-history.png`

### Screenshot 3: Code Viewer
1. Click on different code tabs
2. Take screenshot showing syntax highlighting
3. Save as `docs/code-viewer.png`

### Add Screenshots to Git

```powershell
# Create docs directory if it doesn't exist
mkdir docs

# Add screenshots
git add docs/*.png
git commit -m "Add screenshots to documentation"
git push
```

---

## 🔄 Updating Your Deployment

### Update Code

```powershell
# Make your changes to files
# ...

# Stage changes
git add .

# Commit changes
git commit -m "Description of changes"

# Push to GitHub
git push
```

### Vercel Auto-Deploy

Vercel automatically deploys when you push to GitHub! 🎉

- **Every push to `main`** triggers a new deployment
- Check deployment status at [vercel.com/dashboard](https://vercel.com/dashboard)

---

## 🐛 Troubleshooting

### Git Issues

**Problem**: `fatal: not a git repository`
```powershell
git init
```

**Problem**: `Permission denied (publickey)`
- Use HTTPS instead of SSH
- Or set up SSH keys: [GitHub SSH Guide](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)

**Problem**: `Updates were rejected`
```powershell
git pull origin main --rebase
git push
```

### Vercel Issues

**Problem**: Build fails
- Check `vercel.json` is present
- Ensure `calculator_ui.html` exists
- Check Vercel dashboard for error logs

**Problem**: 404 Not Found
- Make sure `calculator_ui.html` is in root directory
- Check `vercel.json` routes configuration

**Problem**: Old version showing
- Clear browser cache (Ctrl+Shift+R)
- Check Vercel dashboard for latest deployment

---

## 📊 Deployment Checklist

Before deploying, make sure:

- [ ] All files are committed to Git
- [ ] `.gitignore` excludes unnecessary files
- [ ] `README.md` is complete and accurate
- [ ] `calculator_ui.html` works locally
- [ ] Screenshots are added to `docs/` folder
- [ ] Personal information is updated (name, email, GitHub username)
- [ ] License file is present
- [ ] `vercel.json` is configured correctly

---

## 🎯 Post-Deployment

### Share Your Project

1. **Update your README** with live demo link
2. **Share on social media**:
   - LinkedIn: "Just deployed my Compiler Construction project!"
   - Twitter: "Built a scientific calculator with JFlex & CUP 🧮"
3. **Add to your portfolio**
4. **Submit assignment** with GitHub and Vercel links

### Monitor Your Deployment

- **Vercel Dashboard**: [vercel.com/dashboard](https://vercel.com/dashboard)
  - View deployment logs
  - Check analytics
  - Monitor performance

- **GitHub Insights**:
  - View repository traffic
  - See clone statistics
  - Monitor issues and pull requests

---

## 🌟 Custom Domain (Optional)

Want a custom domain like `calculator.yourdomain.com`?

1. **Buy a domain** (Namecheap, GoDaddy, etc.)
2. **Go to Vercel Dashboard** → Your Project → Settings → Domains
3. **Add your domain**
4. **Update DNS records** as instructed by Vercel
5. **Wait for DNS propagation** (up to 48 hours)

---

## 📞 Support

If you encounter issues:

1. **Check Vercel Documentation**: [vercel.com/docs](https://vercel.com/docs)
2. **Check GitHub Docs**: [docs.github.com](https://docs.github.com)
3. **Vercel Support**: [vercel.com/support](https://vercel.com/support)
4. **GitHub Community**: [github.community](https://github.community)

---

## ✅ Success!

Once deployed, you should have:

✅ **GitHub Repository**: Code hosted and version controlled  
✅ **Vercel Deployment**: Live, accessible calculator  
✅ **Professional README**: Complete documentation  
✅ **Screenshots**: Visual proof of functionality  
✅ **License**: Open source MIT license  

**Your calculator is now live and ready to share!** 🎉

---

**Example URLs:**
- GitHub: `https://github.com/yourusername/scientific-calculator`
- Vercel: `https://scientific-calculator.vercel.app`
- GitHub Pages: `https://yourusername.github.io/scientific-calculator/calculator_ui.html`

**Share these links in your assignment submission!**
