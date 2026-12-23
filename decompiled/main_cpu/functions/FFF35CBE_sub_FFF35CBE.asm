; ============================================================================
; Function: sub_FFF35CBE
; Address:  0xFFF35CBE - 0xFFF35CCF (size=17 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1CC96 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF1CCF6 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF291C8 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF5C7B5 (sub_FFF5C7B3) [Code_Near_Call]
; ============================================================================

sub_FFF35CBE:
  ; XREF IN: 0xFFF1CC96(Code_Near_Call), 0xFFF1CCF6(Code_Near_Call), 0xFFF291C8(Code_Near_Call), 0xFFF5C7B5(Code_Near_Call)
  FFF35CBE  FB42B0350100      mov.l   #byte_135B0, r4  ; XREF OUT: 0x000135B0:byte_135B0
  FFF35CC4  DF11              mov.w   r1, r1
  FFF35CC6  FEC145            movu.b  [r1, r4], r5
  FFF35CC9  6125              cmp     #2, r5
  FFF35CCB  FCDB10            sceq.l  r1
  FFF35CCE  02                rts
