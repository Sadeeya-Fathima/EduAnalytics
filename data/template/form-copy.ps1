# Windows PowerShell 5.1 / Windows Forms. Run from VS Code's terminal.
# Reads tab-separated .txt templates from the script's folder.
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$form = New-Object System.Windows.Forms.Form
$form.Text = 'Form Template Copier'
$form.ClientSize = New-Object System.Drawing.Size(570, 425)
$form.MinimumSize = New-Object System.Drawing.Size(586, 464)
$form.StartPosition = 'CenterScreen'
$form.TopMost = $true
$form.Font = New-Object System.Drawing.Font('Segoe UI', 10)

$picker = New-Object System.Windows.Forms.ComboBox
$picker.DropDownStyle = 'DropDownList'
$picker.SetBounds(12, 12, 546, 30)
$picker.Anchor = 'Top, Left, Right'
$form.Controls.Add($picker)

$list = New-Object System.Windows.Forms.ListView
$list.View = 'Details'
$list.FullRowSelect = $true
$list.MultiSelect = $false
$list.HideSelection = $false
$list.SetBounds(12, 52, 546, 270)
$list.Anchor = 'Top, Bottom, Left, Right'
[void]$list.Columns.Add('Field', 160)
[void]$list.Columns.Add('Value', 360)
$form.Controls.Add($list)

$copy = New-Object System.Windows.Forms.Button
$copy.Text = 'Copy selected'
$copy.SetBounds(12, 332, 145, 34)
$copy.Anchor = 'Bottom, Left'
$form.Controls.Add($copy)

$next = New-Object System.Windows.Forms.Button
$next.Text = 'Copy next (skip blanks)'
$next.SetBounds(165, 332, 214, 34)
$next.Anchor = 'Bottom, Left'
$form.Controls.Add($next)

$pin = New-Object System.Windows.Forms.CheckBox
$pin.Text = 'Always on top'
$pin.Checked = $true
$pin.SetBounds(390, 337, 150, 28)
$pin.Anchor = 'Bottom, Right'
$pin.Add_CheckedChanged({ $form.TopMost = $pin.Checked })
$form.Controls.Add($pin)

$status = New-Object System.Windows.Forms.Label
$status.SetBounds(12, 377, 546, 40)
$status.Anchor = 'Bottom, Left, Right'
$status.Text = 'Double-click a row to copy its value, or use Copy next.'
$form.Controls.Add($status)

$script:cursor = 0
$script:templates = @(Get-ChildItem -LiteralPath $PSScriptRoot -Filter '*.txt' -File | Sort-Object Name)
foreach ($file in $script:templates) { [void]$picker.Items.Add($file.BaseName) }

function Load-Template {
    $list.Items.Clear()
    $script:cursor = 0
    if ($picker.SelectedIndex -lt 0) { return }
    $path = $script:templates[$picker.SelectedIndex].FullName
    foreach ($line in (Get-Content -LiteralPath $path -Encoding UTF8)) {
        $parts = $line -split "`t", 2
        if ($parts.Count -ne 2) { continue }
        $field = $parts[0].Trim()
        $value = $parts[1].Trim()
        if (-not $field) { continue }
        $item = New-Object System.Windows.Forms.ListViewItem($field)
        [void]$item.SubItems.Add($value)
        $item.Tag = $value
        if ($value -eq '' -or $value -eq 'Leave blank') {
            $item.ForeColor = [System.Drawing.Color]::Gray
        }
        [void]$list.Items.Add($item)
    }
    $status.Text = 'Ready. Copy next starts at the first field.'
}

function Copy-Row([int]$index) {
    if ($index -lt 0 -or $index -ge $list.Items.Count) { return $false }
    $item = $list.Items[$index]
    $value = [string]$item.Tag
    if ($value -eq '' -or $value -eq 'Leave blank') {
        $status.Text = 'Leave this form field empty: ' + $item.Text
        return $false
    }
    try {
        Set-Clipboard -Value $value -ErrorAction Stop
        $item.Selected = $true
        $item.EnsureVisible()
        $status.Text = 'Copied: ' + $item.Text + ' - paste with Ctrl+V.'
        $script:cursor = $index + 1
        return $true
    } catch {
        $status.Text = 'Clipboard unavailable. Try copying again.'
        return $false
    }
}

$picker.Add_SelectedIndexChanged({ Load-Template })
$copy.Add_Click({ if ($list.SelectedIndices.Count -gt 0) { [void](Copy-Row $list.SelectedIndices[0]) } })
$list.Add_DoubleClick({ if ($list.SelectedIndices.Count -gt 0) { [void](Copy-Row $list.SelectedIndices[0]) } })
$next.Add_Click({
    while ($script:cursor -lt $list.Items.Count) {
        $value = [string]$list.Items[$script:cursor].Tag
        if ($value -eq '' -or $value -eq 'Leave blank') { $script:cursor++; continue }
        [void](Copy-Row $script:cursor)
        return
    }
    $status.Text = 'All nonblank fields copied. Click a row or reselect a template to repeat.'
    $script:cursor = 0
})
if ($picker.Items.Count -gt 0) { $picker.SelectedIndex = 0 }
else { $status.Text = 'No .txt templates found beside this script.' }
[void]$form.ShowDialog()
