$indexPath = "C:\Users\J501\.gemini\antigravity\scratch\BF8250105\index.html"
$content = [System.IO.File]::ReadAllText($indexPath, [System.Text.Encoding]::UTF8)

# 1. Update Top Bar Navigation
$oldTopBar = @'
      <div style="display: flex; gap: 10px;">
        <a class="action-btn" href="#beverage-analytics">
          <i class="fa-solid fa-chart-line"></i> 產業數據圖表
        </a>
        <button class="action-btn" onclick="window.print()">
          <i class="fa-solid fa-print"></i> 列印 / 轉成 PDF
        </button>
        <a class="action-btn primary" href="mailto:angielu0903555930@gmail.com">
          <i class="fa-solid fa-envelope"></i> 聯絡我
        </a>
      </div>
'@

$newTopBar = @'
      <div style="display: flex; gap: 10px; flex-wrap: wrap;">
        <a class="action-btn" href="#beverage-analytics">
          <i class="fa-solid fa-chart-pie"></i> 專案一：產業洞察
        </a>
        <a class="action-btn" href="#break-even-calculator">
          <i class="fa-solid fa-calculator"></i> 專案二：損益兩平試算機
        </a>
        <a class="action-btn" href="break-even-calculator.html" target="_blank" style="background: #e0f2fe; color: #0284c7; border-color: #bae6fd;">
          <i class="fa-solid fa-arrow-up-right-from-square"></i> 獨立試算工具
        </a>
        <button class="action-btn" onclick="window.print()">
          <i class="fa-solid fa-print"></i> 列印 / 轉成 PDF
        </button>
        <a class="action-btn primary" href="mailto:angielu0903555930@gmail.com">
          <i class="fa-solid fa-envelope"></i> 聯絡我
        </a>
      </div>
'@

if ($content.Contains($oldTopBar)) {
    $content = $content.Replace($oldTopBar, $newTopBar)
    Write-Host "Top bar updated successfully."
} else {
    Write-Host "Warning: oldTopBar not found."
}

# 2. Update Project 1 header with badge 【專案成果展示 01】
$oldP1Header = '<h2 class="card-title" style="margin-bottom: 4px; border-bottom: none; padding-bottom: 0;">' + "`r`n" + '            <i class="fa-solid fa-chart-pie" style="color: var(--primary-dark);"></i> 飲料店產業洞察與企業分析專區'

$newP1Header = '<span style="display: inline-block; background: #e0f2fe; color: #0284c7; font-size: 0.78rem; font-weight: 700; padding: 3px 10px; border-radius: 6px; margin-bottom: 6px;">' + "`r`n" + '            【專案成果展示 01】' + "`r`n" + '          </span>' + "`r`n" + '          <h2 class="card-title" style="margin-bottom: 4px; border-bottom: none; padding-bottom: 0;">' + "`r`n" + '            <i class="fa-solid fa-chart-pie" style="color: var(--primary-dark);"></i> 飲料店產業洞察與企業分析專區'

if ($content.Contains($oldP1Header)) {
    $content = $content.Replace($oldP1Header, $newP1Header)
    Write-Host "Project 1 badge added."
} else {
    # Try LF version
    $oldP1HeaderLF = $oldP1Header.Replace("`r`n", "`n")
    $newP1HeaderLF = $newP1Header.Replace("`r`n", "`n")
    if ($content.Contains($oldP1HeaderLF)) {
        $content = $content.Replace($oldP1HeaderLF, $newP1HeaderLF)
        Write-Host "Project 1 badge added (LF)."
    } else {
        Write-Host "Warning: oldP1Header not matched."
    }
}

# 3. Add Custom CSS for Calculator before </style>
$calcStyles = @'
    /* ==================== 專案二：商業損益兩平試算機專屬樣式 ==================== */
    .bep-dashboard-grid {
      display: grid;
      grid-template-columns: 360px 1fr;
      gap: 22px;
      align-items: start;
      margin-top: 20px;
    }
    @media (max-width: 992px) {
      .bep-dashboard-grid {
        grid-template-columns: 1fr;
      }
    }
    .bep-controls-card {
      background: #f8fafc;
      border: 1px solid var(--border);
      border-radius: 14px;
      padding: 20px;
    }
    .bep-param-group {
      margin-bottom: 18px;
      background: white;
      border: 1px solid #e2e8f0;
      border-radius: 12px;
      padding: 12px 14px;
      transition: all 0.2s;
    }
    .bep-param-group:hover, .bep-param-group:focus-within {
      border-color: #38bdf8;
      box-shadow: 0 2px 8px rgba(2,132,199,0.06);
    }
    .bep-label-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 8px;
      font-size: 0.86rem;
      font-weight: 700;
    }
    .bep-input-row {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 10px;
    }
    .bep-num-input {
      flex: 1;
      padding: 7px 10px;
      font-size: 0.95rem;
      font-weight: 700;
      border: 1px solid #cbd5e1;
      border-radius: 8px;
      text-align: right;
      color: #0f172a;
      font-family: 'Plus Jakarta Sans', monospace;
    }
    .bep-num-input:focus {
      outline: none;
      border-color: #0284c7;
      box-shadow: 0 0 0 3px rgba(2,132,199,0.15);
    }
    .bep-slider {
      -webkit-appearance: none;
      width: 100%;
      height: 6px;
      border-radius: 9999px;
      background: #e2e8f0;
      outline: none;
      cursor: pointer;
    }
    .bep-slider::-webkit-slider-thumb {
      -webkit-appearance: none;
      width: 18px;
      height: 18px;
      border-radius: 50%;
      background: #0284c7;
      border: 2px solid white;
      box-shadow: 0 1px 4px rgba(0,0,0,0.25);
      cursor: pointer;
    }
    .bep-scenario-pills {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
      margin-bottom: 18px;
    }
    .bep-pill {
      border: 1px solid #cbd5e1;
      background: white;
      color: #334155;
      padding: 6px 14px;
      border-radius: 9999px;
      font-size: 0.82rem;
      font-weight: 600;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      transition: all 0.2s;
    }
    .bep-pill:hover {
      border-color: #0284c7;
      color: #0284c7;
      background: #f0f9ff;
    }
    .bep-pill.active {
      background: #0284c7;
      color: white;
      border-color: #0284c7;
    }
    .bep-kpi-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 14px;
      margin-bottom: 20px;
    }
    @media (max-width: 680px) {
      .bep-kpi-grid {
        grid-template-columns: 1fr;
      }
    }
    .bep-kpi-box {
      background: white;
      border: 1px solid var(--border);
      border-radius: 14px;
      padding: 16px 18px;
      position: relative;
      overflow: hidden;
    }
    .bep-kpi-box::before {
      content: '';
      position: absolute;
      top: 0; left: 0; right: 0;
      height: 4px;
      background: #0284c7;
    }
    .bep-kpi-box.profit-healthy::before { background: #059669; }
    .bep-kpi-box.profit-loss::before { background: #dc2626; }
    .bep-kpi-val {
      font-size: 1.65rem;
      font-weight: 800;
      color: #0f172a;
      margin: 6px 0;
      font-family: 'Plus Jakarta Sans', sans-serif;
    }
    .bep-ai-box {
      background: linear-gradient(135deg, #f0fdf4 0%, #ecfdf5 100%);
      border: 1px solid #a7f3d0;
      border-radius: 14px;
      padding: 16px 18px;
      margin-top: 20px;
    }
    .bep-ai-box.warning {
      background: linear-gradient(135deg, #fef2f2 0%, #fff1f2 100%);
      border-color: #fecaca;
    }
    .bep-sens-table {
      width: 100%;
      border-collapse: collapse;
      font-size: 0.82rem;
      text-align: center;
      margin-top: 14px;
    }
    .bep-sens-table th, .bep-sens-table td {
      padding: 8px 10px;
      border: 1px solid #e2e8f0;
    }
    .bep-sens-table th {
      background: #f8fafc;
      font-weight: 700;
    }
</style>
'@

if ($content.Contains("</style>")) {
    $content = $content.Replace("</style>", "$calcStyles")
    Write-Host "Styles appended."
}

[System.IO.File]::WriteAllText($indexPath, $content, [System.Text.Encoding]::UTF8)
Write-Host "Step 1 completed."
