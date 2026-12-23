/* 0x11806304-0x11806310: C above is right here: the MPYSP at 0x11806304 (it multiplies by the old B4 = 10.0,
   not by the 8000.0 that follows) ends during the call at 0x1180630C, so SPDP at 0x11806310 reads the result
   of the division. In plain form: */
float f = float_div((float)((cmd >> 16) & 0xFF) * 10.0f, 8000.0f);    /* cycles per sample at 8 kHz */
if (fabs((double)f) >= 1e-6) {
    *(float *)0x1181625C = f;
    *(float *)0x11816270 = -0.1f;       /* envelope step */
    *(float *)0x1181626C = -1.0f;       /* envelope start */
} else {
    *(float *)0x11816270 = 0.1f;        /* fade out */
}
/* set before the division: *(float *)0x11816264 = (cmd & 0xFF00) ? 0.0625f : 0.0f (duration step),
   *(float *)0x11816268 = -1.0f (duration counter) */
