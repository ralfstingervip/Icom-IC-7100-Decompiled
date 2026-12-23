/* 0x11800CE0-0x11800D30: C above is right here: the listed read (0x11800D08 / 0x11800D10) is no hazard,
   0x11800D0C is the last delay slot of the branch at 0x11800CFC, so 0x11800D10 is not executed after it.
   The release branch calculates the same new envelope twice, once for memory and once for B4.
   0x11800D50-0x11800D88: C above is right here: the two subtractions have opposite conditions (B0),
   only one is executed and both read the old gain. Clean form of the function: */
float v = in_gain * x;                          /* in_gain = 0x1182D8A4 */
float a = fabsf(v);
if (env < a)                                    /* env = 0x1182D8DC */
    env = env - (env - a) * 0.2f;               /* attack */
else
    env = env - (env - a) * 0.0003f;            /* release */

float level = env * gain;                       /* gain = 0x1182D8D8 */
if (level > 0.03394f)
    gain -= (level - 0.03394f) * gain * 0.3f;
else
    gain -= (level - 0.03394f) * gain * 0.015f; /* gain rises */
if (gain < 0.03394f) gain = 0.03394f;
if (gain > 1.0f)     gain = 1.0f;
return gain * v * 2.48662f;
