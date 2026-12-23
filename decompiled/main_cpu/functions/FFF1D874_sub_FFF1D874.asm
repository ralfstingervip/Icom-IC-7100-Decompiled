; ============================================================================
; Function: sub_FFF1D874
; Address:  0xFFF1D874 - 0xFFF1D881 (size=13 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   <- 0xFFF1DA6F (sub_FFF1D8CA) [Code_Near_Call]
;   <- 0xFFF1DEAF (sub_FFF1DE4F) [Code_Near_Call]
;   <- 0xFFF1EB9D (sub_FFF1E125) [Code_Near_Call]
; ============================================================================

sub_FFF1D874:
  ; XREF IN: 0xFFF1D881(Code_Near_Call), 0xFFF1DA6F(Code_Near_Call), 0xFFF1DEAF(Code_Near_Call), 0xFFF1EB9D(Code_Near_Call)
  FFF1D874  6605              mov.l   #0, r5
  FFF1D876  FB420BAB0000      mov.l   #byte_AB0B, r4  ; XREF OUT: 0x0000AB0B:byte_AB0B
  FFF1D87C  D345              mov.w   r5, [r4]
  FFF1D87E  80C5              mov.b   r5, 2[r4]
  FFF1D880  02                rts
