; ============================================================================
; Function: sub_26916
; Address:  0x00026916 - 0x000269B9 (size=163 bytes, chunks=1)
; Callers (1):
;   <- 0x000269EF (sub_269B9) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x00026766 (sub_26766) [Code_Near_Call]
;   -> 0x0002682F (sub_2682F) [Code_Near_Call]
; ============================================================================

sub_26916:
  ; XREF IN: 0x000269EF(Code_Near_Call)
  00026916  3876              psh     T3, T2
  00026918  50D5              pshboth XAR5
  0002691A  50F5              pshboth XAR7
  0002691C  76001258          mov     #12h, T1
  00026920  EC01DE            amar    *AR0, XAR5
  00026923  4EE9              aadd    #-17h, SP
  00026925  EC41FE            amar    *AR2, XAR7
  00026928  EC0A8E            amar    @MMR_ST3_55+2, XAR0  ; XREF OUT: 0x0000000A
  0002692B  EB0495            mov     XAR1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002692E  E60800            mov     #0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026931  2346              || mov T0, T2
  00026933  EB00D5            mov     XAR5, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026936  3D04              || mov #0, T0
  00026938  E6FD00            mov     #0, *AR7(short(#6))
  0002693B  E6FF00            mov     #0, *AR7(short(#7))
  0002693E  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00026942  EC0ABE            amar    @MMR_ST3_55+2, XAR3  ; XREF OUT: 0x0000000A
  00026945  EC08AE            amar    ST3_55, XAR2  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026948  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002694B  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002694E  ECE1CE            amar    *AR7, XAR4
  00026951  2364              || mov T2, T0
  00026953  08FE10            call    sub_26766  ; XREF OUT: 0x00026766:sub_26766
  00026956  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00026959  90D1              mov     XAR5, AC1
  0002695B  90B0              mov     XAR3, AC0
  0002695D  76003098          mov     #30h, AR1
  00026961  2710              || sub AC1, AC0
  00026963  220B              mov     AC0, AR3
  00026965  12B890            cmp     AR3 >= AR1, TC1
  00026968  046437            bcc     loc_269A2, TC1  ; XREF OUT: 0x000269A2:loc_269A2
  0002696B  26B9              sub     AR3, AR1
  0002696D  7C000176          sub     #1, T2, T3
  00026971  04391C            bcc     loc_26990, AR1 <= #0  ; XREF OUT: 0x00026990:loc_26990
  00026974  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00026977  90B0              mov     XAR3, AC0
  00026979  76002FC8          mov     #2Fh, AR4
  0002697D  2710              || sub AC1, AC0
  0002697F  260C              sub     AC0, AR4
  00026981  52CE              mov     AR4, BRC0
  00026983  ED04AF            mov     dbl(ST0_55), XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026986  4A84              rptblocal loc_2698E  ; XREF OUT: 0x0002698E:loc_2698E
  00026988  3575              || neg T3, T1
  0002698A  A043              mov     *AR2+, AC0
  0002698C  5C05              sfts    AC0, T1
loc_2698E:
  ; XREF IN: 0x00026986(Data_Informational)
  0002698E  C063              mov     AC0, *AR3+
loc_26990:
  ; XREF IN: 0x00026971(Code_Near_Jump)
  00026990  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00026993  8E00BB10B590      mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026999  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002699C  8E04BB10B590      mov     XAR3, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
loc_269A2:
  ; XREF IN: 0x00026968(Code_Near_Jump)
  000269A2  A408              mov     ST3_55, T0  ; XREF OUT: 0x00000008:MMR_ST3_55
  000269A4  EC0A9E            amar    @MMR_ST3_55+2, XAR1  ; XREF OUT: 0x0000000A
  000269A7  ECE18E            amar    *AR7, XAR0
  000269AA  2365              || mov T2, T1
  000269AC  08FE80            call    sub_2682F  ; XREF OUT: 0x0002682F:sub_2682F
  000269AF  4E17              aadd    #17h, SP
  000269B1  50F4              popboth XAR7
  000269B3  50D4              popboth XAR5
  000269B5  3A76              pop     T3, T2
  000269B7  4804              ret
