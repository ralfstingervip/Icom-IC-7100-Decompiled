; ============================================================================
; Function: sub_23EEB
; Address:  0x00023EEB - 0x00023F6F (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0x00024C81 (sub_24BF4) [Code_Near_Call]
; Callees (2):
;   -> 0x00023BA2 (sub_23BA2) [Code_Near_Call]
;   -> 0x00023CEF (sub_23CEF) [Code_Near_Call]
; ============================================================================

sub_23EEB:
  ; XREF IN: 0x00024C81(Code_Near_Call)
  00023EEB  5066              psh     T2
  00023EED  50D5              pshboth XAR5
  00023EEF  50F5              pshboth XAR7
  00023EF1  50E5              pshboth XAR6
  00023EF3  F79AFECD98        add     #-133h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00023EF8  EC81FE            amar    *AR4, XAR7
  00023EFB  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00023EFE  EC01CE            amar    *AR0, XAR4
  00023F01  EC61DE            amar    *AR3, XAR5
  00023F04  EBCD950130        mov     XAR1, dbl(*AR6(#130h))
  00023F09  EBCDA5012E        mov     XAR2, dbl(*AR6(#12Eh))
  00023F0E  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00023F11  EDCD9F012E        mov     dbl(*AR6(#12Eh)), XAR1
  00023F16  B40F0106          amar    *+AR0(#106h)
  00023F1A  EB0095            mov     XAR1, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00023F1D  EC01BE            amar    *AR0, XAR3
  00023F20  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00023F23  EB04D5            mov     XAR5, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023F26  EC0C9E            amar    ST0, XAR1  ; XREF OUT: 0x0000000C:dword_C
  00023F29  EB08F5            mov     XAR7, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023F2C  2346              || mov T0, T2
  00023F2E  B44F0126          amar    *+AR2(#126h)
  00023F32  08FC6D            call    sub_23BA2  ; XREF OUT: 0x00023BA2:sub_23BA2
  00023F35  3C04              mov     #0, T0
  00023F37  9EB6              xccpart T2 <= #0
  00023F39  043624            bcc     loc_23F60, T2 <= #0  ; XREF OUT: 0x00023F60:loc_23F60
  00023F3C  EB00D5            mov     XAR5, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00023F3F  EC00CE            amar    IER0, XAR4  ; XREF OUT: 0x00000000:MMR_IER0
  00023F42  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00023F45  EDCD8F0130        mov     dbl(*AR6(#130h)), XAR0
  00023F4A  EDCD9F012E        mov     dbl(*AR6(#12Eh)), XAR1
  00023F4F  EC0CBE            amar    ST0, XAR3  ; XREF OUT: 0x0000000C:dword_C
  00023F52  EB04F5            mov     XAR7, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023F55  B48F0126          amar    *+AR4(#126h)
  00023F59  B44F0106          amar    *+AR2(#106h)
  00023F5D  08FD8F            call    sub_23CEF  ; XREF OUT: 0x00023CEF:sub_23CEF
loc_23F60:
  ; XREF IN: 0x00023F39(Code_Near_Jump)
  00023F60  F79A013398        add     #133h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00023F65  50E4              popboth XAR6
  00023F67  50F4              popboth XAR7
  00023F69  50D4              popboth XAR5
  00023F6B  5062              pop     T2
  00023F6D  4804              ret
