/* 0x11814984-0x11814A5C: common end of atanf and atan2f (part of sub_11814934, not a function).
   No loop and no old-value read. C above is right here if its unknown inputs are read like this:
     param_1 = A4 = t      in_B0   = inverted     param_2 = B4 = pi/2 (1.5707964)
     param_4 = B6 = 1 bits of the sign of x (atan2f), 0 from atanf
     param_5 = A8 = sign bit of y (atan2f) or of x (atanf)
     in_A1 = 0 on every path that gets a result from here (for A1 = 1 atanf has already returned x or
             +-pi/2, these instructions only run in the delay slots of its return).
   Dropped blocks: 0x118148EC-0x11814930 (division) and 0x1181491C, 0x11814924 belong to the callers, see
   11814880.c (t = small / large) and 11814934.c (t = 1/x); 0x11814988 is simply the rest of this code. */
float z = t * t;
float p = z * (-0.3333293f + z * (0.19989301f + z * (-0.14175077f + z * (0.10521499f
        + z * (-0.07235669f + z * (0.03937088f + z * (-0.01394551f + z * 0.0023015821f)))))));
        /* the machine adds the separate powers of z, so rounding differs slightly */
float a = p * t + t;

float offset = inverted ? 1.5707964f : (x_sign ? 3.1415927f : 0.0f);
if (y_sign)
    offset = -offset;                       /* sets the sign bit, also of 0.0 */
return inverted ? offset - a : offset + a;
