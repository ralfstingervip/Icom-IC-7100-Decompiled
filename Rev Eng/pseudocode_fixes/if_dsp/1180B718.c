/* 0x1180B718-0x1180B802: void analog_agc_gain_compensation(float dac)
   0x1180B752-0x1180B760: SPLOOPD ii = 1, ILC = 11, so 11 + 4 = 15 passes of 8 bytes. A3 = write pointer.
   Wrong above: only the first store is shown. */
float *delay = (float *)0x118160C8;
if (*(int32_t *)0x1182D598 == -1) {         /* first call */
    for (i = 0; i < 30; i++)
        delay[i] = 0.0f;
    *(int32_t *)0x1182D598 = 0;
}

/* 0x1180B764-0x1180B7FA: C above is right here (no late reads). In short: */
int n = *(int32_t *)0x1182D598;
float old = delay[n];                       /* value of 30 calls ago */
delay[n] = dac;
*(int32_t *)0x1182D598 = (n + 1 < 30) ? n + 1 : 0;

float x = (old - 0.32f) * -10.3093f;        /* undoes dac = 0.32 - 1.94 * u: x = 20 * u */
if (x < 0.0f) x = 0.0f;
int k = (int)x;
if (k > 11) k = 11;
/* curve: copy of 0x118225A0 on the stack = { 0.45, 0.5106186, 0.6207837, 0.8277263, 1.12973, 1.450512,
   1.791499, 2.117058, 2.419846, 2.670319, 2.96939, 3.268761, 4.291585 } */
*(float *)0x1182D514 = powf(10.0f, curve[k] + (x - (float)k) * (curve[k + 1] - curve[k]));
