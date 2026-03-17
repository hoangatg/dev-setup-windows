# 🖥️ System Setup & Dev Drive

## Dev Drive (30% Faster Builds)

Dev Drive uses ReFS instead of NTFS for significantly faster file operations — perfect for `node_modules`, `.git`, and build outputs.

### Create Dev Drive
1. Open **Settings → System → Storage → Advanced Storage Settings → Disks & Volumes**
2. Click **Create Dev Drive**
3. Allocate at least 50GB+
4. Move your projects to the Dev Drive

Or via PowerShell (Admin):
```powershell
# List available disks
Get-Disk

# Create Dev Drive on available space
# Follow the GUI for easier setup
```

### Point npm/pnpm cache to Dev Drive
```powershell
# Set npm cache
npm config set cache D:\DevDrive\npm-cache

# Set pnpm store
pnpm config set store-dir D:\DevDrive\pnpm-store
```

## Performance Tweaks

### Disable Windows Search Indexing for Dev Folders
```powershell
# Add exclusion for project directories
Add-MpPreference -ExclusionPath "D:\Projects"
Add-MpPreference -ExclusionPath "$env:USERPROFILE\.nuget"
Add-MpPreference -ExclusionPath "$env:USERPROFILE\.npm"
```

### Visual Effects for Performance
Settings → System → About → Advanced → Performance Settings → Adjust for best performance (keep smooth edges + font smoothing)
