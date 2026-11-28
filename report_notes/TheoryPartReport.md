## 2 Theory

Although we dont change things about the satallite or the data we use it is still important to understand how it was collected and how the satallite works. this is covered in this section.

## 2.1 Microwave emission of ocean, sea ice and atmosphere

Die grundlage für unsere Obervations is the rayleigh-jeans law. Tb= e\*Tphys  at microwave frequencies. Basically everything emmits radiowaves and from these microwaves we can measure TB a suface temperature of a area. 

the general equation to measure the surface temerature is : atmospheric upwelling + τ·\[surface emission ε T_0 + reflected sky (1 − ε) T_sky\]

in 2.4 we look at the full model verison of this equation (Kolbe Eq. 12)

With our analysis we want to look at water and Ice. 

Open water has a high permittivity so the Fresnel emissivity is low. It is especially lo in the H-pol and falls with θ (no Brewster angle in H-pol; Ulaby et al. 1986)(i dont understand this lol)

Since its electromagnetic microwaves they move through the air without any problems. 

## 2.2 Nimbus 5 ESMR

The Nimbus 5 is a Satallite which was launced in Dec 1972. It collected data from 11. Dec 1972 until the 16. may 1977 with gaps. It is the ealiest satellite to use passive-microwave to estimate SIC. (1978) (Kolbe p. 1248).

the instruments the Satalllite uses is a phased array antenna 83.3 × 85.5 cm, which scans electically. its operated at 19.35 GHz and is horizontally ploarized. Tit scans cross-track in 78 positions at a +- 50° scan angle. it scans every 4s and no beam at nadir with the next closest beeing at +-0.76°. So the exact incidende angle is 0.76 -63.9°.  the footprint is about 25x25km at nadir and up to around 160x45km at the edge of the swath. The sattellites orbit is in 1112km  and the inclination is 81°, the swath is about 3100 km wide. It is designed not to have a pole hole in the data. 

The noise of the delta T is about 1.5k by design. (i dont understand this lol)

The calibration process of the Nimbus 5 is a two point calibraion against a cold sky horn and a warm load. Seccond step is then to account for the antennas ohmic losses itself based of pre-launch measurements form the lab. with this correction the noise should be kept to 1.1-1.2 K. 

This is standard practice. 

But the problem with Nimbus was that the antenna changed strongly at the high angle beams. the problem was a cross polarised grating lobe. at the near-nadir were no effects. To correct the data per beam position nasa had to correct the step 2 of the calibration. they did this with a empirical calibration per beam and fitted a liine for each of the 78 positions over ocean dataT_B(I) = A₀(I) + A₁(I)·T_in(I).. this brought the problem that with this correction lobe effect, antenna loss and the physical angle dependence are all removed in one step. They can not be seperated again. 

One additional problem of nimbus is the drift over time. The data of Nimbus jumps over time. These jumps are too big to be physical so nasa rescaled the maps monthly so that open ocean is fixed at 135KT_B = a + b·T_B′..

with nimbus beeing the first of its kind there were of course some problems with the data. These problems are well known today. For example the hot-load had an anomaly with gaps in mar-may and aug 1973 and a calibration jump aferwards. It hit saturation after orbig 1062 in feb 1973 which is why our data ends there. and of course the noisy edge positons at which we look in sec …)

Very important is also to say that Nimbus is a single channel radiometer with only one TB per footprint. There is no other frequency or polarisaiton to seperate ice from weather which is a big downside in comparison to modern radiometer satallites. 

## 2.3 Sea ice concentration from one channel

We want to use the Surface temperature Tb to estimate the SIC. But with the value Tb we really see a mixed value and not only SIC. Usually a footprint 25-160 km contains water and ice. So Tb really is the area weighted mix of both very different signatures at 19GHz.  T_B = c · T_ice + (1 − c) · T_water

to get SIC from that we have to solve the mixing equation for c while twater tice are the tiepoints. Tiepoints are typical TB for 0/100% SIC. Typical values are about water ≈ 130–150 K, for water and … FYI 235–240 K, MYI 215–220 K

**Eq. 2.y (Kolbe Eq. 16):** c = (T_B − T_p,water) / (T_p,ice − T_p,water). 

These tiepoints are not fixed values because of all the dynamic values that affect them. We therefore take them per 