; ============================================================================
; Function: sub_25A88
; Address:  0x00025A88 - 0x00025AB1 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0x00025BF3 (sub_25B96) [Code_Near_Call]
; ============================================================================

sub_25A88:
  ; XREF IN: 0x00025BF3(Code_Near_Call)
  00025A88  9089              mov     XAR0, XAR1
  00025A8A  4444              sfts    T0, #-1
  00025A8C  4214              sub     #1, T0
  00025A8E  524E              mov     T0, BRC0
  00025A90  ED0308            mov     dbl(*AR0+), AC0
  00025A93  EE0110            add     dual(*AR0), AC0, AC1
  00025A96  EE0322            sub     dual(*AR0+), AC0, AC2
  00025A99  5E80              nop_16
  00025A9B  21                || nop
  00025A9C  4A89              rptblocal loc_25AA9  ; XREF OUT: 0x00025AA9:loc_25AA9
  00025A9E  5F80              || nop_16
  00025AA0  ED0308            mov     dbl(*AR0+), AC0
  00025AA3  8E009EEB1018      add     dual(*AR0), AC0, AC1
loc_25AA9:
  ; XREF IN: 0x00025A9C(Data_Informational)
  00025AA9  8E049E            sub     dual(*AR0+), AC0, AC2
  00025AAC  EB2228            || mov AC2, dbl(*AR1+)
  00025AAF  4804              ret
