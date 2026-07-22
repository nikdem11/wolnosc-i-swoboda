# Script will create a new feature branch from main and switch to it
param(
	[string]$BranchName
)

if ([string]::IsNullOrWhiteSpace($BranchName)) {
	$BranchName = Read-Host 'Enter branch name in kebab-case, for example add-login-form'
}

if ($BranchName -notmatch '^[a-z0-9]+(-[a-z0-9]+)*$') {
	throw "Branch name must use kebab-case, like add-login-form."
}

$FullBranchName = "feature/$BranchName"

git checkout main
git pull
git checkout -b $FullBranchName
git push -u origin $FullBranchName