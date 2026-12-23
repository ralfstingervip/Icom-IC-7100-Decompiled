; ============================================================================
; Function: sub_FFF4326B
; Address:  0xFFF4326B - 0xFFF43283 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC51 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF4326B:
  ; XREF IN: 0xFFF1BC51(Code_Near_Call)
  FFF4326B  FB32ECB10000      mov.l   #byte_B1EC, r3  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF43271  FB425BCCF9FF      mov.l   #unk_FFF9CC5B, r4  ; XREF OUT: 0xFFF9CC5B:unk_FFF9CC5B
  FFF43277  D043              mov.w   [r4], [r3]
  FFF43279  FB426ADB0000      mov.l   #byte_DB6A, r4  ; XREF OUT: 0x0000DB6A:byte_DB6A
  FFF4327F  F84401            mov.b   #1, [r4]
  FFF43282  02                rts
