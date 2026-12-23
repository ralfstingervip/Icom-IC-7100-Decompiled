; ============================================================================
; Function: sub_2A24D
; Address:  0x0002A24D - 0x0002A2B8 (size=107 bytes, chunks=1)
; Callers (2):
;   <- 0x00023ABF (sub_23A2B) [Code_Near_Call]
;   <- 0x00023D25 (sub_23CEF) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002821D (sub_2821D) [Code_Near_Call]
;   -> 0x0002A1F8 (sub_2A1F8) [Code_Near_Call]
; ============================================================================

sub_2A24D:
  ; XREF IN: 0x00023ABF(Code_Near_Call), 0x00023D25(Code_Near_Call)
  0002A24D  3867              psh     T2, T3
  0002A24F  50D5              pshboth XAR5
  0002A251  50F5              pshboth XAR7
  0002A253  50E5              pshboth XAR6
  0002A255  F79AFEF898        add     #-108h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002A25A  904E              mov     XSP, XAR6
  0002A25C  EC41DE            amar    *AR2, XAR5
  0002A25F  EC81FE            amar    *AR4, XAR7
  0002A262  2356              || mov T1, T2
  0002A264  EB0885            mov     XAR0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002A267  E60C00            mov     #0, ST0  ; XREF OUT: 0x0000000C:dword_C
  0002A26A  2347              || mov T0, T3
  0002A26C  CB0E              mov     AR3, ST1  ; XREF OUT: 0x0000000E
  0002A26E  2364              || mov T2, T0
  0002A270  EC108E            amar    AC0L, XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  0002A273  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  0002A277  EC109E            amar    AC0L, XAR1  ; XREF OUT: 0x00000010:MMR_AC0L
  0002A27A  EC0CAE            amar    ST0, XAR2  ; XREF OUT: 0x0000000C:dword_C
  0002A27D  2264              mov     T2, T0
  0002A27F  EC108E            amar    AC0L, XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  0002A282  6C02821D          call    sub_2821D  ; XREF OUT: 0x0002821D:sub_2821D
  0002A286  A9CD010F          mov     *AR6(#10Fh), AR1
  0002A28A  C906              mov     AR1, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002A28C  A9CD010E          mov     *AR6(#10Eh), AR1
  0002A290  EB00F5            mov     XAR7, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002A293  ECA1AE            amar    *AR5, XAR2
  0002A296  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002A298  AC0E              mov     ST1, AR4  ; XREF OUT: 0x0000000E
  0002A29A  ED088F            mov     dbl(ST3_55), XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002A29D  A40C              mov     ST0, T0  ; XREF OUT: 0x0000000C:dword_C
  0002A29F  2375              || mov T3, T1
  0002A2A1  226B              mov     T2, AR3
  0002A2A3  EC109E            amar    AC0L, XAR1  ; XREF OUT: 0x00000010:MMR_AC0L
  0002A2A6  08FF4F            call    sub_2A1F8  ; XREF OUT: 0x0002A1F8:sub_2A1F8
  0002A2A9  F79A010898        add     #108h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002A2AE  50E4              popboth XAR6
  0002A2B0  50F4              popboth XAR7
  0002A2B2  50D4              popboth XAR5
  0002A2B4  3A67              pop     T2, T3
  0002A2B6  4804              ret
