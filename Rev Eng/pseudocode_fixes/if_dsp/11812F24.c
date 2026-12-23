/* 0x1181300C-0x1181306C: C above is right here: the old-value read is only apparent. The load of
   0x1182DA88 at 0x11813040 (A4, McASP0 receive address) finishes in the delay slots of the call at
   0x11813044 and is its first argument. A4 is set again to 0x1181C5F0 (0x1181304C, 0x11813058) before
   0x11813064 computes A6 = 0x1181C5F0 + 0x60 = 0x1181C650. One argument is missing above: sub_118132B4
   and sub_11813134 take a seventh one in A10 (= 8, set at 0x1181302C and not changed between the calls): */
sub_118132B4(pMCASP0_DATA_RX, 0x1181C4F0, 0x1181C570, 0x1181C530, 0x1181C5B0, 8, 8);
sub_11813134(0x1181C5F0, 0x1181C6B0, 0x1181C650, 0x1181C710, pMCASP0_DATA_TX, 12, 8);
