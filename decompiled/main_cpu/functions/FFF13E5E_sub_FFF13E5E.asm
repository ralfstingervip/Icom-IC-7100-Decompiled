; ============================================================================
; Function: sub_FFF13E5E
; Address:  0xFFF13E5E - 0xFFF13E6E (size=16 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF678B3 (sub_FFF6782F) [Code_Near_Call]
;   <- 0xFFF6796A (sub_FFF67918) [Code_Near_Call]
;   <- 0xFFF681B6 (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF6822E (sub_FFF6822C) [Code_Near_Call]
;   <- 0xFFF682D0 (sub_FFF6822C) [Code_Near_Call]
; ============================================================================

sub_FFF13E5E:
  ; XREF IN: 0xFFF678B3(Code_Near_Call), 0xFFF6796A(Code_Near_Call), 0xFFF681B6(Code_Near_Call), 0xFFF6822E(Code_Near_Call), 0xFFF682D0(Code_Near_Call)
  FFF13E5E  FB32B6CB0107      mov.l   #701CBB6h, r3
  FFF13E64  5C34              movu.w  [r3], r4
  FFF13E66  06C53401          cmp     2[r3].uw, r4
  FFF13E6A  FCDB11            scne.l  r1
  FFF13E6D  02                rts
