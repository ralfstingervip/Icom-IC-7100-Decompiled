; ============================================================================
; Function: sub_10C58
; Address:  0x00010C58 - 0x00010C6A (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0x00011375 (sub_10CDC) [Code_Near_Call]
;   <- 0x00011418 (sub_10CDC) [Code_Near_Call]
;   <- 0x000114D4 (sub_10CDC) [Code_Near_Call]
; ============================================================================

sub_10C58:
  ; XREF IN: 0x00011375(Code_Near_Call), 0x00011418(Code_Near_Call), 0x000114D4(Code_Near_Call)
  00010C58  1601F9            mov     #1Fh, BRC0
  00010C5B  4A87              rptblocal loc_10C66  ; XREF OUT: 0x00010C66:loc_10C66
  00010C5D  3D04              || mov #0, T0
  00010C5F  2209              mov     AC0, AR1
  00010C61  180199            and     #1, AR1, AR1
  00010C64  2494              add     AR1, T0
loc_10C66:
  ; XREF IN: 0x00010C5B(Data_Informational)
  00010C66  5001              sftl    AC0, #-1
  00010C68  4804              ret
