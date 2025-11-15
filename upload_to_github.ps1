# ==============================
# BIM Project GitHub Uploader (Clean English Version)
# ==============================

# Set your GitHub repository URL here
$repoUrl = "https://github.com/mohamedfahem007/bim_project_full.git"

# Step 1: Initialize local Git repository
Write-Host "Initializing local Git repository..."
git init

# Step 2: Connect to remote repository
Write-Host "Linking to remote repository..."
git remote remove origin -ErrorAction SilentlyContinue
git remote add origin $repoUrl

# Step 3: Add all project files
Write-Host "Adding all project files..."
git add .

# Step 4: Commit with version tag
$version = Read-Host "Enter project version (e.g., 1.4.2)"
git commit -m "BIM Project Full Version $version"

# Step 5: Create main branch and push to GitHub
Write-Host "Uploading project to GitHub..."
git branch -M main
git push -u origin main

# Step 6: Finish message
Write-Host "Upload completed successfully."
Write-Host "You can now check your repository at:"
Write-Host "$repoUrl"