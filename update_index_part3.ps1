$indexPath = "C:\Users\J501\.gemini\antigravity\scratch\BF8250105\index.html"
$content = [System.IO.File]::ReadAllText($indexPath, [System.Text.Encoding]::UTF8)

# 1. Update knowledgeBase with 介紹損益兩平試算專案
$targetKb = "'介紹你的產業分析專案': {"
$newKbEntry = @'
        '介紹損益兩平試算專案': {
          hasCalculatorBtn: true,
          text: `🎯 這是昱安發揮企業管理 <strong>CVP (Cost-Volume-Profit) 本量利決策模型</strong> 所開發的現代化互動專案：<br><br>
          <strong>【商業經營損益兩平 & 獲利敏感度動態試算機】</strong><br>
          <ul>
            <li><strong>實務門市情境：</strong>以商業手搖茶飲門市（預設月固定成本 12 萬、平均售價 150 元、變動成本 60 元）為核心，支援電商美妝與寵物露營區等商業主題。</li>
            <li><strong>及時參數雙向連動：</strong>提供 4 大直覺滑桿與數字輸入框（售價、單位變動成本、每月固定成本、預估銷售量），拖移時數值即時連動！</li>
            <li><strong>三大關鍵財務 KPI：</strong>損益兩平銷售量、損益兩平營業額、預估月淨利潤（獲利翡翠綠、虧損警示紅即時變色）。</li>
            <li><strong>動態損益交叉圖表：</strong>採用 Chart.js 繪製總營收線與總成本線，精準標記損益兩平點 (BEP)。</li>
            <li><strong>AI 經營決策診斷引擎：</strong>自動依據安全邊際率評估風險健康度，並即時產出獲利敏感度優化建議。</li>
          </ul>
          歡迎點擊下方按鈕直接跳轉體驗動態試算！`
        },
        '介紹你的產業分析專案': {
'@

if ($content.Contains($targetKb)) {
    $content = $content.Replace($targetKb, $newKbEntry)
    Write-Host "knowledgeBase entry added."
} else {
    Write-Host "Warning: targetKb not found."
}

# 2. Update matchAnswer with keywords for break-even
$targetMatch = "if (q.includes('專案') || q.includes('產業')"
$newMatch = @'
        if (q.includes('兩平') || q.includes('損益') || q.includes('試算') || q.includes('計算機') || q.includes('獲利') || q.includes('毛利') || q.includes('成本') || q.includes('敏感度') || q.includes('專案二') || q.includes('cvp')) {
          return knowledgeBase['介紹損益兩平試算專案'];
        }
        if (q.includes('專案') || q.includes('產業')
'@

if ($content.Contains($targetMatch)) {
    $content = $content.Replace($targetMatch, $newMatch)
    Write-Host "matchAnswer updated."
} else {
    Write-Host "Warning: targetMatch not found."
}

# 3. Add hasCalculatorBtn navigation in appendBotMessageWithTyping
$targetNavBtn = "if (answerData.hasProjectBtn) {"
$newNavBtn = @'
        // 若需要專案二（損益兩平試算機）跳轉按鈕
        if (answerData.hasCalculatorBtn) {
          const btn2 = document.createElement('button');
          btn2.className = 'ai-project-nav-btn';
          btn2.style.background = 'linear-gradient(135deg, #0284c7, #0369a1)';
          btn2.innerHTML = '<i class="fa-solid fa-calculator"></i> 立即跳轉至「專案二：商業損益兩平試算機」';
          btn2.onclick = function() {
            const targetSection = document.getElementById('break-even-calculator');
            if (targetSection) {
              targetSection.scrollIntoView({ behavior: 'smooth', block: 'start' });
              targetSection.style.transition = 'all 0.5s ease';
              targetSection.style.boxShadow = '0 0 0 4px rgba(2, 132, 199, 0.4)';
              setTimeout(() => {
                targetSection.style.boxShadow = '';
              }, 1800);
            }
            if (window.innerWidth <= 480) {
              toggleModal(false);
            }
          };
          bubble.appendChild(document.createElement('br'));
          bubble.appendChild(btn2);
        }

        if (answerData.hasProjectBtn) {
'@

if ($content.Contains($targetNavBtn)) {
    $content = $content.Replace($targetNavBtn, $newNavBtn)
    Write-Host "Calculator nav button added to chatbot."
} else {
    Write-Host "Warning: targetNavBtn not found."
}

# 4. Append Project 2 JavaScript logic before </body>
$project2Script = @'
  <!-- Project 2 Break-Even Calculator Interactive Logic -->
  <script>
    (function() {
      const idxScenarios = {
        boba: { p: 150, vc: 60, fc: 120000, q: 2000, pMax: 600, vcMax: 400, fcMax: 400000, qMax: 5000 },
        cosmetics: { p: 680, vc: 260, fc: 85000, q: 500, pMax: 2000, vcMax: 1000, fcMax: 300000, qMax: 2000 },
        glamping: { p: 3200, vc: 800, fc: 250000, q: 150, pMax: 8000, vcMax: 3000, fcMax: 800000, qMax: 600 }
      };

      let idxCvpChart = null;

      window.idxApplyPreset = function(key) {
        const s = idxScenarios[key];
        if (!s) return;

        document.querySelectorAll('.bep-pill').forEach(btn => btn.classList.remove('active'));
        const activeBtn = document.getElementById(`idxPreset${key.charAt(0).toUpperCase() + key.slice(1)}`);
        if (activeBtn) activeBtn.classList.add('active');

        const pSlider = document.getElementById('idxPriceSlider');
        const vcSlider = document.getElementById('idxVcSlider');
        const fcSlider = document.getElementById('idxFcSlider');
        const qSlider = document.getElementById('idxQtySlider');

        if (pSlider) pSlider.max = s.pMax;
        if (vcSlider) vcSlider.max = s.vcMax;
        if (fcSlider) fcSlider.max = s.fcMax;
        if (qSlider) qSlider.max = s.qMax;

        document.getElementById('idxPriceInput').value = s.p;
        if (pSlider) pSlider.value = s.p;
        document.getElementById('idxVcInput').value = s.vc;
        if (vcSlider) vcSlider.value = s.vc;
        document.getElementById('idxFcInput').value = s.fc;
        if (fcSlider) fcSlider.value = s.fc;
        document.getElementById('idxQtyInput').value = s.q;
        if (qSlider) qSlider.value = s.q;

        idxRecalculate();
      };

      function idxSetupSync(numId, rangeId) {
        const num = document.getElementById(numId);
        const range = document.getElementById(rangeId);
        if (!num || !range) return;

        num.addEventListener('input', () => {
          let val = parseFloat(num.value) || 0;
          if (val > parseFloat(range.max)) range.max = val * 1.5;
          range.value = val;
          idxRecalculate();
        });

        range.addEventListener('input', () => {
          num.value = range.value;
          idxRecalculate();
        });
      }

      function idxRecalculate() {
        const P = Math.max(0, parseFloat(document.getElementById('idxPriceInput')?.value) || 0);
        const VC = Math.max(0, parseFloat(document.getElementById('idxVcInput')?.value) || 0);
        const FC = Math.max(0, parseFloat(document.getElementById('idxFcInput')?.value) || 0);
        const Q = Math.max(0, parseFloat(document.getElementById('idxQtyInput')?.value) || 0);

        const unitCM = P - VC;
        const cmRatio = P > 0 ? (unitCM / P) : 0;
        const isLossPerUnit = unitCM <= 0;

        const dangerEl = document.getElementById('idxDangerCallout');
        if (dangerEl) dangerEl.style.display = isLossPerUnit ? 'block' : 'none';

        let bepUnits = Infinity;
        let bepRevenue = Infinity;
        if (unitCM > 0) {
          bepUnits = Math.ceil(FC / unitCM);
          bepRevenue = bepUnits * P;
        }

        const totalRevenue = Q * P;
        const totalCost = FC + (Q * VC);
        const netProfit = totalRevenue - totalCost;

        let marginOfSafetyPercent = 0;
        if (bepUnits !== Infinity && bepUnits > 0 && Q > 0) {
          marginOfSafetyPercent = ((Q - bepUnits) / Q) * 100;
        }

        // Update KPIs
        const elBepUnits = document.getElementById('idxKpiBepUnits');
        const elBepDaily = document.getElementById('idxKpiBepDaily');
        const elBepRev = document.getElementById('idxKpiBepRev');
        const elCmRatio = document.getElementById('idxKpiCmRatio');
        const elProfitBox = document.getElementById('idxProfitBox');
        const elProfitIcon = document.getElementById('idxProfitIcon');
        const elNetProfit = document.getElementById('idxKpiNetProfit');
        const elMos = document.getElementById('idxKpiMos');

        if (isLossPerUnit) {
          if (elBepUnits) elBepUnits.innerHTML = `<span style="color:#dc2626; font-size:1.15rem;">無法兩平</span>`;
          if (elBepDaily) elBepDaily.textContent = '售價≤變動成本';
          if (elBepRev) elBepRev.innerHTML = `<span style="color:#dc2626; font-size:1.15rem;">無兩平點</span>`;
          if (elCmRatio) elCmRatio.textContent = '毛利率 ≤ 0%';
        } else {
          if (elBepUnits) elBepUnits.innerHTML = `${bepUnits.toLocaleString()} <span style="font-size:0.85rem; font-weight:500;">件</span>`;
          const daily = Math.ceil(bepUnits / 30);
          if (elBepDaily) elBepDaily.textContent = `日均約 ${daily} 件 · 單位毛利 NT$ ${Math.round(unitCM)}`;
          if (elBepRev) elBepRev.textContent = `NT$ ${Math.round(bepRevenue).toLocaleString()}`;
          if (elCmRatio) elCmRatio.textContent = `邊際貢獻率 ${(cmRatio * 100).toFixed(1)}%`;
        }

        const isProfitable = netProfit >= 0;
        if (elProfitBox) {
          elProfitBox.className = `bep-kpi-box ${isProfitable ? 'profit-healthy' : 'profit-loss'}`;
        }
        if (elProfitIcon) {
          elProfitIcon.style.color = isProfitable ? '#059669' : '#dc2626';
        }
        if (elNetProfit) {
          elNetProfit.style.color = isProfitable ? '#059669' : '#dc2626';
          elNetProfit.textContent = `${isProfitable ? '+' : '-'} NT$ ${Math.round(Math.abs(netProfit)).toLocaleString()}`;
        }
        if (elMos) {
          if (isProfitable) {
            elMos.innerHTML = `<span style="color:#059669; font-weight:600;">安全邊際率 +${marginOfSafetyPercent.toFixed(1)}% (穩健)</span>`;
          } else {
            elMos.innerHTML = `<span style="color:#dc2626; font-weight:600;">未達兩平 (尚缺 ${bepUnits !== Infinity ? (bepUnits - Q).toLocaleString() : 'N/A'} 件)</span>`;
          }
        }

        // Update AI Advice Box
        const aiBox = document.getElementById('idxAiBox');
        const aiQuote = document.getElementById('idxAiQuote');
        const aiDetail = document.getElementById('idxAiDetail');

        if (isLossPerUnit) {
          if (aiBox) aiBox.className = 'bep-ai-box warning';
          if (aiQuote) {
            aiQuote.style.color = '#991b1b';
            aiQuote.textContent = `🚨 緊急警訊：單位售價小於變動成本，每多賣一件即虧損 NT$ ${Math.abs(unitCM)}！請立即調升售價或降低變動成本。`;
          }
          if (aiDetail) {
            aiDetail.innerHTML = `<strong>診斷建議：</strong>變動成本偏高（食材包材與手續費佔比 > 100%）。建議重新核算產品配方，或捆綁高毛利品項拉高均價。`;
          }
        } else if (netProfit < 0) {
          const gap = bepUnits - Q;
          if (aiBox) aiBox.className = 'bep-ai-box warning';
          if (aiQuote) {
            aiQuote.style.color = '#991b1b';
            aiQuote.textContent = `⚠️ 目前未達損益兩平（每月虧損 NT$ ${Math.round(Math.abs(netProfit)).toLocaleString()}），距離損益兩平尚差 ${gap.toLocaleString()} 件！`;
          }
          if (aiDetail) {
            aiDetail.innerHTML = `<strong>三大自救建議：</strong>1. 提升平均客單價（推廣加料、大杯或雙杯組合） 2. 精簡固定支出（評估租金與水電節能） 3. 加強促銷提高平日離峰出杯量。`;
          }
        } else {
          if (aiBox) aiBox.className = 'bep-ai-box';
          if (aiQuote) {
            aiQuote.style.color = '#065f46';
            aiQuote.textContent = `✨ 營運體質健康！目前安全邊際率達 ${marginOfSafetyPercent.toFixed(1)}%，每月穩健獲利 NT$ ${Math.round(netProfit).toLocaleString()}！`;
          }
          const priceBoost = Q * (P * 0.05);
          if (aiDetail) {
            aiDetail.innerHTML = `<strong>獲利敏感度槓桿提示：</strong>若將平均售價微幅調升 5% (+NT$ ${(P*0.05).toFixed(1)})，每月淨利潤將直接增加 <strong>NT$ ${Math.round(priceBoost).toLocaleString()} 元</strong>！此外落實原物料先進先出 (FIFO) 降低 3% 耗損，等同為門市直接省下數千元純利。`;
          }
        }

        renderIdxSensTable(P, VC, FC, Q);
        renderIdxChart(P, VC, FC, Q, bepUnits);
      }

      function renderIdxSensTable(baseP, baseVC, baseFC, baseQ) {
        const table = document.getElementById('idxSensTable');
        if (!table) return;

        const qRatios = [0.8, 1.0, 1.2];
        const pRatios = [0.9, 1.0, 1.1];

        let html = `<thead><tr><th>銷量 \\ 售價</th>`;
        pRatios.forEach(pm => {
          const pVal = Math.round(baseP * pm);
          const label = pm === 1.0 ? '基準售價' : `${((pm - 1.0) * 100).toFixed(0)}% (NT$ ${pVal})`;
          html += `<th>${label}</th>`;
        });
        html += `</tr></thead><tbody>`;

        qRatios.forEach(qm => {
          const qVal = Math.round(baseQ * qm);
          const qLabel = qm === 1.0 ? '基準銷量' : `${qm > 1.0 ? '+' : ''}${((qm - 1.0) * 100).toFixed(0)}% (${qVal}件)`;
          html += `<tr><td style="font-weight:700; background:#f8fafc;">${qLabel}</td>`;

          pRatios.forEach(pm => {
            const testP = baseP * pm;
            const testProfit = (qVal * (testP - baseVC)) - baseFC;
            const isBase = (qm === 1.0 && pm === 1.0);

            let bg = testProfit >= 0 ? '#f0fdf4' : '#fef2f2';
            let color = testProfit >= 0 ? '#15803d' : '#b91c1c';
            let border = isBase ? 'border: 2px solid #0284c7;' : '';

            const sign = testProfit > 0 ? '+' : '';
            html += `<td style="background:${bg}; color:${color}; font-weight:700; ${border}">${sign}NT$ ${Math.round(testProfit).toLocaleString()}</td>`;
          });
          html += `</tr>`;
        });
        html += `</tbody>`;
        table.innerHTML = html;
      }

      function renderIdxChart(P, VC, FC, Q, bepUnits) {
        const canvas = document.getElementById('idxCvpChartCanvas');
        if (!canvas) return;
        const ctx = canvas.getContext('2d');

        let maxQ = Math.max(Q * 1.6, 2500);
        if (bepUnits !== Infinity && bepUnits > 0) maxQ = Math.max(maxQ, bepUnits * 1.6);
        maxQ = Math.ceil(maxQ / 100) * 100;

        const steps = 20;
        const stepSize = maxQ / steps;
        const labels = [];
        const revData = [];
        const costData = [];
        const fcData = [];

        for (let i = 0; i <= steps; i++) {
          const curQ = Math.round(i * stepSize);
          labels.push(curQ);
          revData.push(curQ * P);
          costData.push(FC + (curQ * VC));
          fcData.push(FC);
        }

        if (idxCvpChart) {
          idxCvpChart.destroy();
        }

        idxCvpChart = new Chart(ctx, {
          type: 'line',
          data: {
            labels: labels,
            datasets: [
              {
                label: '總營收',
                data: revData,
                borderColor: '#0284c7',
                borderWidth: 3,
                tension: 0.1,
                pointRadius: 0,
                pointHoverRadius: 5
              },
              {
                label: '總成本',
                data: costData,
                borderColor: '#ef4444',
                borderWidth: 2.8,
                tension: 0.1,
                pointRadius: 0,
                pointHoverRadius: 5
              },
              {
                label: '固定成本',
                data: fcData,
                borderColor: '#94a3b8',
                borderWidth: 1.5,
                borderDash: [5, 5],
                pointRadius: 0,
                pointHoverRadius: 0
              }
            ]
          },
          options: {
            responsive: true,
            maintainAspectRatio: false,
            interaction: { mode: 'index', intersect: false },
            plugins: {
              legend: { display: false },
              tooltip: {
                callbacks: {
                  title: (items) => `銷量: ${Number(items[0].label).toLocaleString()} 件`,
                  label: (ctx) => ` ${ctx.dataset.label}: NT$ ${Math.round(ctx.raw).toLocaleString()}`
                }
              }
            },
            scales: {
              x: {
                grid: { color: '#f1f5f9' },
                ticks: {
                  callback: function(val) { return Number(this.getLabelForValue(val)).toLocaleString(); }
                }
              },
              y: {
                grid: { color: '#f1f5f9' },
                ticks: {
                  callback: function(val) {
                    if (val >= 1000000) return (val / 1000000).toFixed(1) + 'M';
                    if (val >= 1000) return (val / 1000).toFixed(0) + 'k';
                    return val;
                  }
                }
              }
            }
          }
        });
      }

      document.addEventListener('DOMContentLoaded', () => {
        idxSetupSync('idxPriceInput', 'idxPriceSlider');
        idxSetupSync('idxVcInput', 'idxVcSlider');
        idxSetupSync('idxFcInput', 'idxFcSlider');
        idxSetupSync('idxQtyInput', 'idxQtySlider');
        idxRecalculate();
      });
    })();
  </script>
</body>
'@

if ($content.Contains("</body>")) {
    $content = $content.Replace("</body>", "$project2Script")
    Write-Host "Project 2 Script appended before </body>."
} else {
    Write-Host "Warning: </body> not found."
}

[System.IO.File]::WriteAllText($indexPath, $content, [System.Text.Encoding]::UTF8)
Write-Host "Step 3 completed successfully."
