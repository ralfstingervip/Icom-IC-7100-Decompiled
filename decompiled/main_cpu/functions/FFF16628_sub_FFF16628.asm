; ============================================================================
; Function: sub_FFF16628
; Address:  0xFFF16628 - 0xFFF16635 (size=13 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1CDB9 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF2416A (sub_FFF2416A) [Code_Near_Call]
; ============================================================================

sub_FFF16628:
  ; XREF IN: 0xFFF1CDB9(Code_Near_Call), 0xFFF2416A(Code_Near_Call)
  FFF16628  6605              mov.l   #0, r5
  FFF1662A  FB42EC050000      mov.l   #byte_5EC, r4  ; XREF OUT: 0x000005EC:byte_5EC
  FFF16630  834D              mov.b   r5, 0Dh[r4]
  FFF16632  D345              mov.w   r5, [r4]
  FFF16634  02                rts
