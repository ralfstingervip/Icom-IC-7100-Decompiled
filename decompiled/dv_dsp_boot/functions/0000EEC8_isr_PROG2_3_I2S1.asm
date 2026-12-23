; ============================================================================
; Function: isr_PROG2_3_I2S1
; Address:  0x0000EEC8 - 0x0000EFDE (size=278 bytes, chunks=1)
; ============================================================================

isr_PROG2_3_I2S1:
  0000EEC8  F406F91F98        and     #0F91Fh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000EECD  F506410098        or      #4100h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000EED2  46F5              bset    ARMS
  0000EED4  4604              bclr    AR0LC
  0000EED6  4614              bclr    AR1LC
  0000EED8  4624              bclr    AR2LC
  0000EEDA  4634              bclr    AR3LC
  0000EEDC  4644              bclr    AR4LC
  0000EEDE  4654              bclr    AR5LC
  0000EEE0  4664              bclr    AR6LC
  0000EEE2  4674              bclr    AR7LC
  0000EEE4  4684              bclr    CDPLC
  0000EEE6  B50898            psh     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0000EEE9  5007              psh     dbl(AC0)
  0000EEEB  B51498            psh     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  0000EEEE  5017              psh     dbl(AC1)
  0000EEF0  B51A98            psh     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  0000EEF3  5095              pshboth XAR1
  0000EEF5  50A5              pshboth XAR2
  0000EEF7  50B5              pshboth XAR3
  0000EEF9  50C5              pshboth XAR4
  0000EEFB  AA513518          mov     port(#3518h), AR2
  0000EEFF  E651053518        mov     #5, port(#3518h)
  0000EF04  A9511C15          mov     port(#1C15h), AR1
  0000EF08  EC0090            bset    @0, AR1
  0000EF0B  C9511C15          mov     AR1, port(#1C15h)
  0000EF0F  EC04A8            btst    @2, AR2, TC1
  0000EF12  047455            bcc     loc_EF6A, !TC1  ; XREF OUT: 0x0000EF6A:loc_EF6A
  0000EF15  A951353C          mov     port(#353Ch), AR1
  0000EF19  18FFC9            and     #0FFh, AR1, AR4
  0000EF1C  A931002800        mov     *(#word_5000), AR1  ; XREF OUT: 0x00005000:word_5000
  0000EF21  7A00000A          mov     #0 << #16, AC0
  0000EF25  7DFFFF19          and     #0FFFFh, AR1, AC1
  0000EF29  7E280400          or      #2804h, AC0, AC0
  0000EF2D  2410              add     AC1, AC0
  0000EF2F  900B              mov     AC0, XAR3
  0000EF31  4656              bclr    SATA
  0000EF33  4019              add     #1, AR1
  0000EF35  7D01FF99          and     #1FFh, AR1, AR1
  0000EF39  CC61              mov     AR4, *AR3
  0000EF3B  C931002800        mov     AR1, *(#word_5000)  ; XREF OUT: 0x00005000:word_5000
  0000EF40  F0310001002B04    cmp     *(#word_5608) == #1, TC1  ; XREF OUT: 0x00005608:word_5608
  0000EF47  047420            bcc     loc_EF6A, !TC1  ; XREF OUT: 0x0000EF6A:loc_EF6A
  0000EF4A  F731FFFF002B05    add     #-1, *(#word_560A)  ; XREF OUT: 0x0000560A:word_560A
  0000EF51  A931002B05        mov     *(#word_560A), AR1  ; XREF OUT: 0x0000560A:word_560A
  0000EF56  041911            bcc     loc_EF6A, AR1 != #0  ; XREF OUT: 0x0000EF6A:loc_EF6A
  0000EF59  E63100002B04      mov     #0, *(#word_5608)  ; XREF OUT: 0x00005608:word_5608
  0000EF5F  A9511C0A          mov     port(#1C0Ah), AR1
  0000EF63  EC1E92            bclr    @0Fh, AR1
  0000EF66  C9511C0A          mov     AR1, port(#1C0Ah)
loc_EF6A:
  ; XREF IN: 0x0000EF12(Code_Near_Jump), 0x0000EF47(Code_Near_Jump), 0x0000EF56(Code_Near_Jump)
  0000EF6A  EC00A8            btst    @0, AR2, TC1
  0000EF6D  047451            bcc     loc_EFC1, !TC1  ; XREF OUT: 0x0000EFC1:loc_EFC1
  0000EF70  F0310001002B06    cmp     *(#word_560C) == #1, TC1  ; XREF OUT: 0x0000560C:word_560C
  0000EF77  04743F            bcc     loc_EFB9, !TC1  ; XREF OUT: 0x0000EFB9:loc_EFB9
  0000EF7A  AA31002803        mov     *(#word_5006), AR2  ; XREF OUT: 0x00005006:word_5006
  0000EF7F  A931002802        mov     *(#word_5004), AR1  ; XREF OUT: 0x00005004:word_5004
  0000EF84  129CA4            cmpu    AR1 != AR2, TC1
  0000EF87  21                || nop
  0000EF88  9674              xcc     !TC1
  0000EF8A  E63100002B06      mov     #0, *(#word_560C)  ; XREF OUT: 0x0000560C:word_560C
  0000EF90  7600FF98          mov     #0FFh, AR1
  0000EF94  9EF4              xccpart !TC1
  0000EF96  047424            bcc     loc_EFBD, !TC1  ; XREF OUT: 0x0000EFBD:loc_EFBD
  0000EF99  7A00000A          mov     #0 << #16, AC0
  0000EF9D  7DFFFF1A          and     #0FFFFh, AR2, AC1
  0000EFA1  7E2A0400          or      #2A04h, AC0, AC0
  0000EFA5  2410              add     AC1, AC0
  0000EFA7  900B              mov     AC0, XAR3
  0000EFA9  4656              bclr    SATA
  0000EFAB  401A              add     #1, AR2
  0000EFAD  A961              mov     *AR3, AR1
  0000EFAF  19FFAA            || and #0FFh, AR2, AR2
  0000EFB2  CA31002803        mov     AR2, *(#word_5006)  ; XREF OUT: 0x00005006:word_5006
  0000EFB7  4A04              b       loc_EFBD  ; XREF OUT: 0x0000EFBD:loc_EFBD
loc_EFB9:
  ; XREF IN: 0x0000EF77(Code_Near_Jump)
  0000EFB9  7600FF98          mov     #0FFh, AR1
loc_EFBD:
  ; XREF IN: 0x0000EF96(Code_Near_Jump), 0x0000EFB7(Code_Near_Jump)
  0000EFBD  C9513538          mov     AR1, port(#3538h)
loc_EFC1:
  ; XREF IN: 0x0000EF6D(Code_Near_Jump)
  0000EFC1  50C4              popboth XAR4
  0000EFC3  50B4              popboth XAR3
  0000EFC5  50A4              popboth XAR2
  0000EFC7  5094              popboth XAR1
  0000EFC9  BB1A98            pop     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  0000EFCC  5013              pop     dbl(AC1)
  0000EFCE  BB1498            pop     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  0000EFD1  5003              pop     dbl(AC0)
  0000EFD3  BB0898            pop     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0000EFD6  20                nop
  0000EFD7  20                nop
  0000EFD8  20                nop
  0000EFD9  20                nop
  0000EFDA  20                nop
  0000EFDB  20                nop
  0000EFDC  4805              reti
