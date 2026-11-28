# Literature extract for the THEORY chapter (Nimbus 5 ESMR, regional noise reduction)

## 0. What the files actually are (checked with `cmp`)

- `docs/literature/Tonboe/2024_Mapping_of_sea_ice_concentration_using_the_NASA_NIMBUS_5_Electrically.pdf` is **byte-identical in extracted text to `docs/Kolbe_etal_essd-16-1247-2024.pdf`**. Same paper: Kolbe, Tonboe & Stroeve (2024), ESSD 16, 1247-1264. Cite once as Kolbe et al. (2024).
- `docs/literature/Tonboe/2026_Mapping_sea_ice_concentration_using_Nimbus_5_ESMR_and_local_dynamical.pdf` is **identical to `docs/Tellefsen_etal_essd-18-2891-2026.pdf`**. Same paper: Tellefsen, Tonboe & Kolbe (2026), ESSD 18, 2891-2906. First author is Tellefsen, NOT Tonboe, so cite as Tellefsen et al. (2026) (the filename "Tonboe/2026" is just the folder). Tonboe is the corresponding author and supervisor.
- Page numbers below are the **printed journal pages** (Kolbe 1247-1264, Tellefsen 2891-2906, N5 Users Guide printed page numbers 59-96, CCI PUG page n of its own numbering). Where only the PDF layout was readable I say so. Kolbe Eq. 10, 12, 14 were verified against the page image (garbled in text extraction).
- Equation numbers "Eq. K#" = Kolbe 2024; "Eq. T#" = Tellefsen 2026; "Eq. W#" = Wentz 1997 equation numbers as quoted in the code comments (I did not have Wentz 1997 itself, so those numbers come from `provided/esmr_rtm.m`).

---

## 2.1 Nimbus 5 ESMR (instrument)

Primary: Kolbe 2024 Sect. 2 (p. 1248); Tellefsen 2026 Sect. 2 (p. 2892); N5 Users Guide Sect. 4.1 and 4.3, Table 4-5 (pp. 59, 74-77, 95); CCI PUG Sect. 2 (p. 10).

| Item | Value | Source |
|---|---|---|
| Type | One-channel, cross-track (across-track) scanning, electrically scanned phased-array radiometer | Kolbe p.1248; Tellefsen p.2892 |
| Frequency | 19.35 GHz (receiver centre frequency; IF 5-125 MHz, i.e. 19.225-19.475 GHz with a 10 MHz gap at the centre; Table 4-5 lists nominal RF bandwidth 300 MHz) | N5 UG p.59 (Sect. 4.1), p.95 (Table 4-5) |
| Polarisation | "Horizontal" in the papers. UG: linear, E vector parallel to the spacecraft velocity vector (i.e. perpendicular to the scan/incidence plane, which is what is called H-pol) | UG p.59, p.95 (Table 4-5); Kolbe p.1248 |
| Antenna | Phased array, 103 waveguide elements with ferrite phase shifters, aperture 83.3 x 85.5 cm (Kolbe: 85.5 x 83.3 cm; Tellefsen rounds to 83 cm x 83 cm) | UG p.59; Kolbe p.1248; Tellefsen p.2892 |
| Scan | 78 beam positions perpendicular to track, from 50 deg left to 50 deg right of nadir (this is the **scan angle at the satellite**, +-50 deg), one scan every 4 s | UG p.59 (Sect. 4.1); Table 4-5 "Beam Scan Angle +-50 deg". Beam centre formula (alpha_y)_J = arcsin[sin(50 deg)(2J-79)/77] (UG p.77, OCR of the equation partly garbled) |
| No nadir beam | No beam is exactly at nadir; closest positions +-0.7 deg (0.76 deg in `spos2ia.txt`) | Kolbe p.1248; UG p.77; `provided/spos2ia.txt` |
| Incidence angle at the surface | Max about 64 deg on both sides (Earth curvature makes it larger than the 50 deg scan angle). `provided/spos2ia.txt` lists the 78 values: -63.858, -61.691, ... , -0.761, +0.761, ... , +63.858 deg (step about 1.5-2.2 deg, growing towards the edge). Negative = left, positive = right | Kolbe p.1248; `provided/spos2ia.txt`; read_me.txt |
| Beam width | 1.4 deg x 1.4 deg near nadir, degrading to 2.2 deg cross-track x 1.4 deg down-track at the +-50 deg ends; broadside half-power beamwidth 1.4 deg | UG p.59, p.95 |
| Footprint / resolution | ~25 x 25 km near nadir, degrading to ~160 km cross-track x 45 km along-track at the swath edge (Kolbe, UG, CCI PUG); Tellefsen says "approximately 150 km at 63 deg" | UG p.59 (Fig. 4-1); Kolbe p.1248; CCI PUG p.10; Tellefsen p.2892 |
| Orbit | Near-circular, height about 1112 km (Tellefsen: ~1100 km), inclination 81 deg (Kolbe, CCI PUG); 13.4 orbits per day (Tellefsen) | Kolbe p.1248; Tellefsen p.2892 |
| Swath | about 3100 km; covers both poles, no pole hole (unlike SMMR/SSMI/AMSR) | Kolbe pp.1248, 1255; Tellefsen p.2892 |
| Global coverage | UG: coverage overlaps at the equator, complete global coverage in 12 h | UG p.59 |
| Period | 11 Dec 1972 - 16 May 1977 (1617 d; Tellefsen: 1616 d) with interruptions | Kolbe p.1248; Tellefsen abstract |
| Data format | Original tape (TAP/CBTT) archive, NASA GES DISC; converted to NetCDF; each point collocated with nearest ERA5 in time/space; each logical record = 8 scans = 32 s | Kolbe p.1248-1249, Table A1 (p.1260); UG p.96 Sect. 4.4.3 |
| Radiometer performance (design) | Delta T rms 1.5 K (per 47 ms), absolute accuracy 2 K, dynamic range 50-330 K, Dicke load ~338 K, ambient load, sky horn <3 K | UG p.95 (Table 4-5) |
| Instrument noise used for the uncertainty model | delta T_B = 3 K (from Parkinson et al. 1987) | Kolbe Sect. 4.2 p.1254 (Eq. K17 text); CCI PUG p.14 |

### Calibration (as built)
- Two-point calibration against sky-horn (cold, <3 K) and ambient load, T_in = T1 + (T2 - T1)(V - V1)/(V2 - V1) (UG Eq. 6, p.80). Radiometer noise relation Delta T = k(Ts+T_N)/sqrt(beta*tau) (UG p.80, formula only partly legible in the OCR; says k = 2 fits observed Delta T). UG states state-of-the-art calibration accuracy of 0.5-1 K (p.81).
- Ferrite-switch leakage causes about 3 K even/odd-scan difference, corrected by NASA (UG p.83).
- NASA's L1 TB include an **empirical correction for antenna lobe structure, antenna loss and (roughly) the angular TB variation**, because of a cross-polarised grating lobe found after launch that affects all beams except near nadir (NASA CR 1974 p.400, quoted in Kolbe p.1249). The angle part cannot be removed separately, so **L1 TB do not decrease with incidence angle as expected physically for ocean/ice** (Kolbe p.1249; Tellefsen p.2892). IMPORTANT for the sensitivity chapter: the RTM nevertheless uses an angle-dependent emissivity (Kolbe p.1257-1258 notes this may have introduced noise into the angular dependence of SIC).

### Known problems
- Hot-load anomaly: big data gaps March-May 1973 and Aug 1973 (Kolbe p.1248). Calibration jump after it (SH ocean TB several K lower, Kolbe p.1258, citing Comiso & Zwally 1980; Zwally et al. 1983).
- No data 3 June - 14 Sept 1975 (ground station used for Nimbus 6; Kolbe p.1248; CCI PUG says 25 Aug 1975), afterwards only every second day; very irregular from late 1976 (Kolbe p.1248; Tellefsen p.2894).
- May-July 1976: obvious calibration issue (dip then sharp increase; Kolbe Fig. 2 p.1252, p.1258).
- Saturation malfunction from orbit 1062 (28 Feb 1973): instrument response limited to 110-220 K instead of 110-300 K for varying periods; NASA's side-lobe/angle correction makes the clipped level different for each scan position (stripe pattern) (Tellefsen Sect. 3.1.4, p.2894, Fig. 1).
- Edge of swath noisier and coarser; Kolbe removes the 4 outermost positions (incidence angles 57-64 deg, new edge about 56 deg) (Kolbe p.1249-1250). Tellefsen/LDTP also avoids lat > 88N because data there come only from scan positions with incidence > 50.1 deg (p.2895).
- Erroneous TB values/scan lines, jumps; filters Eq. K1-K4 (p.1249): 90 K < TB <= 273.15 K; mean absolute difference between consecutive scan lines <= 50 K; |p_i - p_{i-1}| + |p_{i+1} - p_i| <= 150 K; reject 7 consecutive identical values; plus analog-voltage gradient filter (> 10 removed). 13 496 orbit files before filtering, 10 649 (about 79 %) after.
- The raw L1 variables (Appendix A1, Kolbe Table A1 p.1260): Brightness_temperature of 78 spots in K x 10, Latitude/Longitude x 10, HOT/COLD load mean/RMS, MUX 1-6, Analog_0..15, ERA5: u10, v10, t2m, istl1-4, lsm, msl, siconc, sst, skt, tcw, tcwv.
  Note: Kolbe's table calls u10 "parallel to latitude", the CCI PUG says "parallel to longitude" (both wrong/inconsistent; u10 is the eastward component).

---

## 2.2 SIC from one channel

### Emission physics (qualitative)
Source: N5 Users Guide Sect. 4.2 (pp. 62-72) - the best textbook-style source for the instrument frequency.
- Rayleigh-Jeans regime at microwave frequencies, T about 200-300 K; radiative transfer for a non-scattering medium dT_B/ds = gamma [T(s) - T_B] (UG Eq. 1, p.62).
- Observed TB (UG Eq. 2, p.62): T_B = integral_0^H T(h) gamma(h) tau(h) dh + tau(H)[ eps T_0 + (1 - eps) T_s' ] where tau(h) = exp(-integral gamma sec theta dh), eps = surface emissivity, T_0 = surface thermodynamic temperature, T_s' = reflected sky temperature (angle-averaged; specular vs Lambertian approximation, UG Eq. 3-4, p.63; the choice is "lost in the overall uncertainties").
- At 19.35 GHz variations of emissivity dominate over variations of the physical temperature across the surface (UG p.64). Liquid water has extremely large dielectric constant (UG Fig. 4-8).
- Smooth water: emissivity from Fresnel theory; at 19.35 GHz essentially **no sensitivity to salinity**; emissivity varies about as 1/T so the TB of a smooth water surface is virtually independent of water temperature (UG p.65-66). Sea-surface emissivity depends on roughness and foam, i.e. on wind (UG p.66, Fig. 4-10).
- Land emissivity typically > 0.9, so land-water contrast > 100 K (UG p.66).
- Ice: "significant emissivity contrast with water" (UG p.68). **First-year ice is more emissive than multi-year ice**; the FYI-MYI contrast at 19.35 GHz is about 12 % (emissivity), about 20 % of the new-ice/open-water contrast, so in non-beam-filling situations it adds about 10 % uncertainty to the ice fraction in a footprint (UG pp. 69-70, Fig. 4-12). Wet snow raises brightness, very dry snow can have anomalously low emissivities (UG p.67).
- Water-vapour/cloud sensitivity over ocean (Lambertian assumption): **T_B = 125 K + A V + B L** (UG Eq. 5, p.70-71) with A = 6.8 K/(g cm^-2), B = 300 K/(g cm^-2), V = 2-4 g/cm^2, L approx 0-0.02 g/cm^2 "so contributions are quite comparable" (p.71-73). Wind adds (Fig. 4-10). So 19.35 GHz TB "cannot be unambiguously interpreted in terms of any one atmospheric variable but rather as a linear combination of surface wind, water vapour and liquid water" (UG p.73). Rain: opaque, TB > 250 K (UG p.73).
- Emissivity values used in the RTM: Kolbe Table 1/Fig. 1 (first-year ice, from thermodynamic+emission model of Tonboe 2010, Arctic winter): 0.91 at 0 deg falling to 0.80 at 60 deg and 0.77 at 65 deg (Kolbe p.1250-1251). The *provided* code has a different table (MEMLS winter mean): 0.9318 (0 deg) ... 0.8713 (60 deg). See Sect. "Differences".
- Water emissivity E_water = E_0 + E_W with E_0 = 1 - r_h Fresnel (Eq. K6-K9) and the wind part Eq. K10; see 2.3.
- Tellefsen p.2894: MYI has lower emissivity than FYI "due to increased scattering from the snow and sea ice microstructure (Tonboe 2010)"; typical tie points T_FYI 235-240 K, T_MYI 215-220 K (p.2894; Kolbe Fig. 2 p.1252 shows ice TB about 200-240 K, open water about 130-150 K). Penetration depth in water < 1 mm at 19 GHz (Ulaby 1986), so melt ponds look like water (Tellefsen p.2898).

### Linear mixing / tie-point SIC equation
- Kolbe Eq. 12 (RTM) is the linear mixing of the water and ice emission weighted by c_ice (Andersen et al. 2006) - see 2.3.
- Simplified SIC algorithm (Kolbe Sect. 4.2, Eq. K16, p.1253; identical CCI PUG Eq. 1 p.14; Tellefsen Eq. T5 p.2894):

```latex
c_\mathrm{ice} = \frac{T_{B,\mathrm{measured}} - T_{p,\mathrm{water}}}{T_{p,\mathrm{ice}} - T_{p,\mathrm{water}}}
```
  Tie points = "typical signatures of 100 % ice and open water (0 % ice)", used as reference (Kolbe Sect. 4.1 p.1251). Dynamical tie points reduce SIC biases from seasonal/interannual TB variation (Kongoli 2011), instrument drift, RTM and ERA5 biases (Kolbe p.1251). Tellefsen writes them as T_p,water(t) and T_p,ice(i,j,t).
- Tie-point selection (Kolbe p.1251-1252, Table 2): ERA5 SIC > 0.8 and 5x5-box mean SIC > 0.8, 100 K < TB < 274 K, latitude > 32N (Arctic) or < -48 (Antarctic) for ice; ERA5 SIC = 0, 5x5-box mean < 0.01, SST > 278 K, 90 K < TB < 180 K for water. Daily means, then 15-day running mean (7 d before + 7 d after). ERA5 SIC before 1979 comes from HadISST2 (ice charts etc.) (p.1251).
- Iteration (Kolbe p.1253-1254): step 1 c_ice from uncorrected TB and uncorrected tie points, truncate to [0,1], open-water filter c_ice < 0.15 -> 0 (CCI PUG says < 0.3, see Differences). Step 2: use c_ice in the RTM, correct TB, recompute with corrected TB and corrected tie points; reference V, W, L, ... are c_ice-weighted means of the water and ice tie-point values. Only one iteration needed ("updates small", Kolbe p.1253; the CCI PUG says "after two iterations").
- Uncertainty (Kolbe Eq. K17-K19, p.1254; CCI PUG Eq. 2-3 p.14-15), delta_TB = 3 K:

```latex
\delta c_\mathrm{alg}=\Big[\Big(\tfrac{\delta T_B}{T_{p,ice}-T_{p,water}}\Big)^2+\Big(\tfrac{-(1-c)\,\delta T_{p,water}}{T_{p,ice}-T_{p,water}}\Big)^2+\Big(\tfrac{-c\,\delta T_{p,ice}}{T_{p,ice}-T_{p,water}}\Big)^2\Big]^{1/2},\quad
\delta c_\mathrm{tot}=\big[\delta c_\mathrm{alg}^2+\delta c_\mathrm{resamp}^2\big]^{1/2}
```
  (Kolbe Eq. 17 includes the instrument term; Eq. 18 omits it because it is already inside the tie-point uncertainties; resampling uncertainty = max-min c_ice in a 3x3 window, Eq. 19.) Useful for "why noise matters": 1 K of TB noise maps to delta c = 1 K / (T_ice - T_water); with Kolbe Fig. 2 values (ice about 220-240 K, water about 135 K, read by eye from the figure, NOT a number stated in the text) this is about 1 % SIC per K. State as own estimate if used.

### Why one channel is noisy / ambiguous
- ESMR is single-channel, so TB and c_ice are sensitive to the emitting-layer temperature; ambiguity between SIC, ice type and emitting-layer temperature (Kolbe p.1253, p.1255 - MYI appears with lower SIC).
- Tellefsen p.2894: model has two unknowns (c_MYI, SIC) but one observable (TB). Multi-channel instruments (SMMR, AMSR2) resolve it (Comiso et al. 1997); here the LDTP uses space-time information as additional "modality".
- Over water TB is affected by V, L, W (and T_s only weakly) (see 2.4); the correction works best over open water, over ice the main noise sources (snow depth, density, grain size, melt/refreeze, ridges, leads) are not in the RTM, atmosphere is only about one third of total noise over ice (Kolbe p.1253, p.1257, citing Tonboe et al. 2021).
- The 30 % threshold is used for extent because of the relatively high ESMR noise (Kolbe p.1256); Tellefsen p.2899/2903: open-water SIC biases up to 20 % near ice edge, "higher than the noise in modern multi-channel records".

---

## 2.3 Radiative transfer model and noise correction

Sources: Kolbe Sect. 3 (pp. 1250-1251) and Sect. 4.1 (pp. 1251-1253); provided code `provided/esmr_rtm.m` / `.py`; Wentz (1997) for the atmosphere.

### Model inputs / output (Kolbe Eq. K5, p.1250)
```latex
T_B = \mathrm{RTM}(V, W, L, T_s, T_i, c_\mathrm{ice}, \theta)
```
V = columnar water vapour [mm or kg m^-2] (ERA5 tcwv), W = 10 m wind [m/s] (from u10, v10), L = columnar cloud liquid water [mm or kg m^-2], T_s = SST [K], T_i = ice emitting-layer temperature [K], c_ice in [0,1], theta = incidence angle [deg]; output TOA TB at 19.35 GHz H-pol. "Comparable to RTMs of Andersen et al. 2006 and Tonboe et al. 2016 but applicable at different incidence angles over both ocean and ice."
Atmospheric part from Wentz (1997) (emission, transmissivity, reflectivity at the sea surface), plus added modules for ice emissivity (Fig. 1) and open-water reflectivity as function of incidence angle. Validation: TB within about 2 K of RTMs for AMSR (Meissner & Wentz 2000), SMMR (Wentz 1983), SSM/I (Wentz 1997) at 55 deg incidence (Kolbe p.1251). Absolute bias not important because only a DIFFERENCE of two simulations is used (Kolbe p.1251).

### Sea-water emissivity (Kolbe Eq. K6-K11, p.1250)
Permittivity from Ulaby et al. (1986) eq. E64 (p. 2046), salinity fixed 34 ppt (insensitive at 19 GHz). Fresnel horizontal power reflectivity (Schanda 1986, Eq. 1.52):
```latex
r_h(\theta)=\frac{(p-\cos\theta)^2+q^2}{(p+\cos\theta)^2+q^2},\quad
p=\tfrac{1}{\sqrt2}\Big[\big((\epsilon_r'-\sin^2\theta)^2+\epsilon_r''^2\big)^{1/2}+(\epsilon_r'-\sin^2\theta)\Big]^{1/2},\quad
q=\tfrac{1}{\sqrt2}\Big[\big((\epsilon_r'-\sin^2\theta)^2+\epsilon_r''^2\big)^{1/2}-(\epsilon_r'-\sin^2\theta)\Big]^{1/2}
```
```latex
E_0 = 1 - r_h,\qquad E_W=\frac{W\,(0.0094\,\theta+0.3)}{T_s},\qquad E_\mathrm{water}=E_0+E_W
```
with theta in degrees, W in m/s; the wind sensitivity Delta(E_W T_s)/Delta W = 0.0094 theta + 0.3 (K per m/s) is "almost linear for 0-63 deg" (Meissner & Wentz 2012). "This combination of E_0 and E_W follows Wentz (1997)." (The printed text of Eq. 7-8 contains typos; code uses the standard form above.)

### TOA brightness temperature (Kolbe Eq. K12, p.1250; verified from page image)
```latex
T_B = T_{BU} + \tau\Big[(1-c_\mathrm{ice})E_\mathrm{water}T_s + (1-c_\mathrm{ice})(1-E_\mathrm{water})(\Omega T_{BD}+\tau T_{BC}) + c_\mathrm{ice}E_\mathrm{ice}T_i + c_\mathrm{ice}(1-E_\mathrm{ice})(T_{BD}+\tau T_{BC})\Big]
```
T_BU upwelling atmospheric TB, T_BD downwelling, T_BC = 2.7 K cosmic background, tau atmospheric transmissivity, Omega = reflection reduction factor due to surface roughness (applied to open water only), E_ice = first-year-ice emissivity (Table K1). Linear mixing after Andersen et al. (2006). Cloud liquid water enters only via tau (absorption) in the code.

### What the provided RTM (`provided/esmr_rtm.m`, identical physics in `esmr_rtm.py`) actually computes
(Header: "Wentz: a well calibrated ocean algorithm for ssm/i. JGR 102(C4), 8703-8718, 1997 with modifications to work at incidence angles between nadir and 60 deg and over sea ice. Computes the brightness temperature ... at 19 GHz horizontal polarisation".)
Signature `Tb = esmr_rtm(V,W,L,Ts,Ti,c_ice,theta)`; V [mm], W [m/s, 10 m], L [mm], Ts, Ti [K], c_ice [0-1], theta [deg].
1. Ice emissivity: table from **MEMLS** simulations, "19H, avg. for winter months Nov-Mar": theta = 0,5,...,60 deg -> 0.9318, 0.9316, 0.9309, 0.9296, 0.9278, 0.9254, 0.9222, 0.9180, 0.9126, 0.9058, 0.8994, 0.8883, 0.8713; linear interpolation (only defined 0-60 deg; MATLAB scalar code returns NaN outside, Python interp1d raises an error).
2. Atmospheric coefficients "Table 1" (Wentz 1997, 19H): c0=240.0, c1=3.0596, c2=-7.6441e-2, c3=8.8595e-4, c4=-4.080e-6, c5=0.60, c6=-0.16, c7=-0.0213, a0=11.80, av1=2.23e-3, av2=0; "Table 2": Xi = 0.688.
3. c_ice clipped to [0,1].
4. Effective water-vapour temperature Tv (Eq. W18a/b): Tv = 273.16 + 0.8337 V - 3.029e-5 V^3.33 for V <= 48 mm, else 301.16 K.
5. Cloud: Tl = (Ts+273)/2 (Eq. W22/23); A_L37 = 0.208 (1 - 0.026 (Tl - 283)) L; A_L = 0.2858 A_L37 (19 GHz scaling of 37 GHz liquid absorption).
6. Effective atmospheric temperatures: T_D = c0 + c1 V + c2 V^2 + c3 V^3 + c4 V^4 + c5 (Ts - Tv) (Eq. W17a); T_U = T_D + c6 + c7 V (Eq. W17b).
7. Absorption: A_0 = (a0/T_D)^1.4 (oxygen, Eq. W20); A_V = av1 V + av2 V^2 (water vapour, Eq. W21); transmissivity (Eq. W19)
```latex
\tau=\exp\!\big[-(A_0+A_V+A_L)/\cos\theta\big]
```
   T_BU = T_U (1 - tau) (Eq. W16a), T_BD = T_D (1 - tau) (Eq. W16b); T_BC = 2.7 K.
8. Water emissivity: permittivity (real, imaginary) of 34 psu water tabulated for -5...25 degC (Ulaby 1986 E64a) with linear interpolation (NaN/error outside this SST range!), Fresnel via Schanda Eq. 1.52, E_0 = 1 - |r_h|; wind term E_W = (0.0094 theta + 0.3) W / T_s ("Ulaby + Meissner and Wentz 2012").
9. **Roughness for the reflected downwelling only** (Wentz Eq. 28-29): slope variance sigma^2 = 5.22e-3 * Xi * W, **capped at sigma^2 = 0.07** (reached for W about 19.5 m/s: 0.07/(5.22e-3*0.688) = 19.5); Omega = 1 + 6.1 (sigma^2 - 68 sigma^6) tau^2.
10. Emissivity = E_0 + E_W (Eq. W24-style), then Eq. W16/K12 as above.
Cap/limits to mention: sigma^2 cap 0.07 (about 19.5 m/s wind), V > 48 mm branch, c_ice clip, SST range -5..25 degC for the permittivity table, angle range 0-60 deg for the ice table. (No explicit cap on W itself for E_W, which is linear in W.) Ice emissivity does not depend on temperature or frequency; no snow/scattering physics; T_i is the only ice-layer parameter.

### Noise correction (Kolbe Sect. 4.1, Eq. K13-K15, pp.1252-1253; Page image verified)
```latex
T_{B,\mathrm{corrected}} = T_{B,\mathrm{measured}} + \Delta T_{B,\mathrm{simulated}}
```
```latex
\Delta T_{B,\mathrm{simulated}} = \mathrm{RTM}(\overline V,\overline W,\overline L,\overline T_s,\overline T_i,c_\mathrm{ice},\theta) - \mathrm{RTM}(V,W,\overline L,T_s,T_i,c_\mathrm{ice},\theta)
```
- Overbar = daily mean values for the cluster of points selected for the tie point; c_ice = 0 open-water tie point, c_ice = 1 ice tie point. First term = "simulated reference TB", second = TB with actual ERA5 values for the grid point.
- **L is not corrected**: the mean L is used in both reference and actual simulation (Kolbe p.1251).
- Delta T can be negative or positive; subtraction of two simulations cancels model and ERA5 biases (p.1251-1252).
- Ice emitting-layer temperature (Svendsen et al. 1983; Eq. K15): 
```latex
T_i = 0.4\,T_{2m} + 0.6\cdot 272\ \mathrm{K}
```
  with T_2m ERA5 2 m air temperature (tie-point cluster mean for the reference).
- Correction magnitude grows with incidence angle because the path length (1/cos theta) is longest at the edge; e.g. when the reference atmosphere is drier than the actual one the ends of the corrected TB turn negative, strongly positive otherwise (Kolbe p.1252, Fig. 4 p.1253, 1 Jan 1974).
- The correction works best over open water; over ice only T_i is modelled (p.1253).
- Result: consistent reduction of the TB standard deviation over water in both hemispheres (Fig. 5 p.1254, Jan 1974; p.1257 Discussion).
- Iteration over c_ice: see 2.2 (RTM needs c_ice; c_ice from uncorrected TB -> RTM correction -> c_ice again; reference V,W,L,... c_ice-weighted mixtures of the water and ice tie-point means). CCI PUG flow chart (Fig. 1, p.12-13): D tie points -> E uncorrected SIC -> F corrected TB -> G SIC and uncertainty.
- Tellefsen 2026 does not change the RTM correction: "implementation uses the regridded TB from v1.0, where the RTM TB corrections have already been applied" (p.2894); tie points are re-derived after the correction because the correction may introduce ERA5/RTM biases (p.2892). Hemispheric Kolbe tie points are still used for open water.

### Extra references in the Kolbe correction chain
Wentz 1997 (atmosphere, roughness), Meissner & Wentz 2012 (wind sensitivity of E_W; 6-90 GHz), Ulaby et al. 1986 (water permittivity E64), Schanda 1986 (Fresnel reflection), Tonboe 2010 (ice emissivity model), Svendsen et al. 1983 (T_i from T_2m), Andersen et al. 2006 (linear mixing, NWP correction), Tonboe et al. 2016 (EUMETSAT CDR methodology), Lavergne et al. 2019, Hersbach et al. 2020 + Bell et al. 2021 (ERA5 and back extension).

---

## 2.4 Sensitivity of TB to ERA5 inputs / geophysical noise

(No dedicated sensitivity table in Kolbe/Tellefsen; the numbers below are what the sources state. Your own B1/B2 analysis supplies the rest.)

- Definition: geophysical noise = TB variability not related to ice concentration: for open water atmospheric water vapour, cloud liquid water, wind-induced roughness (foam) and SST; for ice, emitting-layer temperature and snow/ice processes (Tellefsen p.2892 "wind-induced roughness, atmospheric temperature, water vapour, cloud liquid water and ice temperature"; Tonboe et al. 2021 for the simulation of this noise; read_me.txt task text). Instrument noise (3 K) and calibration drift are separate (handled by dynamical tie points, Kolbe p.1251, 1258-1259).
- Order-of-magnitude (N5 UG Eq. 5 p.70-71): dTB/dV = 6.8 K per g cm^-2 = 0.68 K per kg m^-2 (note units: 1 g/cm^2 = 10 kg/m^2, so 0.68 K/(kg m^-2)); dTB/dL = 300 K per g cm^-2 = 30 K per kg m^-2; typical V 2-4 g/cm^2 (20-40 kg m^-2), L 0-0.02 g/cm^2 (0-0.2 kg m^-2). Rain: opaque, TB > 250 K (UG p.73). This is a first-order Lambertian-surface approximation, the code's Wentz model gives the full non-linear answer.
- Wind: dE_W T_s / dW = 0.0094 theta + 0.3 K per m/s (Kolbe Eq. 10, p.1250; Meissner & Wentz 2012) - grows with incidence angle (0.3 K per m/s at nadir to about 0.9 K per m/s at 63 deg; the 0.9 value is own arithmetic: 0.0094*63+0.3 = 0.89). UG p.66: at nadir foam coverage is the dominant effect; wind effect not separable from vapour/cloud effect with a single frequency (UG p.66, 73).
- SST: smooth-water emissivity varies about 1/T so TB nearly independent of water temperature (UG p.66); T_s enters mainly via E_water*T_s and the atmospheric T_D (Tv term, Eq. W17a) and the cloud absorption (Tl).
- Why H-pol at 19 GHz is sensitive to atmosphere: ocean TB is low (about 130-150 K, Kolbe Fig. 2, Table 2 criterion 90-180 K) because the emissivity of calm water is low (about 0.4-0.5 H-pol at 19 GHz, UG Fig. 4-9, value read from figure; sea-surface reflection of the cold sky); the warm atmosphere adds emission and attenuates the cold-surface signal, so open-water TB is strongly atmosphere-dependent while ice (emissivity 0.8-0.9, TB about 220-240 K) is much less (Kolbe p.1253; "atmospheric noise ... smaller over ice: only about one third of total noise", p.1257-1258). H-pol is more sensitive to surface/atmosphere than V-pol at oblique angles because the horizontal Fresnel reflectivity increases with angle while V-pol has a Brewster angle (physical argument, textbook, cite Ulaby 1986 / Schanda 1986; not stated in the papers).
- Incidence angle dependence (key results to cite):
  * Path length factor 1/cos theta in tau; "the absolute value of the correction is largest at high incidence angles" (Kolbe p.1252, Fig. 4).
  * Ice emissivity decreases with angle (Table K1: 0.91 -> 0.77, p.1251).
  * Wind sensitivity of E_W linear in theta (Eq. 10).
  * Fresnel reflectivity of water (H-pol) increases with theta, so TB_water decreases with theta in the physical model; but NASA's L1 TB is angle-corrected, so measured TB has no such dependence (Kolbe p.1249).
  * Outer positions have higher noise and coarser resolution (Kolbe p.1249-1250, Veng 2021); 4 outermost positions removed (new max about 56 deg). Kolbe suggests angle-dependent tie points as possible improvement (p.1258).
  * "By correcting for atmospheric effects with ERA5 ... we might have introduced some noise into the angular dependency of the SIC due to the use of an incident-angle-dependent emissivity in the RTM" (Kolbe p.1258).
- ERA5 quality: pre-1979 ERA5 is the back extension (preliminary, Bell et al. 2021), SIC from HadISST2 (Kolbe p.1251). Collocation is nearest neighbour in time and space (Kolbe p.1248), i.e. up to hours of time mismatch (hourly ERA5; exact max offset not stated).

---

## Differences between Kolbe 2024, Tellefsen 2026 (= the "Tonboe 2026" file) and the CCI PUG relevant to theory

| Topic | Kolbe 2024 | Tellefsen 2026 | CCI PUG 2022 |
|---|---|---|---|
| Scope | v1.0 SIC; RTM + hemispheric dynamical tie points | v1.1: same RTM/correction (reused), new QC filters + local dynamical tie points (LDTP) | Product guide, equations only briefly |
| Valid TB range | 90 K < TB <= 273.15 K (Eq. K1) | 90 K < TB < 310 K (Eq. T1; 310 K = instrument upper limit) | - |
| QC | Analog-voltage gradient (>10), 50 K scan-line diff, 150 K outlier, 7 repeated values; removes 4 outermost positions; 79 % of files retained (about 45 % of data points, Tellefsen p.2903) | Filters rely only on TB (not on housekeeping): value, 3x3 median pixel filter (75 K), sweep filters (|dTB| > 0.09, 0.06), swath filter (saturation); 77 % of data points kept (23 % discarded) | - |
| Ice tie point | Hemispheric daily tie points, 15-d running mean; single ice tie point T_p,ice(t) | T_p,ice(i,j,t) = c_MYI T_MYI + (1 - c_MYI) T_FYI (Eq. T6); local, found where running std dev rSD < 3.737 K, 205 K < rM < 255 K (Eq. T7-T10), N = 15 (min 7), max age 180 d, else Kolbe tie point; open-water tie point unchanged (Kolbe) | - |
| Ice-type ambiguity | Mentioned (MYI appears with lower SIC), not resolved | Resolved partly: MYI bias +9.0 %, FYI -2.0 % difference v1.1 - v1.0; open-water bias up to 20 % near ice edge vs NIC charts | - |
| RTM description | Full (Sect. 3, Eq. K5-K15, Table K1) | Only referenced, corrections already applied in v1.0 | Not described (refers to ATBD) |
| Open-water filter | c_ice < 0.15 -> 0 | (not restated) | c_ice < 0.3 -> 0 |
| Iterations | one iteration "updates small" | - | "after two iterations" |
| Footprint at edge | 160 x 45 km | ~150 km at 63 deg | 160 x 45 km |
| Antenna size | 85.5 x 83.3 cm | 83 x 83 cm | 85.5 x 83.3 cm |
| Operation | 1617 d; restart Sept 14 1975 / gap 3 Jun - 14 Sep | 1616 d; restart 14 Sept 1975 | 1617 d; gap 3 Jun - 25 Aug 1975 |
| Orbit | 1112 km, 81 deg | about 1100 km, 13.4 orbits/day | 1112 km, 81 deg |
| Extent | Threshold 30 % | identical extent to v1.0 at 30 % threshold | - |

Differences between papers and the provided code (important for the report):
- **Ice emissivity table**: Kolbe Table 1 gives 0.91 (0 deg) ... 0.80 (60 deg), 0.77 (65 deg), from the Tonboe (2010) thermodynamic/emission model; the provided code uses MEMLS winter-mean values 0.9318 ... 0.8713 (60 deg). Say clearly which one you use (the provided code is what you ran).
- Kolbe Eq. K12 applies Omega only to the open-water downwelling term; the code does the same. Eq. K12 as printed has (1 - c_ice) multiplying only water parts, as in the code.
- Kolbe says the open-water SST for tie points > 278 K; the code's permittivity table covers -5..25 degC (i.e. T_s up to 298 K).
- Kolbe says reference means use tie-point cluster means; the task text (read_me.txt) asks to evaluate by exclusion which ERA5 parameters matter, i.e. replace actual by reference for one parameter at a time.

---

## References to cite (with where the concept comes from)

Cited directly by the sources (need not be read, but cite via the source):
- Kolbe, W. M., Tonboe, R. T., Stroeve, J.: Mapping of sea ice concentration using the NASA NIMBUS 5 ESMR data from 1972-1977, ESSD 16, 1247-1264, 2024, doi:10.5194/essd-16-1247-2024. (all of 2.1-2.4)
- Tellefsen, E. H., Tonboe, R. T., Kolbe, W. M.: Mapping sea ice concentration using Nimbus-5 ESMR and local dynamical tie points, ESSD 18, 2891-2906, 2026, doi:10.5194/essd-18-2891-2026. (2.1, 2.2, LDTP)
- Sabatini, R. R. (ed.): The Nimbus 5 User's Guide, NASA GSFC, 1972, Sect. 4 (Wilheit, ESMR experiment). (instrument, physics, calibration)
- ESA CCI+ Sea Ice: PUG-ESMR D4.2 Issue 1.1, 2022. (data/processing chain)
- Wentz, F. J.: A well-calibrated ocean algorithm for SSM/I, J. Geophys. Res. 102, 8703-8718, 1997. (atmosphere model, roughness; code Eq. numbers W16-W29)
- Wentz, F. J.: A model function for ocean microwave brightness temperatures, J. Geophys. Res. 88, 1892-1908, 1983 (SMMR).
- Meissner, T., Wentz, F.: The emissivity of the ocean surface between 6 and 90 GHz over a large range of wind speeds and earth incidence angles, IEEE TGRS 50, 3004-3026, 2012. (wind term Eq. K10)
- Meissner, T., Wentz, F.: AMSR Ocean Algorithm ATBD v2, 2000.
- Ulaby, F. T., Moore, R. K., Fung, A. K.: Microwave Remote Sensing, Active and Passive, Vol. 3, Artech House, 1986 (E64 water permittivity, penetration depth). Kolbe lists "Moore" as "Ulaby, Moore and Fung".
- Schanda, E.: Physical Fundamentals of Remote Sensing, Springer, 1986, Eq. 1.52 (Fresnel).
- Andersen, S., Tonboe, R., Kern, S., Schyberg, H.: Improved retrieval of sea ice total concentration from spaceborne passive microwave observations using NWP model fields, Remote Sens. Environ. 104, 374-392, 2006. (RTM with NWP, linear mixing)
- Tonboe, R. T., Eastwood, S., Lavergne, T., et al.: The EUMETSAT sea ice concentration climate data record, The Cryosphere 10, 2275-2290, 2016. (dynamical tie points, noise reduction methodology)
- Tonboe, R. T.: The simulated sea ice thermal microwave emission at window and sounding frequencies, Tellus A 62, 333-344, 2010. (ice emissivity, MYI scattering)
- Tonboe, R. T., Nandan, V., et al.: Simulated geophysical noise in sea ice concentration estimates of open water and snow-covered sea ice, IEEE JSTARS 15, 1309-1326, 2021. (noise decomposition, atmosphere about 1/3 over ice)
- Lavergne, T., et al.: Version 2 of the EUMETSAT OSI SAF and ESA CCI sea-ice concentration climate data records, The Cryosphere 13, 49-78, 2019.
- Comiso, J. C., Cavalieri, D. J., Parkinson, C. L., Gloersen, P.: Passive microwave algorithms for sea ice concentration: a comparison of two techniques, Remote Sens. Environ. 60, 357-384, 1997. (multi-channel algorithms; also cited in Tellefsen for resolving ice-type ambiguity)
- Comiso, J. C., Zwally, H. J.: Correction for anomalous time dependent shifts in the brightness temperature from Nimbus 5 ESMR, NASA TM-82055, 1980. (calibration drift)
- Zwally, H. J., Comiso, J. C., Parkinson, C. L., Campbell, W. J., Carsey, F. D., Gloersen, P.: Antarctic sea ice 1973-1976: satellite passive microwave observations, NASA SP-459, 1983. (this file is in docs/literature)
- Parkinson, C. L., Comiso, J. C., Zwally, H. J., Cavalieri, D. J., Gloersen, P., Campbell, W. J.: Arctic sea ice 1973-1976: satellite passive-microwave observations, NASA SP-489, 1987. (ESMR noise 3 K, uncertainty equation)
- Parkinson, C. L., Comiso, J. C., Zwally, H. J.: Nimbus-5 ESMR polar gridded sea ice concentrations, NSIDC, 2004 (the NSIDC ESMR product to compare against).
- Svendsen, E., et al.: Norwegian Remote Sensing Experiment: Evaluation of the Nimbus 7 SMMR for sea ice research, J. Geophys. Res. 88, 2781-2791, 1983. (T_i = 0.4 T2m + 0.6 * 272)
- Hersbach, H. et al.: The ERA5 global reanalysis, QJRMS 146, 1999-2049, 2020; Bell, B. et al.: The ERA5 global reanalysis: preliminary extension to 1950, QJRMS 147, 4186-4227, 2021.
- Kongoli, C., et al., 2011 (dynamical tie points concept); Markus & Cavalieri 2009 (land spill-over); Veng, T.: Mapping of sea ice using NIMBUS 5 ESMR satellite data, Master thesis DTU Space, 2021 (swath edge noise).
- Kern, S.: Brief communication: Evaluation of the ESA CCI+ ESMR v1.1 SIC product, The Cryosphere 20, 527-534, 2026 (independent validation vs Landsat-1); Kern et al. 2016 (melt ponds).
- Ulaby, Moore & Fung is the standard textbook for emissivity/H-pol/V-pol theory; Gloersen is only cited through Comiso et al. 1997 and Parkinson et al. 1987 (no direct Gloersen paper in the sources).

NOT found in the sources (do not attribute): explicit numerical sensitivities dTB/dV, dTB/dL, dTB/dW from Kolbe/Tellefsen (only Eq. K10 for wind and UG Eq. 5 for V, L); a quantitative statement of the ERA5-ESMR time/space collocation error; the nominal count of Wentz equation numbers beyond those in the code comments.
