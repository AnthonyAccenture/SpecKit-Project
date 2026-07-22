param(
    [string]$Repo = "AnthonyAccenture/SpecKit-Project",
    [string]$ProjectOwner = "AnthonyAccenture",
    [int]$ProjectNumber = 1,
    [int]$MilestoneNumber = 1,
    [string]$TasksPath = "specs/001-coffee-shop-website/tasks.md"
)

$ErrorActionPreference = "Stop"
$gh = Join-Path $env:ProgramFiles "GitHub CLI\gh.exe"
if (-not (Test-Path $gh)) { throw "GitHub CLI not found at $gh" }
if (-not (Test-Path $TasksPath)) { throw "Tasks file not found: $TasksPath" }

function Invoke-GhJson {
    param([string[]]$Arguments, $InputObject)
    if ($null -ne $InputObject) {
        $json = $InputObject | ConvertTo-Json -Depth 20 -Compress
        $output = $json | & $gh @Arguments
    } else {
        $output = & $gh @Arguments
    }
    if ($LASTEXITCODE -ne 0) { throw "gh command failed: gh $($Arguments -join ' ')" }
    if ([string]::IsNullOrWhiteSpace(($output -join "`n"))) { return $null }
    return (($output -join "`n") | ConvertFrom-Json)
}

$phaseDefinitions = @{
    1 = @{ Title = "Setup (Shared Infrastructure)"; Range = 1..7; Workstream = "Setup"; Goal = "Create the reproducible static TypeScript project and test toolchain." }
    2 = @{ Title = "Foundational (Blocking Prerequisites)"; Range = 8..17; Workstream = "Foundation"; Goal = "Establish shared content contracts, semantic shell, styling primitives, and bootstrap." }
    3 = @{ Title = "US1 - Understand and Visit the Shop (P1 MVP)"; Range = 18..28; Workstream = "US1"; Goal = "Deliver the independently testable shop identity, visit, schedule, directions, and story journey." }
    4 = @{ Title = "US2 - Browse and Evaluate Menu Items (P2)"; Range = 29..37; Workstream = "US2"; Goal = "Deliver the independently testable categorized menu, dietary, availability, and featured-item journey." }
    5 = @{ Title = "US3 - Contact the Shop (P3)"; Range = 38..43; Workstream = "US3"; Goal = "Deliver the independently testable private demonstration inquiry journey." }
    6 = @{ Title = "Cross-Scenario Accessibility, Responsive Use, and Resilience"; Range = 44..49; Workstream = "Accessibility"; Goal = "Complete shared WCAG 2.2 AA, responsive, performance, resilience, and scope guards." }
    7 = @{ Title = "Polish and Stabilization"; Range = 50..51; Workstream = "Polish"; Goal = "Complete all implementation-changing work and freeze the implementation before final evidence." }
    8 = @{ Title = "Final Validation, Traceability, and Human Approval"; Range = 52..60; Workstream = "Validation & Governance"; Goal = "Validate the frozen implementation and complete traceability and human approval." }
}

$dependencies = @{
    T002=@('T001'); T003=@('T001'); T004=@('T001'); T005=@('T001','T002','T003','T004'); T006=@('T001'); T007=@('T001')
    T008=@('T003','T006'); T009=@('T004','T006'); T010=@('T002','T006'); T011=@('T008','T010'); T012=@('T002','T006')
    T013=@('T006'); T014=@('T006'); T015=@('T006'); T016=@('T006'); T017=@('T011','T012','T013','T014','T015','T016')
    T018=@('T017'); T019=@('T017'); T020=@('T017'); T021=@('T017'); T022=@('T017'); T023=@('T017'); T024=@('T018','T022')
    T025=@('T019','T021'); T026=@('T019','T021'); T027=@('T018','T019','T021','T022','T024'); T028=@('T020','T025','T026','T027')
    T029=@('T017'); T030=@('T017'); T031=@('T017'); T032=@('T017'); T033=@('T017'); T034=@('T029','T032'); T035=@('T030','T032','T034')
    T036=@('T030','T032','T034'); T037=@('T031','T035','T036')
    T038=@('T017'); T039=@('T017'); T040=@('T017'); T041=@('T038','T040'); T042=@('T039','T040','T041'); T043=@('T042')
    T044=@('T028','T037','T043'); T045=@('T028','T037','T043'); T046=@('T017'); T047=@('T028','T037','T043'); T048=@('T044','T045'); T049=@('T045')
    T050=@('T048'); T051=@('T048'); T052=@('T050','T051'); T053=@('T050','T051'); T054=@('T050','T051'); T055=@('T050','T051')
    T056=@('T052','T053','T054','T055'); T057=@('T052','T053','T054','T055','T056'); T058=@('T052','T053','T054','T055','T056','T057')
    T059=@('T058'); T060=@('T059')
}

$taskLines = Get-Content $TasksPath | Where-Object { $_ -match '^- \[ \] T\d{3}' }
$tasks = foreach ($line in $taskLines) {
    $id = [regex]::Match($line, 'T\d{3}').Value
    $number = [int]$id.Substring(1)
    $phase = ($phaseDefinitions.Keys | Where-Object { $phaseDefinitions[$_].Range -contains $number } | Select-Object -First 1)
    $parallel = $line -match '\[P\]'
    $storyMatch = [regex]::Match($line, '\[(US[123])\]')
    $story = if ($storyMatch.Success) { $storyMatch.Groups[1].Value } else { $null }
    $trace = [regex]::Matches($line, '\[([^\]]+)\]') | ForEach-Object { $_.Groups[1].Value } | Where-Object { $_ -ne ' ' -and $_ -ne 'P' -and $_ -notmatch '^US[123]$' }
    $description = $line -replace '^- \[ \] T\d{3}\s*', ''
    while ($description -match '^\[[^\]]+\]\s*') { $description = $description -replace '^\[[^\]]+\]\s*', '' }
    [pscustomobject]@{ Id=$id; Number=$number; Phase=[int]$phase; Story=$story; Parallel=$parallel; Trace=@($trace); Description=$description; Source=$line }
}

if ($tasks.Count -ne 60) { throw "Expected 60 tasks, found $($tasks.Count)" }
if (($tasks.Id | Sort-Object -Unique).Count -ne 60) { throw "Task IDs are not unique" }

$existing = Invoke-GhJson -Arguments @('api',"repos/$Repo/issues?state=all&per_page=100")
$issueByTask = @{}
foreach ($issue in @($existing)) {
    $match = [regex]::Match($issue.title, '\bT\d{3}\b')
    if ($match.Success) { $issueByTask[$match.Value] = $issue }
}

$project = Invoke-GhJson -Arguments @('project','view',"$ProjectNumber",'--owner',$ProjectOwner,'--format','json')
$fieldsResponse = Invoke-GhJson -Arguments @('project','field-list',"$ProjectNumber",'--owner',$ProjectOwner,'--format','json')
$fields = @($fieldsResponse.fields)
$fieldByName = @{}; foreach ($field in $fields) { $fieldByName[$field.name] = $field }
$projectItemsResponse = Invoke-GhJson -Arguments @('project','item-list',"$ProjectNumber",'--owner',$ProjectOwner,'--limit','100','--format','json')
$projectItemByUrl = @{}
foreach ($projectItem in @($projectItemsResponse.items)) {
    if ($projectItem.content.url) { $projectItemByUrl[$projectItem.content.url] = $projectItem }
}

function Get-OptionId([string]$FieldName,[string]$OptionName) {
    return (($fieldByName[$FieldName].options | Where-Object name -eq $OptionName | Select-Object -First 1).id)
}

function Add-ToProjectAndSetFields {
    param([string]$Url,[string]$TaskId,[int]$Phase,[string]$Priority,[string]$Workstream)
    if ($projectItemByUrl.ContainsKey($Url)) {
        $item = $projectItemByUrl[$Url]
    } else {
        $item = Invoke-GhJson -Arguments @('project','item-add',"$ProjectNumber",'--owner',$ProjectOwner,'--url',$Url,'--format','json')
        $projectItemByUrl[$Url] = $item
    }
    $query = 'mutation($project:ID!,$item:ID!,$taskField:ID!,$task:String!,$phaseField:ID!,$phase:String!,$priorityField:ID!,$priority:String!,$workstreamField:ID!,$workstream:String!,$statusField:ID!,$status:String!){task:updateProjectV2ItemFieldValue(input:{projectId:$project,itemId:$item,fieldId:$taskField,value:{text:$task}}){projectV2Item{id}} phase:updateProjectV2ItemFieldValue(input:{projectId:$project,itemId:$item,fieldId:$phaseField,value:{singleSelectOptionId:$phase}}){projectV2Item{id}} priority:updateProjectV2ItemFieldValue(input:{projectId:$project,itemId:$item,fieldId:$priorityField,value:{singleSelectOptionId:$priority}}){projectV2Item{id}} workstream:updateProjectV2ItemFieldValue(input:{projectId:$project,itemId:$item,fieldId:$workstreamField,value:{singleSelectOptionId:$workstream}}){projectV2Item{id}} status:updateProjectV2ItemFieldValue(input:{projectId:$project,itemId:$item,fieldId:$statusField,value:{singleSelectOptionId:$status}}){projectV2Item{id}}}'
    Invoke-GhJson -Arguments @('api','graphql','-f',"query=$query",'-f',"project=$($project.id)",'-f',"item=$($item.id)",'-f',"taskField=$($fieldByName['Task ID'].id)",'-f',"task=$TaskId",'-f',"phaseField=$($fieldByName['Phase'].id)",'-f',"phase=$(Get-OptionId 'Phase' "Phase $Phase")",'-f',"priorityField=$($fieldByName['Priority'].id)",'-f',"priority=$(Get-OptionId 'Priority' $Priority)",'-f',"workstreamField=$($fieldByName['Workstream'].id)",'-f',"workstream=$(Get-OptionId 'Workstream' $Workstream)",'-f',"statusField=$($fieldByName['Status'].id)",'-f',"status=$(Get-OptionId 'Status' 'Todo')") | Out-Null
}

$parentByPhase = @{}
$existingParents = @($existing | Where-Object { $_.title -match '^Phase \d+:' } | Sort-Object number)
foreach ($phase in 1..8) {
    $definition = $phaseDefinitions[$phase]
    $title = "Phase ${phase}: $($definition.Title)"
    $parent = @($existing) | Where-Object title -eq $title | Select-Object -First 1
    if (-not $parent -and $existingParents.Count -ge $phase) { $parent = $existingParents[$phase - 1] }
    $body = @"
## Goal

$($definition.Goal)

## Approved source

- [tasks.md](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/tasks.md)
- [spec.md](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/spec.md)
- [plan.md](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/plan.md)

## Completion

This parent issue closes only when every native sub-issue is complete and the phase checkpoint in tasks.md passes.
"@
    if (-not $parent) {
        $payload = @{ title=$title; body=$body; milestone=$MilestoneNumber; labels=@('epic',"phase:$phase") }
        $parent = Invoke-GhJson -Arguments @('api','--method','POST',"repos/$Repo/issues",'--input','-') -InputObject $payload
    } else {
        $parent = Invoke-GhJson -Arguments @('api','--method','PATCH',"repos/$Repo/issues/$($parent.number)",'--input','-') -InputObject @{title=$title; body=$body; milestone=$MilestoneNumber; labels=@('epic',"phase:$phase")}
    }
    Add-ToProjectAndSetFields -Url $parent.html_url -TaskId "PHASE-$phase" -Phase $phase -Priority 'Shared' -Workstream $definition.Workstream
    $parentByPhase[$phase] = $parent
}

function Get-TaskLabels($task) {
    $labels = [System.Collections.Generic.List[string]]::new()
    $labels.Add('feature'); $labels.Add("phase:$($task.Phase)")
    if ($task.Parallel) { $labels.Add('parallel') }
    if ($dependencies.ContainsKey($task.Id)) { $labels.Add('blocked') }
    if ($task.Story) { $labels.Add('user-story'); $labels.Add("priority:P$($task.Story.Substring(2))") }
    if ($task.Phase -eq 1) { $labels.Add('setup') }
    if ($task.Phase -eq 2) { $labels.Add('foundation') }
    if ($task.Phase -eq 6 -or $task.Description -match 'accessib|WCAG|keyboard|focus|reflow|axe') { $labels.Add('accessibility') }
    if ($task.Phase -eq 8 -or $task.Description -match 'approval|traceability|scope|evidence') { $labels.Add('governance') }
    if ($task.Description -match 'test|check|guard|validate|validation|review|journey') { $labels.Add('testing') }
    if ($task.Description -match '\.md`|document|record|Update verified') { $labels.Add('documentation') }
    if ($task.Description -match 'Implement|Render|Add approved|Add optimized|Create the static|Define Menu|Correct cross') { $labels.Add('implementation') }
    return @($labels | Sort-Object -Unique)
}

foreach ($task in $tasks) {
    $priority = if ($task.Story) { "P$($task.Story.Substring(2))" } else { 'Shared' }
    $depText = if ($dependencies.ContainsKey($task.Id)) { ($dependencies[$task.Id] -join ', ') } else { 'None' }
    $traceText = if ($task.Trace.Count) { ($task.Trace -join ', ') } else { 'Shared delivery constraint' }
    $body = @"
## Outcome

$($task.Description)

## Delivery metadata

- **Task ID:** $($task.Id)
- **Phase:** Phase $($task.Phase) - $($phaseDefinitions[$task.Phase].Title)
- **Story:** $(if($task.Story){$task.Story}else{'Shared'})
- **Priority:** $priority
- **Parallelizable:** $(if($task.Parallel){'Yes, after dependencies'}else{'No / sequence-sensitive'})
- **Traceability:** $traceText
- **Depends on:** $depText
- **Milestone:** Ember & Oak Coffee Website - Draft 2

## Definition of done

- [ ] The exact outcome above is implemented at the specified path(s).
- [ ] Applicable tests are written first and fail for the expected reason, unless this is a continuously passing guard or evidence task.
- [ ] Relevant unit, contract, browser, accessibility, type, lint, and build checks pass.
- [ ] Requirement and acceptance-criterion identifiers remain visible in tests and evidence.
- [ ] The $($task.Id) checkbox is updated in specs/001-coffee-shop-website/tasks.md only after evidence exists.
- [ ] PROJECT_TRACKER.md is updated in the same repository-changing work.

## Source task

> $($task.Source)

## References

- [Approved specification](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/spec.md)
- [Approved implementation plan](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/plan.md)
- [Approved Draft 2 tasks](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/tasks.md)
"@
    $fullTitle = "$($task.Id): $($task.Description)"
    $title = if ($fullTitle.Length -le 256) { $fullTitle } else { $fullTitle.Substring(0,253) + '...' }
    $payload = @{ title=$title; body=$body; milestone=$MilestoneNumber; labels=(Get-TaskLabels $task) }
    if ($issueByTask.ContainsKey($task.Id)) {
        $created = Invoke-GhJson -Arguments @('api','--method','PATCH',"repos/$Repo/issues/$($issueByTask[$task.Id].number)",'--input','-') -InputObject $payload
    } else {
        $created = Invoke-GhJson -Arguments @('api','--method','POST',"repos/$Repo/issues",'--input','-') -InputObject $payload
    }
    $issueByTask[$task.Id] = $created
    Add-ToProjectAndSetFields -Url $created.html_url -TaskId $task.Id -Phase $task.Phase -Priority $priority -Workstream $phaseDefinitions[$task.Phase].Workstream
}

foreach ($task in $tasks) {
    $issue = $issueByTask[$task.Id]
    $parent = $parentByPhase[$task.Phase]
    try {
        Invoke-GhJson -Arguments @('api','--method','POST',"repos/$Repo/issues/$($parent.number)/sub_issues",'-F',"sub_issue_id=$($issue.id)") | Out-Null
    } catch {
        if ($_.Exception.Message -notmatch '422') { Write-Warning "Sub-issue attachment for $($task.Id) may already exist: $($_.Exception.Message)" }
    }
}

foreach ($phase in 1..8) {
    $parent = $parentByPhase[$phase]
    $definition = $phaseDefinitions[$phase]
    $children = $tasks | Where-Object Phase -eq $phase
    $checklist = ($children | ForEach-Object { "- [ ] #$($issueByTask[$_.Id].number) $($_.Id)" }) -join "`n"
    $body = @"
## Goal

$($definition.Goal)

## Native sub-issues

$checklist

## Approved source

- [tasks.md](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/tasks.md)
- [spec.md](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/spec.md)
- [plan.md](https://github.com/$Repo/blob/main/specs/001-coffee-shop-website/plan.md)

## Completion

Close only when every sub-issue is complete and the phase checkpoint in tasks.md passes.
"@
    Invoke-GhJson -Arguments @('api','--method','PATCH',"repos/$Repo/issues/$($parent.number)",'--input','-') -InputObject @{body=$body} | Out-Null
}

foreach ($task in $tasks) {
    if (-not $dependencies.ContainsKey($task.Id)) { continue }
    $issue = $issueByTask[$task.Id]
    $dependencyChecklist = ($dependencies[$task.Id] | ForEach-Object { "- [ ] #$($issueByTask[$_].number) $_" }) -join "`n"
    $current = Invoke-GhJson -Arguments @('api',"repos/$Repo/issues/$($issue.number)")
    $updatedBody = $current.body -replace '(?ms)- \*\*Depends on:\*\* .*?\r?\n', "- **Depends on:**`n$dependencyChecklist`n"
    Invoke-GhJson -Arguments @('api','--method','PATCH',"repos/$Repo/issues/$($issue.number)",'--input','-') -InputObject @{body=$updatedBody} | Out-Null
}

$summary = [pscustomobject]@{
    Repository = $Repo
    Tasks = $tasks.Count
    TaskIssues = $issueByTask.Count
    ParentIssues = $parentByPhase.Count
    Project = $project.url
    Milestone = $MilestoneNumber
}
try { & $gh label delete 'phase:0' --repo $Repo --yes 2>$null | Out-Null } catch { }
$summary | ConvertTo-Json -Compress
