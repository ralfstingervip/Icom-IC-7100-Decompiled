; ============================================================================
; Function: sub_277BF
; Address:  0x000277BF - 0x000277D8 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0x00026C39 (sub_26BD1) [Code_Near_Call]
;   <- 0x00029C0A (sub_29BCB) [Code_Near_Call]
; ============================================================================

sub_277BF:
  ; XREF IN: 0x00026C39(Code_Near_Call), 0x00029C0A(Code_Near_Call)
  000277BF  EC31BE80B707      amar    *(#80B707h), XAR3  ; XREF OUT: 0x01016E0E
  000277C5  160039            mov     #3, BRC0
  000277C8  A06B              mov     *AR3(T0), AC0
  000277CA  4B88              || rptblocal loc_277D4  ; XREF OUT: 0x000277D4:loc_277D4
  000277CC  180F90            and     #0Fh, AC0, AR1
  000277CF  10053C            sfts    AC0, #-4
  000277D2  4129              || add #2, AR1
loc_277D4:
  ; XREF IN: 0x000277CA(Data_Informational)
  000277D4  C903              mov     AR1, *AR0+
  000277D6  4804              ret
