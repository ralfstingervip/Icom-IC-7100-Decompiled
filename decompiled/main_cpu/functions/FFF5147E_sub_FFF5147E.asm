; ============================================================================
; Function: sub_FFF5147E
; Address:  0xFFF5147E - 0xFFF51487 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3B6CF (sub_FFF3B6A6) [Code_Near_Call]
;   <- 0xFFF3B8A9 (sub_FFF3B899) [Code_Near_Call]
; ============================================================================

sub_FFF5147E:
  ; XREF IN: 0xFFF3B6CF(Code_Near_Call), 0xFFF3B8A9(Code_Near_Call)
  FFF5147E  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51484  B849              movu.w  2[r4], r1
  FFF51486  02                rts
