; ============================================================================
; Function: sub_28311
; Address:  0x00028311 - 0x00028327 (size=22 bytes, chunks=1)
; Callers (5):
;   <- 0x00022840 (sub_223F0) [Code_Near_Call]
;   <- 0x000246FD (sub_24674) [Code_Near_Call]
;   <- 0x00026077 (sub_26048) [Code_Near_Call]
;   <- 0x00027EAF (sub_27D85) [Code_Near_Call]
;   <- 0x00027EC5 (sub_27D85) [Code_Near_Call]
; ============================================================================

sub_28311:
  ; XREF IN: 0x00022840(Code_Near_Call), 0x000246FD(Code_Near_Call), 0x00026077(Code_Near_Call), 0x00027EAF(Code_Near_Call), 0x00027EC5(Code_Near_Call)
  00028311  043411            bcc     locret_28325, T0 <= #0  ; XREF OUT: 0x00028325:locret_28325
  00028314  26A5              sub     AR2, T1
  00028316  7C0001A4          sub     #1, T0, AR2
  0002831A  52AC              mov     AR2, CSR
  0002831C  B123              mov     *AR1+ << #16, AC1
  0002831E  4900              || rpt CSR
  00028320  8B24              mov     *AR1+ << #16, AC1
  00028322  11E758            || mov hi(AC1 << T1), *AR0+
locret_28325:
  ; XREF IN: 0x00028311(Code_Near_Jump)
  00028325  4804              ret
