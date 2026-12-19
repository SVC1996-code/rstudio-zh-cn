param([hashtable]$EffectiveSource,[string]$TranslationRoot,[string]$SourceRoot)
. (Join-Path (Split-Path -Parent $PSScriptRoot) 'src/RStudioZhCn.Common.ps1')
$ErrorActionPreference='Stop'
$keyboardPath='src/gwt/src/org/rstudio/core/client/widget/ModifyKeyboardShortcutsWidget.java'
$gridPath='src/cpp/session/resources/grid/DataViewer.js'
$tablePath='src/gwt/src/org/rstudio/studio/client/dataviewer/DataTable.java'
foreach($path in @($keyboardPath,$gridPath,$tablePath)) { if(-not $EffectiveSource.ContainsKey($path)){throw "Missing display source: $path"} }
$original=[IO.File]::ReadAllText((Join-Path $SourceRoot $keyboardPath)) -replace '\r\n',"`n"
$modified=$EffectiveSource[$keyboardPath] -replace '\r\n',"`n"
$insert=@'
      // Use the existing localized menu display, never change the command ID.
      String menuLabel = command.getMenuLabel(false);
      if (!StringUtil.isNullOrEmpty(menuLabel))
         return menuLabel;
'@
# Normalize the fixture just like source and patch text (Git may check out CRLF).
$insert=$insert -replace '\r\n',"`n"
$displayPatches=@(Read-JsonFile -Path (Join-Path $TranslationRoot 'source-patches.json') | Where-Object { $_.path -eq $keyboardPath -and ($_.replace -match 'shortcutCommandDisplay|shortcutScopeDisplay\(object\.getDisplayType\(') })
if($displayPatches.Count -ne 4){throw 'Expected exactly four supplemental display-only widget patches'}
$restored=$modified
$displaySources=$modified
if ((Split-Path -Leaf $TranslationRoot) -eq '2026.12.0+298') {
    $scopePath='src/gwt/src/org/rstudio/core/client/command/AppCommand.java'
    if (-not $EffectiveSource.ContainsKey($scopePath)) { throw 'Missing shared scope label helper.' }
    $displaySources+="`n"+($EffectiveSource[$scopePath] -replace '\r\n',"`n")
    # Undo just the permitted display and filter edits before checking for
    # unintentional changes to keyboard dispatch or the persisted binding data.
    $alias=@'
         String name = binding.getName();
         if (!isEmptyQuery && binding.getCommandType() == KeyboardShortcutEntry.TYPE_ADDIN)
         {
            RAddin addin = addins_.getRAddins().get(binding.getId());
            if (addin != null && !StringUtil.isNullOrEmpty(addin.getName()))
               name = name + " " + addin.getName();
         }
'@
    $alias=$alias -replace '\r\n',"`n"
    if (-not $restored.Contains($alias) -or -not $restored.Contains('                     addin.getDisplayName(),')) {
        throw 'Localized add-in name and original-name search must both be present.'
    }
    $restored=$restored.Replace($alias,'         String name = binding.getName();').Replace('                     addin.getDisplayName(),','                     addin.getName(),')
    $filters=[ordered]@{
        '      boolean customOnly = radioCustomized_.getValue();' = @'
      boolean customOnly = radioCustomized_.getValue();
      boolean addinsOnly = "addin".equals(initialFilterText_) && constants_.shortcutScopeAddin().equals(query);
'@
        '         KeyboardShortcutEntry binding = originalBindings_.get(i);' = @'
         KeyboardShortcutEntry binding = originalBindings_.get(i);
         if (addinsOnly && binding.getCommandType() != KeyboardShortcutEntry.TYPE_ADDIN)
            continue;
'@
        '               context.toLowerCase().indexOf(query.toLowerCase()) != -1;' = @'
               context.toLowerCase().indexOf(query.toLowerCase()) != -1 ||
               AppCommand.shortcutScopeDisplay(binding.getDisplayType()).toLowerCase().indexOf(query.toLowerCase()) != -1;
'@
        '               filterWidget_.setText(initialFilterText_);' = @'
               boolean chineseAddins = "addin".equals(initialFilterText_) &&
                     "zh_CN".equals(com.google.gwt.i18n.client.LocaleInfo.getCurrentLocale().getLocaleName());
               filterWidget_.setText(chineseAddins ? constants_.shortcutScopeAddin() : initialFilterText_);
'@
    }
    foreach ($edit in $filters.GetEnumerator()) {
        $replacement=$edit.Value -replace '\r\n',"`n"
        if (-not $restored.Contains($replacement)) { throw 'Missing approved scope display/filter change.' }
        $restored=$restored.Replace($replacement,$edit.Key)
    }
}
for($i=$displayPatches.Count-1;$i -ge 0;$i--){
    $patch=$displayPatches[$i]
    $replacement=$patch.replace -replace '\r\n',"`n"
    if(-not $restored.Contains($replacement)){throw 'Shortcut display consumer patch missing'}
    $restored=$restored.Replace($replacement,($patch.find -replace '\r\n',"`n"))
}
if(-not $restored.Contains($insert) -or $restored.Replace($insert+"`n",'') -cne $original){throw 'Shortcut change must be limited to display fallback; identity/binding/scope must remain byte-identical.'}
$shortcutLocale=ConvertFrom-JavaProperties -Path (Join-Path $TranslationRoot 'upstream/src/gwt/src/org/rstudio/core/client/CoreClientConstants_zh_CN.properties')
$mapped=[regex]::Matches($displaySources,'case "([^"]+)": return constants_\.(shortcut(?:Display|Scope)\w+)\(\);')
if($mapped.Count -lt 90){throw 'Expected full ordinary editor command and scope display coverage'}
foreach($entry in $mapped){
    $key=$entry.Groups[2].Value
    if(-not $shortcutLocale.Contains($key) -or $shortcutLocale[$key] -notmatch '[\u4e00-\u9fff]'){throw "Missing shortcut display translation: $key"}
}
if($modified -notmatch 'shortcutCommandDisplay\(id, command.getDisplayName\(\)\)' -or $modified -notmatch 'shortcutScopeDisplay\(object.getDisplayType\(\)\)'){throw 'Localized display must be consumed by actual shortcut rows/column'}
foreach($technical in @('Bash','Python','Julia','SQL','Stan','D3','GraphViz','Mermaid','R','C / C++','R Markdown','Sweave','VCS')){
    if($mapped | Where-Object {$_.Groups[1].Value -ceq $technical}){throw "Technical identity must fall through unchanged: $technical"}
}
$labels=@{}
$locale=Join-Path $TranslationRoot 'upstream/src/gwt/src/org/rstudio/studio/client/dataviewer/DataViewerConstants_zh_CN.properties'
foreach($line in [IO.File]::ReadAllLines($locale)) {
    if($line -match '^grid([^=]+)=(.*)$') {
        $key=$Matches[1].Substring(0,1).ToLowerInvariant()+$Matches[1].Substring(1)
        $labels[$key]=$Matches[2].Replace('\ ',' ')
        if($EffectiveSource[$tablePath] -notmatch ('DataViewerConstants::grid'+[regex]::Escape($Matches[1])+'\(\)\(\)')){throw "GWT label not consumed: $key"}
    }
}
$cmdLocale=ConvertFrom-JavaProperties -Path (Join-Path $TranslationRoot 'upstream/src/gwt/src/org/rstudio/studio/client/workbench/commands/CmdConstants_zh_CN.properties')
foreach($id in @('clearBackgroundJobs','clearCommandPaletteMru','clearKnitrCache','clearPrerenderedOutput','clearWorkspace','compileNotebook','disconnectConnection','editCodeSnippets','findInFiles','focusMainToolbar','focusConsoleOutputEnd','focusNextPane','focusPreviousPane','focusLeftSeparator','focusRightSeparator','focusCenterSeparator','focusSourceColumnSeparator','focusSidebarSeparator','freeUnusedMemory','helpSearch','loadServerHome','macPreferences')){
    $key=$id+'MenuLabel'
    if(-not $cmdLocale.Contains($key) -or $cmdLocale[$key] -notmatch '[\u4e00-\u9fff]'){throw "Missing/nonlocalized shortcut menu label: $key"}
}
if ((Split-Path -Leaf $TranslationRoot) -eq '2026.12.0+298') {
    $view = 'src/gwt/src/org/rstudio/studio/client/workbench/views'
    $envView = "$view/environment/view"
    $entry = "$envView/RObjectEntry.java"
    $editor = "$view/source/editors/text/TextEditingTarget.java"
    if (-not $EffectiveSource.ContainsKey($entry) -or -not $EffectiveSource.ContainsKey($editor)) {
        throw 'Missing desktop environment or top-level scope display change.'
    }
    $originalEntry = [IO.File]::ReadAllText((Join-Path $SourceRoot $entry)) -replace '\r\n', "`n"
    $rawDisplay = [regex]::Match($originalEntry, '(?s)public String getDisplayValue\(\).*?\n   \}').Value
    $newEntry = $EffectiveSource[$entry] -replace '\r\n', "`n"
    if (-not $rawDisplay -or -not $newEntry.Contains($rawDisplay) -or $EffectiveSource.ContainsKey("$envView/RObjectEntrySort.java")) {
        throw 'Environment raw values and sorting must stay unchanged.'
    }
    foreach ($name in @('EnvironmentObjectList','EnvironmentObjectGrid')) {
        if (-not $EffectiveSource["$envView/$name.java"].Contains('return object.getDisplayLabel();')) {
            throw "Missing Environment display binding in $name"
        }
    }
    if ($EffectiveSource[$editor] -notmatch 'scope\.isTopLevel\(\)\s*&&\s*StringUtil\.equals\(label, "\(Top Level\)"\)\)\s*label = sourceConstants_\.topLevelParentheses\(\);') {
        throw 'The top-level display label must preserve user-defined scope names.'
    }
    $r = [IO.File]::ReadAllText((Join-Path $SourceRoot 'src/cpp/session/modules/SessionEnvironment.R'))
    foreach ($format in @('%s obs. of %s %s', 'Large %s (%s%s)')) {
        if (-not $r.Contains($format)) { throw "Upstream summary changed: $format" }
    }
    $textPath = "$view/source/editors/text"
    $modeLabels = ConvertFrom-JavaProperties -Path (Join-Path $TranslationRoot "upstream/$textPath/EditorsTextConstants_zh_CN.properties")
    if (-not $EffectiveSource.ContainsKey("$textPath/MarkdownToolbar.java") -or
        $EffectiveSource["$textPath/MarkdownToolbar.java"] -notmatch 'sourceMode_ = new LatchingToolbarButton\(\s*constants_\.markdownSourceMode\(\)' -or
        $modeLabels['markdownSourceMode'] -cne '源代码' -or $modeLabels['source'] -cne '运行脚本') {
        throw 'Markdown source mode and the R source command must use distinct labels.'
    }
    $sourceBase = "$view/source"
    $context = $EffectiveSource["$sourceBase/editors/text/visualmode/VisualModePanmirrorContext.java"]
    $visualLabels = ConvertFrom-JavaProperties -Path (Join-Path $TranslationRoot "upstream/$sourceBase/ViewsSourceConstants_zh_CN.properties")
    $bindings = [Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
    foreach ($hit in [regex]::Matches($context, 'StringUtil\.equals\(text, "([^"\r\n]+)"\)\)\s*return constants_\.(\w+)\(\);')) {
        $bindings.Add($hit.Groups[1].Value, $hit.Groups[2].Value)
    }
    foreach ($phrase in @('No Results','(Untitled)','Choose preferred skin tone:','Copy Link to Clipboard','Edit Attributes',
            'Lock ratio','Enter Prefix','Validation Error','Please select a cross reference to insert.','Invalid Citation',
            'Div...','Emoji...','Term','Book Chapter','Journal Volume','Dissertation','Dataset')) {
        if (-not $bindings.ContainsKey($phrase) -or $visualLabels[$bindings[$phrase]] -notmatch '[\u4e00-\u9fff]') {
            throw "Missing Visual Editor display mapping: $phrase"
        }
    }
    foreach ($token in @('Div...', 'Emoji...')) {
        if (-not $visualLabels[$bindings[$token]].Contains($token)) { throw "Keep original search term: $token" }
    }
    foreach ($literal in @('Col','term','equation','BibTeX','CSL-JSON','CSL-YAML','YAML','PubMed','Crossref','DataCite')) {
        if ($bindings.ContainsKey($literal)) { throw "Keep inserted text, keywords and technical identifiers: $literal" }
    }
    # The Windows editor and Restart R share a shortcut. Filter the hint only if the current bindings collide.
    $commandBase = 'src/gwt/src/org/rstudio/studio/client/panmirror/command'
    $commandPath = "$commandBase/PanmirrorCommandUI.java"
    $palettePath = "$commandBase/PanmirrorCommandPaletteEntry.java"
    $commandUi = $EffectiveSource[$commandPath] -replace '\r\n', "`n"
    if (-not $commandUi -or -not $commandUi.Contains('PanmirrorCommands.CrossReference.equals(command_.id)') -or
        -not $commandUi.Contains('"zh_CN".equals(com.google.gwt.i18n.client.LocaleInfo.getCurrentLocale().getLocaleName())') -or
        $commandUi -notmatch 'keySequence_\.equals\([\s\S]*?\.getCommands\(\)\.restartR\(\)\.getKeySequence\(\)\)\)\s+return null;' -or
        $EffectiveSource[$palettePath] -notmatch 'if \(keySequence != null && command\.getShortcut\(\) != null\)') {
        throw 'Cross-reference hints must respect the active R restart binding.'
    }
    $rawUi = [IO.File]::ReadAllText((Join-Path $SourceRoot $commandPath)) -replace '\r\n', "`n"
    $rawPalette = [IO.File]::ReadAllText((Join-Path $SourceRoot $palettePath))
    $restoredUi = $commandUi -creplace '(?s)(public String getShortcut\(\)\s*\{\n).*?(      return shortcut_;)', '$1$2'
    $restoredPalette = $EffectiveSource[$palettePath].Replace('if (keySequence != null && command.getShortcut() != null)', 'if (keySequence != null)')
    if ($restoredUi -cne $rawUi -or $restoredPalette -cne $rawPalette) { throw 'Only the printed shortcut may change.' }
    $app = 'src/gwt/src/org/rstudio/studio/client/application'
    $about = "$app/ui/AboutDialogContents.java"
    $aboutLabels = ConvertFrom-JavaProperties -Path (Join-Path $TranslationRoot "upstream/$app/StudioClientApplicationConstants_zh_CN.properties")
    if (-not $EffectiveSource.ContainsKey($about) -or $EffectiveSource.ContainsKey("$app/ui/AboutDialog.java") -or
        $EffectiveSource[$about] -notmatch 'constants_\.releaseBuildSummary\(\s*info\.release_name,\s*StringUtil\.substring\(info\.commit, 0, 8\),\s*info\.date,' -or
        $EffectiveSource[$about] -notmatch '"windows"\.equals\(info\.os\) \? "Windows" : info\.os' -or
        $aboutLabels['versionBuildLabel'] -cne '构建号：' -or $aboutLabels['copyVersionButtonTitle'] -cne '复制版本信息') {
        throw 'About must format the official build fields for display only, preserving version copy and metadata.'
    }
    $summary = $aboutLabels['releaseBuildSummary'] -f 'Parrot Balsam','ba18049d','2026-12-09','Windows'
    if ($summary -cne '“Parrot Balsam” 正式版（Windows，2026-12-09，提交 ba18049d）') {
        throw "Unexpected Chinese release label: $summary"
    }
    $metadata = $EffectiveSource['src/node/desktop/src/main/build-info.ts']
    if (-not $metadata -or $metadata.Contains('Developer Build') -or -not $metadata.Contains('2026.12.0+298') -or
        -not $metadata.Contains('ba18049ddc46b417fa0fb7e08c5ff9ac10ba9438')) {
        throw 'Electron build metadata must match the stable release.'
    }
}
$inputFile=Join-Path ([IO.Path]::GetTempPath()) ('ui-display-'+[guid]::NewGuid().ToString('N')+'.json')
try {
    Write-JsonFile -Path $inputFile -Value @{grid=$EffectiveSource[$gridPath];labels=$labels;keyboard=$displaySources;shortcutLabels=$shortcutLocale;dataTable=$EffectiveSource[$tablePath]}
    $node=(Get-Command node -ErrorAction Stop).Source
    & $node (Join-Path $PSScriptRoot 'ui-display-fixtures.cjs') $inputFile
    if($LASTEXITCODE -ne 0){throw 'Data Viewer runtime fixtures failed'}
} finally { if(Test-Path -LiteralPath $inputFile){Remove-Item -LiteralPath $inputFile} }
Write-Host 'UI display paths PASS: localized menu fallback, identical shortcut identity/scope/bindings, GWT-to-grid messages and JS runtime fixtures.'
