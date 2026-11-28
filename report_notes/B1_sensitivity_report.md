# Sensitivity study (mapped to main.tex)

Order and headings follow main.tex (Overleaf, GitHub sync 2026-11-27 13:33). Only the sections this study feeds. Each block moves into the LaTeX section with the same number. Figures are the report versions from PlotsReport with their report captions.

> **Numbers updated 2026-11-27** to the recompute of 2026-11-24 (SST > 272 K, all 78 scan positions; `rerun_2026-11-24.md`). **Iteration 2 (2026-11-28):** done callouts and old highlights removed; green = changed by Claude in this round.

## 2 Theory

### 2.4 Sensitivity of the brightness temperature to the ERA5 inputs

*main.tex:* RTM sweep (B1), SIC change per 1 sigma; WITHOUT the L study (-> Results). Wind and the other inputs scale linearly with SIC (water effects largest at c = 0). The sweep figure is now input here (moved from 5.2 on 2026-11-28).

> [!CAUTION] 🛑
> DONE TODO: Drop the separate intro and write two short lead-ins instead, because the LaTeX has no intro for this part. 📍 Stelle: „The RTM correction uses five ERA5 inputs“ 📝 Notiz: done 2026-11-28. Your (2.4) sentence stays here, the (5.2) sentence now opens Results 5.2, the old intro sentence (two complementary approaches a, b / c, d) is deleted.

The RTM correction uses five ERA5 inputs: water vapour V, wind speed W, cloud liquid water L, sea surface temperature Ts and ice temperature Ti. Here we show how strongly the SIC reacts to each input in the model alone.

#### RTM sweep (method)

<span style="background-color: rgb(182, 242, 182)">We sweep each input in the RTM alone to see how large each effect on the correction can be.</span> For this, one input is varied over its physical range while the other inputs stay at their February 1973 (1–27 Feb) mean of the tie-point clusters of each hemisphere. One exception is L. L is set to L = 0 in the V, W, Ts and Ti sweeps. We do this because L would otherwise influence the other sweeps, and we do not have true values for L. The L sweep keeps the other values at the mean. To also look at different incidence angles, we plot at θ = 0°, 30° and 50° for water (c = 0 %) and ice (c = 100 %). The sweep ranges (V 0–30 kg/m², W 0–25 m/s, L 0–1 kg/m², Ts 271–290 K, Ti 240–273 K) are wider than the observed values. This way we see the general behaviour of the model. The observed 5–95 % range has a white background, values outside it are shaded grey, and the grey line marks the mean.

#### Sensitivity per 1σ (method)

Within the plot we also mark the ±1σ per parameter with a dotted line. At these x-coordinates we look at the 50° incidence angle for ice and water. The sensitivity per 1σ is half the SIC difference between mean + 1σ and mean − 1σ of the observed tie-point pixels<span style="background-color: rgb(182, 242, 182)"> (for V, W and L the lower end is not taken below 0)</span>. These numbers are also shown in Table 1, converted from ΔT_B to SIC in % by dividing by the ice–water contrast of the corrected tie points of each hemisphere (Arctic 83 K, Antarctic 76 K).

> [!CAUTION] 🛑
> DONE TODO: Say exactly what the 1σ number is. 📍 Stelle: „The sensitivity per 1σ is half the SIC difference“ 📝 Notiz: Antwort: ja, deine Version passt. Ich habe nur zwei Kleinigkeiten ergänzt: der Halbsatz „lower end not below 0 for V, W and L“ (wichtig für L: mean 0.19, σ 0.34, mean − σ wäre negativ) und die Tabelle-1-Unterschrift sagt jetzt „per 1σ“ statt „+1σ“. Die br-Umbrüche sind raus.

> [!CAUTION] 🛑
> DONE TODO: Move the sweep figure to Theory 2.4. 📍 Stelle: „Within the plot we also mark the“ 📝 Notiz: done 2026-11-28 in main.tex: the input line for B1e sweep sic antarctic now sits in 2.4 (removed from 5.2), pushed to the GitHub repo. Please pull in Overleaf (Menu, GitHub, Pull GitHub changes).

#### Sweep results

![B1e_sweep_sic_antarctic](../PlotsReport/main/B1e_sweep_sic_antarctic.png)**Figure `fig:B1e_sweep_sic_antarctic`:** RTM sweep for the Antarctic (Task 2): change in SIC when one ERA5 input is varied over its full range while all others stay at the February 1973 mean of the tie-point cluster. Solid lines show open water (c = 0 %), dashed lines ice (c = 100 %); light to dark marks incidence angles of 0°, 30° and 50°. Each curve is zero at the mean of its own cluster, and L = 0 in the V, W, Ts and Ti sweeps. The white band is the observed 5–95 % range, the grey line the mean, and the dotted lines ±1σ of the open-water pixels (ice pixels for Ti). The box gives the SIC change per 1σ at 50°; the right axis shows the same change as ΔT_B. The Arctic is shown in Fig. `fig:B1e_sweep_sic_arctic`.

![B1e_sweep_sic_arctic](../PlotsReport/appendix/B1e_sweep_sic_arctic.png)**Figure `fig:B1e_sweep_sic_arctic`:** RTM sweep for the Arctic, as in Fig. `fig:B1e_sweep_sic_antarctic`. *(appendix A)*

> [!CAUTION] 🛑
> DONE TODO: Make c consistent in the captions. 📍 Stelle: „Solid lines show open water“ 📝 Notiz: done 2026-11-28: c = 0 % / c = 100 % now in this caption, in PlotsReport captions.md and figures.tex, and in Figures/tex on Overleaf (pushed, please Pull in Overleaf). Warum du das nicht bearbeiten konntest: Absätze mit Bild waren im Board nur lesbar (Bild + Unterschrift = ein Absatz). Ist im Board behoben, die Bildunterschrift ist jetzt direkt editierbar, das Bild selbst bleibt fest.

The results for the RTM sweep show that all effects are nearly linear over the observed range. For a pixel with concentration c the effect lies between the water curve (c = 0 <span style="background-color: rgb(182, 242, 182)">%</span>) and the ice curve (c = 100 <span style="background-color: rgb(182, 242, 182)">%</span>) and scales about linearly with c, so the atmospheric and wind effects are largest over open water.

> [!CAUTION] 🛑
> DONE TODO: Add the point that main.tex asks for in Theory 2.4: the effects scale linearly with the SIC. 📍 Stelle: „For a pixel with concentration c“ 📝 Notiz: 0 bis 100 % ist gut. Ich habe nur das %-Zeichen ergänzt (c = 0 % / c = 100 %), auch oben im Methodenabsatz. Die Figure-Unterschrift sagt noch c = 1, dafür gibt es oben eine neue Karte.

The wind curve for water flattens towards high wind speeds. This is caused by the roughness cap: σ² ≤ 0.07 above ≈ 19.5 m/s.

The water vapour V, wind speed W and cloud liquid L (water curves) all show a similar type of result. The effect on the water is biggest and gets bigger with the incidence angle θ. The factor is about 1.7–2.3 from 0° to 50° (V and L ≈ 1.7, W ≈ 2.3). The reason is the longer path 1/cos θ and the lower H-pol emissivity, which reflects more sky.

The effect of these changes in T_B on the SIC is bigger or smaller in the Arctic and Antarctic, depending on each ice–water contrast. The effects on the ice are in general smaller than the ones on water, and the factor with the biggest effect is the ice temperature Ti. The sea surface temperature Ts does not have a notable impact on the SIC; on water it is about −0.5 %.

**Table 1:** <span style="background-color: rgb(182, 242, 182)">SIC change per 1σ of each input at θ = 50° (RTM sweep, Fig. B1e): half the difference between mean + 1σ and mean − 1σ</span>; 1σ of the observed tie-point pixels in brackets.

| Input | Arctic water | Antarctic water | Arctic ice | Antarctic ice |
| --- | --- | --- | --- | --- |
| V | +6.3 % (1σ = 4.3 kg/m²) | +6.6 % (4.2 kg/m²) | +0.3 % | +0.5 % |
| W | +4.4 % (4.6 m/s) | +4.1 % (3.8 m/s) | 0 | 0 |
| L (not corr.) | +11.0 % (0.34 kg/m²) | +9.6 % (0.26 kg/m²) | +0.3 % | +0.5 % |
| Ts | −0.5 % (2.6 K) | −0.5 % (2.3 K) | 0 | 0 |
| Ti | 0 | 0 | +2.7 % (2.6 K) | +1.5 % (1.3 K) |

In total the effect of L is largest, second is V, then W; Ts has a rather small influence and Ti acts only over ice.

## 4 Methodology

### 4.4 Evaluation

*main.tex:* std (and mean) of open-water SIC, angle bins, case-study selection. Section owner: Axel. **Decided with Axel (2026-11-28):** the sensitivity sweep stays in Theory 2.4, the Task 2 methods (exclusion test, real pixels vs. model, L study) go into Results 5.2, each in front of its result. Nothing from this study goes into 4.4.

> [!CAUTION] 🛑
> DONE TODO: Decide where the three Task 2 method paragraphs go. 📍 Stelle: „Nothing from this study goes into 4.4“ 📝 Notiz: done 2026-11-28 nach deiner Entscheidung: die drei Methodenabsätze stehen jetzt in 5.2 jeweils direkt vor ihrem Ergebnis (Exclusion test, Real pixels vs. model, L study), Wortlaut unverändert. Die alte Karte zu den Bins (DONE) ist raus. In main.tex steht der Kommentar in 4.4 jetzt entsprechend (gepusht).

> [!CAUTION] 🛑
> DONE TODO: Agree with Axel who writes the Task 2 methods. 📍 Stelle: „We rerun the RTM correction without one input“ 📝 Notiz: done 2026-11-28: comment in main.tex 4.4 says that Jo writes the Task 2 methods (exclusion test, L study, real pixels vs. model) and that they may move. Zu deiner Frage (rausziehen aus der Methodik): siehe neue Karte direkt darunter.

## 5 Results

### 5.2 Most important parameters for the correction

*main.tex:* Task 2: exclusion test, data vs. RTM, L study (cluster-mean L vs. per-pixel L). Figures input here: B1c exclusion, B1f, B1g, B1i, B7 correction map (B1e sweep moved to 2.4).

In Task 2 we evaluate by exclusion which ERA5 inputs are most important for the correction. V, W, Ts and Ti are taken per pixel; L stays at the cluster mean, following Kolbe et al. (2024).

#### Exclusion test

![B1c_exclusion](../PlotsReport/main/B1c_exclusion.png)**Figure `fig:B1c_exclusion`:** Exclusion test (Task 2): how much the SIC noise grows when one ERA5 input is left out of the RTM correction, 1–27 February 1973. The bars show the standard deviation of the SIC (mean of the daily values) for the open-water (left) and ice (right) tie-point pixels; (a, b) Arctic, (c, d) Antarctic. The number in brackets is the increase over the full correction (dashed line). Cloud liquid water L is never corrected.

<span style="background-color: rgb(182, 242, 182)">We rerun the RTM correction without one input at a time to see its effect on the real 1973 data (exclusion test).</span> Leaving an input out means that it is set to its reference value in the RTM run, so it no longer corrects anything. This is done for V, W, Ts and Ti. L is never taken per pixel. The daily std is averaged over 1–27 Feb 1973. We compare the daily std of the SIC of the open-water and ice tie points with the full correction, so we see the influence of each input in our real data.

The exclusion test (Fig. B1c) shows how much each input reduces the noise in the real 1973 data. Over water V and W matter most, as the sweep in Section 2.4 predicts, but in the Arctic W is slightly ahead of V<span style="background-color: rgb(182, 242, 182)"> (+1.54 vs. +1.13 %). On ice Ti has the biggest impact (+1.44 % in the Arctic).</span> The single increases add up roughly to the increase without any correction (e.g. 2.73 vs. 2.64 % for Arctic water)<span style="background-color: rgb(182, 242, 182)">, so the inputs act almost independently; only over Antarctic water the sum is smaller (1.41 vs. 1.71 %).</span> Leaving out Ts changes the std by at most 0.05 %.

> [!CAUTION] 🛑
> DONE TODO: Decide between Table 2 and the exclusion figure, since both show the same numbers. 📍 Stelle: „The exclusion test (Fig. B1c) shows“ 📝 Notiz: done 2026-11-28: old Table 2 deleted, figure stays. The two text paragraphs said the same thing twice and are merged into one; the doubled Ts sentence (≤ +0.01 % and at most 0.05 %) is now only the correct one. Tables renumbered: the new per-σ table is Table 2, the L study table is Table 3.

#### Real pixels vs. model

![B1f_scatter_ow](../PlotsReport/main/B1f_scatter_ow.png)**Figure `fig:B1f_scatter_ow`:** SIC of the open-water tie-point pixels against one ERA5 input at a time, 1–27 February 1973; (a)–(d) Arctic, (e)–(h) Antarctic. Grey dots are single uncorrected pixels (random subsample of 15 000 per panel). The lines are means over 30 bins of the input (bins with at least 200 pixels): black without and blue with the RTM correction, which is ideally flat at 0 %. The orange dashed line is the SIC change the RTM predicts when only this input varies and all others stay at the cluster mean, shifted to a mean of zero. A flat blue line means that the correction removes the influence of this input. Because V, L and W are correlated in the data, the black line mixes several inputs, while the orange line does not.

We now look at the real pixels directly. For the open-water and ice tie-point pixels we plot the SIC against one ERA5 input at a time. <span style="background-color: rgb(182, 242, 182)">We split the range of the input (1st to 99th percentile) into 30 equally wide intervals (bins) and take the mean SIC of all pixels in each bin, without and with correction; bins with fewer than 200 pixels are not shown.</span> We compare these bin means with the SIC change that the RTM predicts when only this input varies and all others stay at the cluster mean. <span style="background-color: rgb(182, 242, 182)">For Table 2 we fit a straight line to all pixels and multiply its slope by 1σ of the input (as in Tonboe et al., 2022), for the data and for the RTM.</span>

> [!CAUTION] 🛑
> DONE TODO: Change the opening word "Finally", because this method paragraph now opens the real pixels part of 5.2 and is no longer the last of three methods. 📍 Stelle: „We now look at the real“ 💡 Vorschlag: „We now look at the real pixels directly.“

> [!CAUTION] 🛑
> DONE TODO: Update the text to the report figure B1f shown above. 📍 Stelle: „all points are open water“ 📝 Notiz: done 2026-11-28: Figure 3 / Figure 4 replaced by Fig. B1f / B1g with panel letters (B1f: a V, b W, c L, d Ts Arctic, e–h Antarctic; B1g: a Ti, b V, c L Arctic, d–f Antarctic). The grey dots are mentioned as a subsample.

<span style="background-color: rgb(182, 242, 182)">In Fig. B1f</span> all points are open water, so their true SIC is 0 %. All deviation is error. <span style="background-color: rgb(182, 242, 182)">The x-axis</span> is the ERA5 input of the pixel and <span style="background-color: rgb(182, 242, 182)">the y-axis</span> is the computed SIC<span style="background-color: rgb(182, 242, 182)">; the grey dots are a random subsample of 15 000 uncorrected pixels per panel</span>.

The black line is the uncorrected error. It should be a flat line at 0 % if there was no error.

The orange dashed line is the RTM prediction for this input alone, so what the model predicts, and the blue line is the corrected version.

For V (Fig. B1f a, e) the data follow the RTM line, and the corrected line is nearly flat. For W (Fig. B1f b, f) this holds in the Antarctic, but in the Arctic the data rise faster than the RTM predicts (5.5 vs. 3.4 % per σ), so 2.0 % per σ remain after the correction.<br>For L <span style="background-color: rgb(182, 242, 182)">(Fig. B1f c, g)</span> the RTM predicts about 2.7 times the effect seen in the data (9.2 vs. 3.4 % per σ in the Arctic, 8.7 vs. 3.1 % in the Antarctic<span style="background-color: rgb(182, 242, 182)">, Table 2</span>). The model alone would therefore suggest that L has the largest effect.

> [!CAUTION] 🛑
> DONE TODO: Check "for V and W the data follow the RTM line" against Table 2. For V this is true (after correction −0.6 / −1.1 % per σ remain), and for W in the Antarctic as well (−0.6 %). In the Arctic, however, the data rise faster with W than the RTM predicts (5.5 vs. 3.4 % per σ), so +2.0 % per σ remain after correction. This fits the exclusion test, where W ranks first in the Arctic. 📍 Stelle: „the data follow the RTM line“ 💡 Vorschlag: „For V (Fig. B1f a, e) the data follow the RTM line, and the corrected line is nearly flat. For W (Fig. B1f b, f) this holds in the Antarctic, but in the Arctic the data rise faster than the RTM predicts (5.5 vs. 3.4 % per σ), so 2.0 % per σ remain after the correction.“ 📝 Notiz: tatsächlich sind die figures hier im dokument nicht die die in der latex sind, da haben wir andere- kannst du das anpassen? die von der latex liegen in PlotsReport/main Antwort (Claude, 2026-11-28): Text ist übernommen. Die Bilder hier sind dieselben wie in der LaTeX: alle 25 PNG in PlotsReport main/appendix sind Byte für Byte gleich mit Figures main/appendix im Overleaf-GitHub-Repo, und dieses Dokument verlinkt genau diese Dateien. Was falsch war: das Board zeigte auf manchen Karten das nächstgelegene Bild statt das Bild des betroffenen Absatzes (z. B. bei der B1e-Karte die Arktis-Figur aus dem Anhang). Ist behoben. Falls du trotzdem eine Abweichung siehst: welche Figur, dann setze die Karte wieder auf @claude.

**<span style="background-color: rgb(182, 242, 182)">Table 2:</span>**<span style="background-color: rgb(182, 242, 182)"> SIC change per 1σ of each input for the tie-point pixels, 1–27 February 1973: slope of a straight-line fit times 1σ of the input (B1h scatter-all CSV). RTM = model prediction for this input alone at the pixels' own incidence angles (so smaller than Table 1, which is at 50°); data = real pixels without (uncorr.) and with correction (corr.), ideally 0.</span>

| Surface | Input | Arctic RTM | Arctic uncorr. | Arctic corr. | Antarctic RTM | Antarctic uncorr. | Antarctic corr. |
| --- | --- | --- | --- | --- | --- | --- | --- |
| water | V | +4.8 | +3.8 | −0.6 | +5.2 | +4.6 | −1.1 |
| water | W | +3.4 | +5.5 | +2.0 | +3.2 | +3.6 | −0.6 |
| water | L (not corr.) | +9.2 | +3.4 | +0.8 | +8.7 | +3.1 | −0.6 |
| water | Ts | −0.6 | +1.8 | −0.2 | −0.6 | +2.2 | −0.4 |
| water | Ti | 0 | +2.4 | −0.9 | 0 | +3.1 | −0.8 |
| ice | V | +0.3 | +3.6 | +1.2 | +0.5 | +1.9 | +0.5 |
| ice | W | +0.1 | −0.0 | −1.0 | +0.3 | −1.7 | −2.3 |
| ice | L (not corr.) | +0.4 | +1.2 | +0.0 | +0.9 | +1.3 | +0.5 |
| ice | Ti | +2.6 | +5.1 | +2.2 | +1.5 | −1.6 | −3.0 |

> [!CAUTION] 🛑
> DONE TODO: The per-σ numbers are no longer shown in any report figure, because B1f has no number box. Add a small table. 📍 Stelle: „For L (Fig. B1f c, g) the RTM predicts“ 📝 Notiz: done 2026-11-28 as Table 2, all values from output B1h scatter-all CSV (recompute 2026-11-24), water and ice. It also holds the wind-over-ice numbers and Ti over water, so these sentences have a source again. Not yet in Overleaf: if you want it in the report, Claude can write the tex file for it.

<span style="background-color: rgb(182, 242, 182)">Over water the data rise with Ts (+1.8 / +2.2 % per σ), although the RTM predicts a small drop (−0.6 %). Warm water goes with moist air, so this effect comes from V, not from the water temperature itself.</span>

For the ice <span style="background-color: rgb(182, 242, 182)">(Fig. B1g)</span>:

![B1g_scatter_ice](../PlotsReport/main/B1g_scatter_ice.png)**Figure `fig:B1g_scatter_ice`:** As Fig. `fig:B1f_scatter_ow`, but for the ice tie-point pixels (ERA5 SIC > 80 %); (a)–(c) Arctic, (d)–(f) Antarctic. Here the ideal line is flat at 100 %. Ti is not measured but derived as 0.4 T2m + 0.6 × 272 K (Kolbe et al., 2024, Eq. 15).

<span style="background-color: rgb(182, 242, 182)">Fig. B1g</span> is the same plot as <span style="background-color: rgb(182, 242, 182)">Fig. B1f</span>, but for ice.

In the Arctic the model corrects the ice <span style="background-color: rgb(182, 242, 182)">(Fig. B1g a)</span>, but in the Antarctic summer, melt and wet snow change the emissivity. The model does not handle this well; this is a limitation.

<span style="background-color: rgb(182, 242, 182)">V and L have a rather small influence on SIC over sea ice, at least in comparison to the SIC over open water.</span> In the RTM, V and L hardly change the ice SIC. In the Arctic data, however, the ice SIC still rises with V after the correction (about 97 to 105 %<span style="background-color: rgb(182, 242, 182)">, Fig. B1g b</span>), probably because V is correlated with the air and ice temperature.

<span style="background-color: rgb(182, 242, 182)">Wind over ice has almost no effect in the RTM, but in the Antarctic data the SIC drops by 1.7 % per σ of W (2.3 % after correction, Table 2).</span>

> [!CAUTION] 🛑
> DONE TODO: The wind-over-ice paragraph has no panel in the report figure; keep it short with the numbers and move the cause to Discussion 6.2. 📍 Stelle: „Wind over ice has almost no effect in the RTM“ 📝 Notiz: done 2026-11-28: the numbers are in Table 2, the cause (openings in the ice by strong winds) is now in 6.2.

Ts over ice has no information (ERA5 SST under ice is fixed at the freezing point) and is therefore left out.

#### L study

![B1i_L_study](../PlotsReport/main/B1i_L_study.png)**Figure `fig:B1i_L_study`:** Effect of correcting the cloud liquid water L for the open-water tie-point pixels, 1–27 February 1973. The second iteration uses either the cluster-mean L (blue) or each pixel's own ERA5 L (orange). (a, c) Daily standard deviation of the SIC, with the monthly mean in the legend; (b, d) mean SIC per L bin, ideally 0. (a, b) Arctic, (c, d) Antarctic.

To test how much the result depends on which L value we use, we do a small study. <span style="background-color: rgb(182, 242, 182)">We run the second iteration of the correction twice from the same first-iteration SIC: once with the cluster-mean L and once with the pixel's own ERA5 L. We then compare the daily std of the open-water SIC. This way we test the choice of Kolbe et al. (2024) not to use L per pixel.</span>

The results of the correction with L per pixel show a large effect, but this effect goes in the wrong direction: it makes the correction worse, not better. <span style="background-color: rgb(182, 242, 182)">The daily std (Fig. B1i a, c) is higher with the per-pixel L than with the mean L on every day, and on most days it is even higher than without correction (monthly mean 10.4 vs. 6.8 % in the Arctic, 12.2 vs. 8.0 % in the Antarctic).</span>

> [!CAUTION] 🛑
> DONE TODO: Say in the text that the ice rows of Table 3 are not in the figure. 📍 Stelle: „The daily std (Fig. B1i a, c)“ 📝 Notiz: Antworten: (1) Ja, B1i zeigt nur open water. (2) Eis würde ich NICHT in den Plot nehmen: der Effekt ist dort fast 0 (10.74 vs. 10.70 %, 22.54 vs. 22.52 %), zwei flache Linien sagen nichts. Ein Satz mit Table 3 reicht, so steht es jetzt im Text. (3) Rechter Graph: Absatz unten neu geschrieben mit (b, d). Kernaussage: alle drei Linien kreuzen sich bei L ≈ 0.15–0.2 kg/m², also beim Cluster-Mittel von L, wo beide Varianten gleich sind. Links davon korrigiert die per-pixel-Variante zu viel nach oben, rechts zu viel nach unten, sie kippt die schwarze Linie also über die Null hinaus in die Gegenrichtung.

**Table 3:** Mean of the daily std of the SIC \[%\] over the month, second iteration.

|  | uncorrected | mean L | per-pixel L |
| --- | --- | --- | --- |
| Arctic water | 9.40 | **6.76** | 10.44 |
| Antarctic water | 9.76 | **8.04** | 12.22 |
| Arctic ice | 12.37 | 10.74 | 10.70 |
| Antarctic ice | 22.85 | 22.54 | 22.52 |

<span style="background-color: rgb(182, 242, 182)">Fig. B1i b and d show the mean open-water SIC per L bin. Without correction (grey) it rises with L from about −3 % to +8…9 %, so clouds raise the SIC. With the mean L (blue) it stays within ±2 % over the whole range. With the per-pixel L (orange) the line tilts the other way: cloud-free pixels get about +4…5 %, and at L ≈ 0.8 kg/m² the SIC drops to −15 % (Arctic) and −22 % (Antarctic). All three lines cross near L ≈ 0.15–0.2 kg/m², the cluster mean, where both variants use the same L. The per-pixel correction therefore removes much more L effect than the data contain, which fits the factor of about 2.7 between RTM and data in Table 2. So the ERA5 cloud liquid does not match the clouds that were seen by ESMR.</span>

Over ice the effect is close to 0 <span style="background-color: rgb(182, 242, 182)">(Table 3; the ice pixels are not shown in Fig. B1i)</span>. L hardly changes the ice T_B. This is also seen in the sweep test.

The mean L is therefore the better choice.

#### Correction map

![B7_correction_map](../PlotsReport/main/B7_correction_map.png)**Figure `fig:B7_correction_map`:** Where the RTM correction changes the SIC, 1–27 February 1973, for all ocean pixels poleward of 50°; Arctic top, Antarctic bottom. The columns show the mean ΔSIC (corrected minus uncorrected), its standard deviation over the month, and the ERA5 input with the largest mean share of the correction; the 2nd and 3rd largest inputs are shown in Fig. `fig:B7b_rank_inputs`. The colour scale of the mean ΔSIC saturates at ±8 %. 50 km polar grid; cells with fewer than 20 pixels are blank, land (ERA5) is grey, and circles mark every 10° of latitude.

<span style="background-color: rgb(182, 242, 182)">Fig. B7 shows where the correction acts on all ocean pixels. Over open water it changes the SIC by a few percent with both signs: it raises the SIC over cold, dry water near the ice (+3.6 % in the Arctic and +5.2 % in the Antarctic poleward of 70°) and lowers it over warmer, moister water further out (−1.0 % and −4.8 % at 50–60°). Water vapour V has the largest share in 86 % of the Antarctic cells, wind W leads in narrow bands along the storm tracks and the ice edge, and in the Arctic the ice temperature Ti leads in 56 % of the cells, mostly over the pack ice. Over consolidated pack ice the correction is below 1 %.</span>

> [!CAUTION] 🛑
> DONE TODO: Write 3–4 sentences for the correction map here in 5.2 (your decision from iteration 1: map and text in Results, Discussion 6.2 stays open). Draft below from B7 correction map notes and the B7b rank table, numbers state 2026-11-24. 📍 Stelle: „Fig. B7 shows where the correction acts“ 💡 Vorschlag: „Fig. B7 shows where the correction acts on all ocean pixels. Over open water it changes the SIC by a few percent with both signs: it raises the SIC over cold, dry water near the ice (+3.6 % in the Arctic and +5.2 % in the Antarctic poleward of 70°) and lowers it over warmer, moister water further out (−1.0 % and −4.8 % at 50–60°). Water vapour V has the largest share in 86 % of the Antarctic cells, wind W leads in narrow bands along the storm tracks and the ice edge, and in the Arctic the ice temperature Ti leads in 56 % of the cells, mostly over the pack ice. Over consolidated pack ice the correction is below 1 %.“ 📝 Notiz: problem, ich kannn hier nix bearbeiten, weil ich irgenwie figure text nicht anpassen kann, aber vielleicht brauchen wir funktion, dass ich plus drücken aknn und neuer section oder so kommt Antwort (Claude, 2026-11-28): Entwurf als eigener Absatz unter der Abbildung eingefügt (grün), du kannst ihn jetzt direkt bearbeiten. Neu im Board: Knopf „+ Absatz danach“ unter dem betroffenen Absatz, damit kannst du selbst neue Absätze anlegen; die Bildunterschrift ist jetzt auch editierbar.

#### Summary of Task 2

In conclusion, the model and the data agree on the ranking of the corrected inputs. Over water V and W matter most, over ice Ti, and Ts hardly matters. They disagree on L, where the RTM predicts about 2.7 times the effect seen in the data.

### 5.3 Incidence angle

*main.tex:* Task 3, including the outer scan positions. Only the bridge sentence from the sweep belongs to this study.

![B2_std_vs_angle](../PlotsReport/main/B2_std_vs_angle.png)**Figure `fig:B2_std_vs_angle`:** Standard deviation of the open-water SIC against incidence angle over the full swath (all 78 scan positions), 1–27 February 1973, (a) Arctic and (b) Antarctic, shown in % SIC as in Kolbe et al. (2024, Fig. 5). The blue area is the noise removed by the RTM correction. Negative angles are on the left side of the swath.

<span style="background-color: rgb(182, 242, 182)">The sweep (Section 2.4) already shows that W, V and L act more strongly at large incidence angles (from 0° to 50° by a factor of about 2.3 for W and 1.7 for V and L). Fig. B2 shows the total effect in the data and how much of it is corrected. Near nadir the std of the open-water SIC is 8.7 % in the Arctic and 8.1 % in the Antarctic without correction, and 6.7 % in both with correction. It stays roughly flat up to about ±40° and then rises towards the swath edge at ±64°, up to 14.5 % (Arctic) and 13.9 % (Antarctic) without and 9.6 % and 10.1 % with correction. The correction thus removes about 5 % (Arctic) and 4 % (Antarctic) at the edge, but only 2.0 and 1.4 % near nadir.</span>

> [!CAUTION] 🛑
> DONE TODO: Turn this into the bridge from the sweep to Task 3 and fill in the numbers. 📍 Stelle: „The sweep (Section 2.4) already shows“ 📝 Notiz: done 2026-11-28 from output B2 angle CSV (water, recompute 2026-11-24): nadir = scan position 40 (0.8°), edge = positions 1 and 78 (±63.9°); Arctic edge right side 14.5 to 9.6 %, left side 13.2 to 7.8 %; Antarctic left 13.9 to 10.1 %, right 13.8 to 10.2 %. Within ±40° uncorrected 8.2–9.4 % (Arctic) and 7.3–9.4 % (Antarctic), so roughly flat holds. The last sentence (Section 5.3 tests this) was removed, because this text already is 5.3.

## 6 Discussion

### 6.2 Geographical difference for the task 2 parameters

*main.tex:* discuss what parameters are important for the specific region/hemispheres and due to what reasons; interannual and seasonal changes related to Feb 1973.

The ice temperature Ti gives some improvement on the ice side in the Arctic: leaving it out increases the std by 1.44 %.

The Antarctic summer with melting ice, wet snow and water vapour over the ice edge is a complex problem in this data. Therefore the ice data in Antarctica should not be overinterpreted, since the std of the SIC over Antarctic ice is about 22.5 % even after the correction <span style="background-color: rgb(182, 242, 182)">(Fig. B1c)</span>.

<span style="background-color: rgb(182, 242, 182)">Over Antarctic ice the SIC drops with wind speed (−1.7 % per σ, Section 5.2), although the RTM has almost no wind effect over ice. This could be caused by openings in the ice, which strong winds can open in the loose summer pack ice.</span>

> [!CAUTION] 🛑
> DONE TODO: Decide on the correction map B7, because your note conflicts with main.tex. 📍 Stelle: „The Antarctic summer with melting ice“ 📝 Notiz: decided by Jo (iteration 1): map and its text stay in Results 5.2, Discussion stays open for now. Draft text for 5.2 is in the new card at the correction map.

> [!CAUTION] 🛑
> DONE TODO: Check the "ice noise is around 24 %". Table 3 and the exclusion figure give 22.5 % (corrected) and 22.9 % (uncorrected) for Antarctic ice, so "around 23 %" or "about 22.5 %" fits the numbers better. 📍 Stelle: „about 22.5 % even after the correction“ 💡 Vorschlag: „since the std of the SIC over Antarctic ice is about 22.5 % even after the correction.“ 📝 Notiz: hier hat sich nach meinem wieder öffnen die stelle verschoben die markiert war, also die refernezstelle. die sollte sich aber nicht verschieben lassen Antwort (Claude, 2026-11-28): Klammer als Verweis „(Fig. B1c)“ geschrieben. Dass die Stelle gesprungen ist, war ein Board-Fehler: die Karte suchte noch den alten Text („around 24 %“), den es nach deiner Änderung nicht mehr gab, und nahm dann den nächsten Absatz. Jetzt setzt das Board die Stelle beim Bearbeiten automatisch auf den neuen Text, findet umgeschriebene Absätze über Wortähnlichkeit wieder und hat einen Knopf „Als Stelle setzen“.

#### Appendix figures for the correction map (main.tex: appendix A)

![B7b_rank_inputs](../PlotsReport/appendix/B7b_rank_inputs.png)**Figure `fig:B7b_rank_inputs`:** Ranking of the ERA5 inputs by their mean share of the RTM correction in each grid cell, 1–27 February 1973, all ocean pixels poleward of 50° (second iteration): input with the 2nd (a, c) and 3rd (b, d) largest absolute mean share; Arctic top, Antarctic bottom. The largest is shown in Fig. `fig:B7_correction_map`, and Table `tab:B7b_rank_counts` gives the share of cells per rank. 50 km polar grid; cells with fewer than 20 pixels are blank, land (ERA5) is grey, and circles mark every 10° of latitude. *(appendix A)*

**Table `tab:B7b_rank_counts`:** Share of grid cells (%) in which each ERA5 input has the largest, 2nd and 3rd largest mean share of the RTM correction, 1–27 February 1973. All ocean cells poleward of 50° including ice are counted (50 km grid, at least 20 pixels per cell: 12 967 Arctic and 19 696 Antarctic cells). Bold marks the most frequent input in each row. Maps: Figs. `fig:B7_correction_map` and `fig:B7b_rank_inputs`.

| Hemisphere | Rank | V | W | Ts | Ti |
| --- | --- | --- | --- | --- | --- |
| Arctic | largest | 31.4 | 11.1 | 1.0 | **56.4** |
|  | 2nd | **58.2** | 23.5 | 15.1 | 3.2 |
|  | 3rd | 8.4 | **54.3** | 33.6 | 3.7 |
| Antarctic | largest | **86.4** | 7.8 | 2.2 | 3.6 |
|  | 2nd | 9.7 | **65.1** | 22.3 | 2.9 |
|  | 3rd | 3.6 | 23.1 | **69.5** | 3.8 |

### 6.4 Limitations

*main.tex:* ERA5 in 1973, cloud liquid L not corrected, one month only.

The remaining noise source in the correction is caused by L. In the RTM, L has the largest effect of all inputs (9.2 / 8.7 % per σ, about twice V), but in the data its effect is only about a third of that (3.4 / 3.1 %) and similar to V (Table 2). It is not corrected because the ERA5 clouds do not match the 1973 scenes per pixel; the per-pixel L makes the correction worse.

> [!CAUTION] 🛑
> DONE TODO: Make the L comparison precise, because "less than half as large" is unclear (half of what?). In Table 2 the RTM gives L about twice V (9.2 vs. 4.8 % per σ in the Arctic), while in the data L is about one third of the RTM value (3.4 %) and about as large as V (3.8 %). 📍 Stelle: „In the model, L is larger than V“ 💡 Vorschlag: „In the RTM, L has the largest effect of all inputs (9.2 / 8.7 % per σ, about twice V), but in the data its effect is only about a third of that (3.4 / 3.1 %) and similar to V (Table 2).“

The SST Ts is unusable with only one 19 GHz channel. For a good SST correction we would need another, lower frequency.
