; ============================================================================
; Function: sub_FFF436EB
; Address:  0xFFF436EB - 0xFFF436F6 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2529E (sub_FFF25296) [Code_Near_Call]
; ============================================================================

sub_FFF436EB:
  ; XREF IN: 0xFFF2529E(Code_Near_Call)
  FFF436EB  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF436F1  5A41B305          movu.b  5B3h[r4], r1
  FFF436F5  02                rts
