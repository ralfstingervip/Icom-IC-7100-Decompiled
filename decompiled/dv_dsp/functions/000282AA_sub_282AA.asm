; ============================================================================
; Function: sub_282AA
; Address:  0x000282AA - 0x000282CB (size=33 bytes, chunks=1)
; Callers (9):
;   <- 0x00021013 (sub_20FDC) [Code_Near_Call]
;   <- 0x0002102B (sub_20FDC) [Code_Near_Call]
;   <- 0x00021528 (sub_213DB) [Code_Near_Call]
;   <- 0x000217D7 (sub_21602) [Code_Near_Call]
;   <- 0x0002460A (sub_245B8) [Code_Near_Call]
;   <- 0x000249AC (sub_24804) [Code_Near_Call]
;   <- 0x000249D8 (sub_24804) [Code_Near_Call]
;   <- 0x000274D9 (sub_27400) [Code_Near_Call]
;   <- 0x00027553 (sub_27400) [Code_Near_Call]
; Callees (2):
;   -> 0x0002816E (sub_2816E) [Code_Near_Call]
;   -> 0x0002828E (sub_2828E) [Code_Near_Call]
; ============================================================================

sub_282AA:
  ; XREF IN: 0x00021013(Code_Near_Call), 0x0002102B(Code_Near_Call), 0x00021528(Code_Near_Call), 0x000217D7(Code_Near_Call), 0x0002460A(Code_Near_Call), 0x000249AC(Code_Near_Call), 0x000249D8(Code_Near_Call), 0x000274D9(Code_Near_Call), ... (+1)
  000282AA  50D5              pshboth XAR5
  000282AC  909C              mov     XAR1, XAR4
  000282AE  908D              mov     XAR0, XAR5
  000282B0  90AB              mov     XAR2, XAR3
  000282B2  90C8              mov     XAR4, XAR0
  000282B4  08FEB5            call    sub_2816E  ; XREF OUT: 0x0002816E:sub_2816E
  000282B7  234A              || mov T0, AR2
  000282B9  90C9              mov     XAR4, XAR1
  000282BB  90D8              mov     XAR5, XAR0
  000282BD  08FFCC            call    sub_2828E  ; XREF OUT: 0x0002828E:sub_2828E
  000282C0  3D05              || mov #0, T1
  000282C2  D66194            add     *AR3, T0, AR1
  000282C5  C961              mov     AR1, *AR3
  000282C7  50D4              popboth XAR5
  000282C9  4804              ret
