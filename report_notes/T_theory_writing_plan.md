# Writing plan – Chapter 2 Theory

**Owner:** Jo. **State:** 2026-11-28 (structure v2: physics first, RTM without the correction steps). **Report due:** 6 Dec (seminar 4 Dec).
**Sources:** literature extracts `T_lit_core.md` (Kolbe, Tellefsen, N5 User's Guide, CCI PUG, RTM code) and `T_lit_background.md` (Carsey 1992, SP-459/489, Tonboe papers), with page numbers; the step notes `A2_inputs.md`, `A6b_iterative.md`, `B1_sensitivity_report.md`, `C3_low_pressure.md`, and the meetings of 24 and 27 Nov.
**Length target:** about 4–5 pages including 2 figures and 3 tables. Theory explains *why* the method works (established physics, not our choices). Our own choices (thresholds, masks, clipping, iteration) go to Data and Methodology.

---

## 0. Structure

**Rule:** general → specific. Physics → instrument → what you can retrieve with it (and why it is noisy) → how the noise can be modelled → how strongly each input acts. Each section uses only what the sections before it have set up.

Status: ✅ written by Jo · ✏️ written, small changes · 🆕 to write

```
2 Theory                                                           🆕 intro paragraph (optional)
2.1 Microwave emission of ocean, sea ice and atmosphere            🆕
2.2 Nimbus 5 ESMR                                                  🆕
2.3 Sea ice concentration from one channel                         🆕
2.4 Radiative transfer model                                       🆕
2.5 Sensitivity of the brightness temperature to the ERA5 inputs   ✅ mostly written (B1_sensitivity_report.md), 🆕 2 short additions
```

**Changes from the main.tex outline (2026-11-24)** – agree with Mingming/Axel (and Tonboe) before main.tex is changed:

| # | Change | Why |
|---|---|---|
| 1 | **New 2.1 "Microwave emission …" first** | Emission is the basis of everything: water has an emissivity of ≈ 0.44 and ice ≈ 0.9 at 19 GHz. In the old outline this physics had no section and would have drifted into Intro 1.1. **Intro 1.1 then stays motivation only** (all-weather, day and night, record since 1972, why SIC matters for climate). |
| 2 | **ESMR moves to 2.2, before the SIC section** | "Only one channel" is an instrument fact. 2.3 builds directly on it (why one channel cannot separate ice from weather). |
| 3 | **"Radiative transfer model and noise correction" → "Radiative transfer model" (2.4)** | Same split as Kolbe et al. (2024): Sect. 3 RTM, Sect. 4.1 correction. Theory = the forward model as physics (Wentz 1997, Kolbe), not our choice. **The correction as we apply it goes to Methodology 4.2** (see the box below). The overlap between Theory and 4.2 is gone. |
| 4 | **Sensitivity becomes 2.5** | Unchanged in content. It stays in Theory, because Tonboe asked for it on 24 Nov. Frame it as a model experiment ("what the RTM predicts"), not as a result. The comparison with the data stays in 5.2. |

> [!IMPORTANT] **Moves to Methodology 4.2 "Uncorrected and corrected SIC" (pass to Mingming):**
> - the correction equation T_B,corr = T_B,meas + RTM(ref) − RTM(actual) (Kolbe Eq. 13–14)
> - the reference = the daily mean state of the tie-point clusters, mixed by c
> - why a difference of two runs: the absolute bias of the RTM and part of the ERA5 bias cancel (Kolbe p. 1251); ERA5 bias, meeting 27 Nov, point 13 (→ also Intro and Discussion)
> - L is not corrected (mean L in both runs), because ERA5 cloud liquid is unreliable and correlated with V (meeting 27 Nov, point 7); the test is in 5.2
> - iteration over c, clipping, no 15 % limit, two iterations (`A6b_iterative.md`)
>
> Theory 2.4 keeps only **one closing sentence** that names the idea of regional noise reduction with NWP/reanalysis (Andersen et al. 2006; Tonboe et al. 2016) and points to 4.2.

**A key instrument fact for Task 3:** NASA's L1 T_B already contain an empirical antenna and incidence-angle correction (Kolbe p. 1249), so measured T_B do *not* fall with θ, while the RTM assumes they do. Put it in 2.2. Refer back to it in 2.5, Results 5.3 and Discussion. Kolbe (p. 1258) says the angle-dependent RTM emissivity may add noise to the angle dependence.

**Optional chapter intro** under "2 Theory" (2–3 sentences): *emission → measured T_B → SIC via tie points → noise from the atmosphere and the surface → RTM → how strongly each input acts.* The chapter then reads as one argument.

---

## 2.1 Microwave emission of ocean, sea ice and atmosphere (≈ 0.75–1 page, 1 equation, 1 table) 🆕

**Key message:** at 19 GHz H-pol, open water is radiometrically cold and ice is warm. The warm atmosphere emits on its own and is reflected by the water, so the T_B of open water depends strongly on the weather.

1. **Rayleigh–Jeans:** T_B = ε·T_phys at microwave frequencies.
2. **Radiative transfer through a non-scattering atmosphere** (UG Eq. 1–2, p. 62), written in words or as one equation: atmospheric upwelling + τ·[surface emission ε T_0 + reflected sky (1 − ε) T_sky]. This is the general form; 2.4 gives the full model version (Kolbe Eq. 12).
3. **Open water:** high permittivity, so the Fresnel emissivity is low, especially in H-pol, and it falls with θ (no Brewster angle in H-pol; Ulaby et al. 1986). T_B ≈ 135 K (Antarctic), 138 K (Arctic).
   - At 19 GHz almost insensitive to salinity and water temperature, because ε ∝ 1/T, so ε·T is nearly constant (UG p. 65–66). This is the basis for Ts being weak in 2.5 and for "Ts needs a lower frequency" (6.4).
   - Very sensitive to wind (roughness, foam; UG p. 66) and to the atmosphere, because a lot of sky radiation is reflected.
4. **Sea ice:** ε ≈ 0.9 → T_B ≈ 200–240 K.
   - **FYI emits more than MYI**, because of volume scattering in the snow and the MYI microstructure (UG p. 69–70, ≈ 12 % emissivity contrast; Tellefsen p. 2894: T_FYI 235–240 K, T_MYI 215–220 K; Tonboe 2010).
   - The emitting-layer temperature, not the surface temperature, controls T_B (→ Ti in 2.4).
   - Wet snow raises ε, very dry snow can lower it (UG p. 67). This sets up the Antarctic-summer sentence in your 5.2.
5. **Atmosphere at 19 GHz:** oxygen, water vapour (near the 22 GHz line) and cloud liquid absorb and emit; rain is opaque (T_B > 250 K, UG p. 73). The higher the T_B contrast between the surface and the atmosphere, the larger the effect, so it is largest over cold open water.
6. **Emissivity table (Tab. 2.1):**

   | Surface | ε at nadir, 1.55 cm (SP-459 p. 23, SP-489 p. 43) | ε at 50°, 18.7 GHz H (Carsey Table 4-1, p. 50) |
   |---|---|---|
   | Open water | 0.44 | 0.332 |
   | First-year ice | 0.92 | 0.888 |
   | Multiyear ice | 0.84 | 0.780 (dry) |

**Cite:** N5 UG Sect. 4.2 (Wilheit); Ulaby, Moore & Fung (1986); Eppler et al. (1992, Carsey Ch. 4); Zwally et al. (1983, SP-459); Parkinson et al. (1987, SP-489); Tonboe (2010); Tellefsen et al. (2026).

---

## 2.2 Nimbus 5 ESMR (≈ 0.75 page, 1 table, optionally 1 sketch) 🆕

**Key message:** ESMR is a single-channel 19.35 GHz H-pol scanner with a 3100 km swath that covers both poles from Dec 1972. Its resolution gets much coarser towards the swath edge, and its T_B are already angle-corrected by NASA.

1. **Mission:** Nimbus 5, launched Dec 1972. Data 11 Dec 1972 – 16 May 1977 with gaps. It is the earliest satellite passive-microwave SIC record and comes before SMMR (1978) (Kolbe p. 1248).
2. **Instrument table (Tab. 2.2):**

   | Item | Value | Source |
   |---|---|---|
   | Frequency, polarisation | 19.35 GHz, horizontal (linear, E vector parallel to the flight direction) | N5 UG p. 59, Table 4-5 |
   | Antenna | phased array, 83.3 × 85.5 cm, electrically scanned | UG p. 59; Kolbe p. 1248 |
   | Scan | cross-track, 78 positions, ±50° scan angle, one scan every 4 s, no beam exactly at nadir (closest ±0.76°) | UG p. 59, 77; `spos2ia.txt` |
   | Incidence angle | 0.76–63.9° (Earth curvature) | Kolbe p. 1248; `spos2ia.txt` |
   | Footprint | ≈ 25 × 25 km at nadir → ≈ 160 × 45 km at the edge | UG p. 59; Kolbe p. 1248 |
   | Orbit, swath | 1112 km, 81° inclination, swath ≈ 3100 km, no pole hole | Kolbe p. 1248 |
   | Noise | ΔT rms 1.5 K (design); 3 K used in the uncertainty model | UG Table 4-5; Kolbe p. 1254 (Parkinson et al. 1987) |
3. **Calibration** – explained step by step below (box 2.2a). In the report this is one paragraph of 4–6 sentences. Key sentence: *"Because NASA's empirical calibration per beam position also removes most of the physical angle dependence, the L1 T_B are almost flat in θ."*

   > **Box 2.2a – How the ESMR calibration fits together (for understanding, not for copying)**
   >
   > **The idea in one line:** the instrument is calibrated in three steps. Steps A and B are normal radiometer practice. Step C was needed because the antenna behaved differently in orbit, and Step C is why our L1 T_B look "too flat" in incidence angle.
   >
   > | Step | Problem it solves | What is done | Result | Source |
   > |---|---|---|---|---|
   > | **A. Two-point calibration** (on board, every scan) | The receiver only outputs a voltage V, and its gain drifts with temperature. | It looks at two known references: a sky horn (cold space, < 3 K) and a warm load at instrument temperature. V is mapped linearly to temperature: T_in = T₁ + (T₂ − T₁)(V − V₁)/(V₂ − V₁). | **Antenna temperature T_in** (what arrives at the receiver). Accuracy ≈ 0.5–1 K. | UG Eq. 6, p. 80–81 |
   > | **B. Antenna corrections** (pre-launch, from lab measurements) | T_in ≠ scene T_B: the antenna has ohmic losses (it emits itself) and side lobes (it sees neighbouring areas too). | Loss correction per beam position and phase-shifter temperature, and a side-lobe correction matrix (modified to keep noise at 1.1–1.2 K). | In theory **scene T_B**. | UG p. 86–87, 93 |
   > | **— Problem after launch** | The antenna properties changed strongly at oblique beam positions. Cause: a **cross-polarised grating lobe**. Near-nadir positions were not affected. | (see the explanation below the table) | Step B no longer works for oblique positions. | NASA CR 1974 p. 400, quoted in Kolbe p. 1249 |
   > | **C. Empirical calibration per beam position** (NASA, after launch) | Step B is wrong for the oblique positions, and the lobe cannot be modelled. | For each of the 78 positions I, a line is fitted to **ocean data**: T_B(I) = A₀(I) + A₁(I)·T_in(I). | Lobe effect, antenna loss **and roughly the physical angle dependence** are all removed in one step. They cannot be separated again. | SP-459 App. A.2.2 p. 163; Kolbe p. 1249 |
   > | **D. Drift normalisation** (NASA, monthly maps) | Jumps over time (hot-load anomaly 1973, May–July 1976), too large to be physical. | Monthly maps rescaled so that open ocean is fixed at 135 K: T_B = a + b·T_B′. | Long-term drift is reduced. In our method, the dynamical tie points (2.3) handle the rest. | SP-459 p. 164–165; Kolbe p. 1251, 1258 |
   >
   > **What a cross-polarised grating lobe is (the physics behind the problem row):**
   >
   > | Term | Meaning | Why it matters for ESMR |
   > |---|---|---|
   > | Phased array | Many small antenna elements. The beam is steered electronically by shifting the phase of each element, with no moving parts. | ESMR scans its 78 positions this way (UG p. 59). |
   > | Grating lobe | If the elements are too far apart compared with λ, the array also forms extra main-size beams at sin θ_g = sin θ₀ ± nλ/d. | At nadir (θ₀ ≈ 0) they point outside the visible range and are harmless. The further the beam is steered, the more a grating lobe moves into view, so the antenna also receives radiation from **a second, wrong direction**. |
   > | Cross-polarised | This extra lobe receives the **other** polarisation (V instead of H). | Over ocean at oblique angles, V-pol T_B is much warmer than H-pol, so the measured "H" T_B is biased, and the bias differs for every scan position. |
   >
   > ⚠️ The table above is our own physical explanation. The literature names the effect but does not explain it. In the report, write it as an explanation ("a grating lobe arises when …") with a general antenna textbook as the source, and cite Kolbe/NASA only for the fact that the lobe existed and affected the non-nadir beams.
   >
   > **The chain of consequences (this is the part to understand):**
   >
   > 1. Physically, H-pol T_B of water **falls** with θ (2.1: emissivity 0.44 at nadir → 0.33 at 50°).
   > 2. NASA tuned every beam position on ocean data in Step C, so this decrease is mostly calibrated away. **L1 T_B are almost flat in θ** (Kolbe p. 1249; Tellefsen p. 2892).
   > 3. Our RTM (2.4) still uses an emissivity that **depends on θ**, as in real physics.
   > 4. So the data and the model treat the angle differently. This can put noise into the angle dependence of SIC (Kolbe p. 1257–1258).
   > 5. → Link to 2.5: the RTM sensitivity grows with θ (factor 1.7–2.3), mainly through the longer atmospheric path (1/cos θ) and the θ-dependent emissivity. The L1 data do not have this angle dependence, so at oblique positions the correction is largest exactly where model and data agree least. This is a point for the Discussion and Task 3 (scan-position effects).

4. **Known problems** (meeting 27 Nov, point 12: "old sensor has problems"), in 2–3 sentences: the hot-load anomaly with gaps in Mar–May and Aug 1973 and a calibration jump afterwards (Comiso & Zwally 1980); saturation after orbit 1062 (28 Feb 1973, Tellefsen Sect. 3.1.4), which is the reason our month ends there; noisy edge positions (Kolbe removes 4 at each edge; we keep them → Data 3.3).
5. **Single channel:** only one T_B per footprint, with no second frequency or polarisation to separate ice from weather. Lead over to 2.3.

**Fig. 2.1 (done, 2026-11-28):** `PlotsReport/main/T1_scan_geometry.png`, script `src/matlab/t1_scan_geometry.m`, caption in `PlotsReport/captions.md`. (a) θ and scan angle α vs. scan position, (b) footprint cross-/along-track vs. position, (c) footprints to scale across half the swath. Footprints come from simple geometry (h = 1112 km, beam set to 25 km at nadir, cross-track ×1/cos α (UG p. 74) ×1/cos θ). It reproduces the published 160 × 45 km at the edge and the 3100 km swath, which is the check. Numbers for the text: footprint area grows ≈ 12× from nadir to the edge; θ (64°) is larger than α (50°) because of Earth curvature. Why it belongs in Theory: it shows why the edge positions average over much larger, more mixed areas, which matters for Task 3 and the θ dependence in 2.5.

**Cite:** Sabatini (1972) N5 User's Guide Sect. 4; Kolbe et al. (2024) Sect. 2; Tellefsen et al. (2026) Sect. 2–3; ESA CCI PUG-ESMR (2022); Comiso & Zwally (1980).

---

## 2.3 Sea ice concentration from one channel (≈ 0.75–1 page, 2 equations) 🆕

**Key message:** With one channel, SIC is read off a straight line between "all water" and "all ice". The line is simple, but anything else that changes T_B shifts the reading, and one channel cannot tell these changes apart from a change in SIC.

**The thread of the section in one line** (each arrow = one paragraph):

> T_B of a footprint is a mix of water and ice → so SIC = position of T_B between two tie points → 1 K of T_B ≈ 1.2–1.3 % SIC → but T_B also changes with weather and ice properties (geophysical noise) → one channel cannot separate them → so we model the weather with an RTM (2.4).

| ¶ | Question the paragraph answers | What to write (core content) | Numbers / equation | Source |
|---|---|---|---|---|
| 1 | What does the satellite see in a mixed footprint? | A footprint (25–160 km, Fig. 2.1) usually contains water **and** ice. T_B is the area-weighted mix of both signatures. This works because water and ice differ strongly at 19 GHz (2.1). | **Eq. 2.x (mixing):** T_B = c · T_ice + (1 − c) · T_water | Kolbe Sect. 4.1 p. 1251 |
| 2 | How do we get SIC from that? | Solve the mixing equation for c. T_water and T_ice are the **tie points**: typical T_B of 0 % and 100 % ice. | **Eq. 2.y (Kolbe Eq. 16):** c = (T_B − T_p,water) / (T_p,ice − T_p,water). Typical values: water ≈ 130–150 K, FYI 235–240 K, MYI 215–220 K | Kolbe Eq. 16 p. 1251, Fig. 2 p. 1252; Tellefsen p. 2894 |
| 3 | Why are the tie points not fixed constants? | Instrument drift, season and model bias change T_B over time. So tie points are taken **dynamically**: from the data themselves, per day and hemisphere. One sentence only, details in Methodology 4.1. | daily, 15-day running mean | Kolbe p. 1251; Tonboe et al. 2016; Kongoli et al. 2011 |
| 4 | How sensitive is SIC to an error in T_B? | Differentiate Eq. 2.y: an error in T_B is divided by the contrast. The contrast is only ≈ 80 K, so every Kelvin counts. | dc/dT_B = 1/(T_p,ice − T_p,water). Our contrast: Arctic 83 K, Antarctic 76 K → **1 K ≈ 1.2–1.3 % SIC** (own number). Agrees with ≈ 1 % SIC per K in the classic ESMR error analysis. | Steffen et al. 1992 (Carsey Ch. 10, pp. 201–205) |
| 5 | What else changes T_B? (definition) | **Geophysical noise** = all T_B variability that is *not* caused by SIC. Over water: water vapour V, cloud liquid water L, wind roughness W (Ts weak). Over ice: ice temperature Ti, snow and ice microstructure, FYI vs. MYI. Biggest over water, because water is cold and reflective, so the warm atmosphere adds a lot (2.1). | Over ice the atmosphere is only ≈ 1/3 of the noise | Tellefsen p. 2892; Tonboe et al. 2021 |
| 6 | Why is that a problem for ESMR in particular? | One measurement, but several unknowns (c, ice type, Ti, V, L, W). Multichannel sensors (SMMR, SSM/I) use extra frequencies or polarisations to separate them. ESMR has only one, so e.g. a cloud over water looks exactly like a bit of ice. | Example: MYI (≈ 20 K colder than FYI) is read as ≈ 25 % lower SIC (own estimate, see below) | Comiso et al. 1997; Tellefsen p. 2894 |
| 7 | What does this mean in practice, and what do we do about it? | Visible effects: false ice over open water in storms (→ case study 5.5.1), MYI underestimated, and Kolbe needs a 30 % threshold for the ice extent. **Lead over:** the weather part of the noise is known from ERA5. If its effect on T_B can be modelled (2.4), it can be removed. | 30 % extent threshold | Kolbe p. 1256 |

**How the paragraphs hang together:** ¶1–2 = the method, ¶3 = one practical detail of the method, ¶4 = why the method is fragile (the 1 K ≈ 1 % SIC number is the bridge), ¶5–6 = where the errors come from, ¶7 = the motivation for the RTM. If you need to shorten, merge ¶3 into ¶2 and ¶6 into ¶5.

**Not in 2.3 (so it does not overlap):**
- emission physics, emissivity values → 2.1
- tie-point selection criteria, iteration, open-water filter → Methodology 4.1 / 4.2
- how the RTM computes the weather effect → 2.4

**Optional extra (only if there is room, otherwise leave out):** Steffen et al. (1992) also estimate ≈ 18 % SIC error from assuming FYI in a MYI region, and ≈ 18 % from a 20 K error in the ice temperature. ⚠️ Steffen p. 203 prints T_I = T_A + 0.75(T_W − T_A), while SP-459/489 use 0.25. These are different parameterisations, so do not present them as the same as Kolbe Eq. 15.

**Own derivation, check before use:** the MYI example in ¶6: FYI − MYI ≈ (237.5 − 217.5) K = 20 K; divided by our contrast of 76–83 K ≈ 24–26 % SIC. Write it as our own estimate, not as a cited number.

**Cite:** Kolbe et al. (2024) Sect. 4.1–4.2; Tellefsen et al. (2026); Steffen et al. (1992, Carsey Ch. 10); Tonboe et al. (2016, 2021); Kongoli et al. (2011); Comiso et al. (1997).

---

## 2.4 Radiative transfer model (≈ 1 page, 1–2 equation blocks, 1 input table) 🆕

**Key message:** a forward model computes the T_B at the top of the atmosphere from the ERA5 state, the ice concentration and the incidence angle. It is the physics behind the correction (4.2) and the sensitivity study (2.5).

1. **Model:** `T_B = RTM(V, W, L, Ts, Ti, c, θ)` (Kolbe Eq. 5). Wentz (1997) SSM/I ocean model, adapted to 0–60° and sea ice (provided code). It agrees within ≈ 2 K with the AMSR/SMMR/SSM/I models at 55° (Kolbe p. 1251).
2. **TOA equation** (Kolbe Eq. 12, write it out): upwelling + τ·[water emission + reflected downwelling (with Ω) + ice emission + reflected downwelling], with linear mixing by c (Andersen et al. 2006). This is the model version of the general equation in 2.1. Explain each term in one line.
3. **The ingredients, one sentence each:**
   - **Atmosphere:** τ = exp[−(A_O + A_V + A_L)/cos θ]; T_BU, T_BD from the effective temperatures (Wentz Eq. 16–21). The **1/cos θ path** is the reason all water effects grow with θ (→ 2.5).
   - **Water emissivity:** E = E_0 (Fresnel, Ulaby E64 permittivity, 34 psu) + E_W = W(0.0094 θ + 0.3)/Ts (Kolbe Eq. 6–11; Meissner & Wentz 2012).
   - **Roughness:** slope variance σ² = 5.22·10⁻³ ξ W, capped at 0.07 (≈ 19.5 m/s) → Ω (→ the flat wind curve in 2.5).
   - **Ice:** emissivity table against θ, with Ti = 0.4 T2m + 0.6·272 K (Kolbe Eq. 15; Svendsen et al. 1983).
4. **Input table (Tab. 2.3)** from `A2_inputs.md`: symbol, meaning, ERA5 variable (V = tcwv, W = √(u10² + v10²), L = tcw − tcwv, Ts = sst, Ti from t2m), unit, and the physical role in one phrase. *How ERA5 is made goes to Data 3.2.*
5. **Linear in c** (main.tex comment; `C3_low_pressure.md`): W, V and L act mainly through the (1 − c) water terms of Eq. 12. So their effect is largest over open water and shrinks linearly towards 100 % ice. Short derivation from Eq. 12. (Your 2.5 paragraph #5 already states the result, so 2.4 gives the reason and 2.5 shows it.)
6. **Closing sentence (lead-over to 4.2):** with this model, the T_B effect of the actual weather against a reference state can be computed and removed from the measurement (regional noise reduction; Andersen et al. 2006; Tonboe et al. 2016; Kolbe Sect. 4.1). How we do it: Sect. 4.2.

**Note the discrepancy:** the provided code uses a MEMLS ice-emissivity table (0.932 at 0° → 0.871 at 60°), while Kolbe Table 1 gives 0.91 → 0.80. We used the code. Say this in one sentence (or in 6.5 "Deviations").

**Cite:** Wentz (1997); Meissner & Wentz (2012); Ulaby et al. (1986); Schanda (1986); Andersen et al. (2006); Svendsen et al. (1983); Kolbe Sect. 3; Hersbach et al. (2020), Bell et al. (2021) only as a reference here.

---

## 2.5 Sensitivity of the brightness temperature to the ERA5 inputs (≈ 1 page + 1 figure + 1 table)

> [!NOTE] ✅ **Already written by Jo:** `B1_sensitivity_report.md` → "2 Theory / 2.4" (now 2.5). Only the 🆕 / ✏️ items below are left.

**✅ What already exists (in this order):**

| # | Paragraph (opening words) | Content | Status |
|---|---|---|---|
| 1 | "The RTM correction uses five ERA5 inputs …" | lead-in: V, W, L, Ts, Ti; model alone | ✅ (✏️ shorten, see below) |
| 2 | "We sweep each input in the RTM alone …" | sweep method: ranges, L = 0 in the other sweeps, θ = 0/30/50°, c = 0 / 100 % | ✅ |
| 3 | "Within the plot we also mark the ±1σ …" | definition of the sensitivity per 1σ, conversion via the ice–water contrast | ✅ |
| 4 | Fig. B1e Antarctic (+ Arctic in appendix) with captions | sweep figure | ✅ (only the open caption TODO c = 0 % / 100 %) |
| 5 | "The results for the RTM sweep show that all effects are nearly linear …" | linear over the observed range, **linear in c** | ✅ |
| 6 | "The wind curve for water flattens …" | roughness cap σ² ≤ 0.07 | ✅ |
| 7 | "The water vapour V, wind speed W and cloud liquid L …" | growth with θ (1.7–2.3), 1/cos θ, H-pol emissivity | ✅ |
| 8 | "The effect of these changes in T_B on the SIC is bigger or smaller …" | hemispheric contrast, ice: Ti, Ts ≈ −0.5 % | ✅ |
| 9 | Table 1 (→ Tab. 2.4) + "In total the effect of L is largest …" | SIC change per 1σ, ranking | ✅ |

**🆕 What is still missing:**

1. **🆕 Theory paragraph after #1, before the sweep** (≈ 5–6 sentences): what the equations in 2.4 already predict, so the sweep becomes the check of an expectation.
   - Wind: 0.0094 θ + 0.3 K per m/s, i.e. 0.3 K at nadir → 0.77 K at 50° → ≈ 0.9 K at 63° (Kolbe Eq. 10, our arithmetic).
   - V and L to first order: T_B ≈ 125 K + 0.68 K/(kg m⁻²)·V + 30 K/(kg m⁻²)·L (Wilheit, N5 UG Eq. 5, Lambertian ocean). This explains why L per kg is much stronger than V.
   - Ts weak: ε ∝ 1/T (2.1), so ε·T is almost constant. This explains your ≈ −0.5 %.
   - The measure "sensitivity × 1σ" follows Tonboe et al. (2021/2022) (`ref_Tonboe2022_plots.md`).
2. **🆕 Closing sentence after #9, the angle link:** the sweep predicts that the noise grows with θ, **but** the L1 T_B already contain NASA's empirical angle correction (2.2, Kolbe p. 1249). So whether the measured noise follows the model is tested in 5.3. (The bridge sentence in 5.3 "The sweep (Section 2.4) already shows …" already exists and fits; ✏️ change it to "Section 2.5".)
3. **✏️ Avoid duplication with 2.4:**
   - #1 starts with "The RTM **correction** uses …". Because the correction is now in 4.2, say "The RTM (Sect. 2.4) uses five ERA5 inputs (Tab. 2.3)" instead of listing them again.
   - #6 and #7 can refer back to the roughness cap and the 1/cos θ path in 2.4. The explanation stays in 2.4; 2.5 just points to it.
4. **Leave out** (already elsewhere in your draft): the exclusion test, the data scatter and the L study (→ 4.4 / 5.2).

**Also from your draft, useful in other theory sections (no new text needed, only check consistency):**
- 5.2 "L stays at the cluster mean, following Kolbe et al. (2024)" → the reason now sits in **4.2** (moved from Theory); 5.2 only refers back.
- 5.2 "in the Antarctic summer, melt and wet snow change the emissivity" → the physics is set up in **2.1** (item 4).
- 6.4 "Ts is unusable with only one 19 GHz channel" → the 1/T argument in **2.1** (item 3).
- ✏️ All "Section 2.4" references in your draft (5.2, 5.3) → "Section 2.5".

---

## Figures and tables for the chapter

| # | Section | What | Status |
|---|---|---|---|
| Tab. 2.1 | 2.1 | emissivities of water, FYI, MYI at 19 GHz | 🆕 values above |
| Tab. 2.2 | 2.2 | ESMR instrument parameters | 🆕 values above |
| Tab. 2.3 | 2.4 | RTM inputs from ERA5 | 🆕 from `A2_inputs.md` |
| Tab. 2.4 | 2.5 | SIC change per 1σ | ✅ exists (Table 1 in B1 report) |
| Fig. 2.1 | 2.2 | incidence angle and footprint against scan position | ✅ `PlotsReport/main/T1_scan_geometry.png` (`t1_scan_geometry.m`) |
| Fig. 2.2 (optional) | 2.1 or 2.4 | T_B of water and ice against θ from the RTM (shows the contrast and the angle effect) | 🆕 could come from the sweep code at the mean state |
| Fig. 2.3 | 2.5 | RTM sweep Antarctic (B1e) | ✅ exists, `PlotsReport/main/B1e_sweep_sic_antarctic.png` |

## Writing order (suggested)

1. 2.4 RTM (most equations; 2.5 already relies on it) → 2. 2.1 emission → 3. 2.3 SIC → 4. 2.2 ESMR → 5. the two 🆕 additions to 2.5 → 6. the chapter intro paragraph.
Each as a `report_notes/T2_x_*.md` draft with the main.tex headings, worked through on the todo-board, then moved to Overleaf.

## Open points

- [ ] **Agree on the new structure** (2.1 emission first, ESMR 2.2, RTM without the correction, correction → 4.2) with Mingming and Axel, ideally also with Tonboe (he set the headings on 24 Nov). Only then change main.tex.
- [ ] Tell Mingming that the correction principle (box in Sect. 0) now goes to 4.2.
- [ ] Intro 1.1 = motivation only (whoever writes the Intro).
- [ ] Check with Tonboe: ice emissivity table (code MEMLS vs. Kolbe Table 1) – which one does he want to see in the report?
- [ ] Wentz (1997) itself is not in `docs/`. The equation numbers come from the code comments. Get the paper if we cite equation numbers.
- [ ] Some equations in Carsey and the UG were garbled by OCR. `T_lit_background.md` says which ones; check them on the page before quoting.
- [ ] For 2.5, consider getting Andersen et al. (2006): it has the classic NWP/RTM sensitivity study, but it is not in `docs/`.
- [ ] Verify a few bibliographic details (author list of Carsey Ch. 12, the SP-489 year) before they go in the .bib.

## Literature extracts

- `T_lit_core.md`: Kolbe, Tellefsen, N5 UG, CCI PUG, the RTM code; the differences between the papers; the reference list. (Its section numbers follow the *old* structure: its 2.1 = now 2.2, its 2.2 = now 2.1 + 2.3, its 2.3 = now 2.4 + 4.2, its 2.4 = now 2.5.)
- `T_lit_background.md`: Carsey (incl. `Literatur_Druck_SW_kurz.pdf` = scans of Steffen et al. 1992 Ch. 10, Eppler et al. 1992 Ch. 4, Wilheit UG pp. 62–73), SP-459/489 (pdf-to-printed page offsets given), Tonboe papers; a section **"Useful for Introduction"** (record history, CDR framework, Kern/Ivanova intercomparisons) → pass it on to whoever writes the intro. Same old section numbering as above.
- Not useful at 19 GHz H: ARC3O (6.9 GHz), Kang 2023, Tonboe 2011.

Note: `docs/literature/Tonboe/2024_Mapping…` = Kolbe et al. (2024), and `Tonboe/2026_Mapping…` = **Tellefsen** et al. (2026). Cite Tellefsen as the first author.
