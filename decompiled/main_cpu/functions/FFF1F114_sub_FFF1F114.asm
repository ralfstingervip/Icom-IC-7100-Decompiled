; ============================================================================
; Function: sub_FFF1F114
; Address:  0xFFF1F114 - 0xFFF1F125 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF08873 (sub_FFF08865) [Code_Near_Call]
;   <- 0xFFF1F1C3 (sub_FFF1F1B1) [Code_Near_Call]
; ============================================================================

sub_FFF1F114:
  ; XREF IN: 0xFFF08873(Code_Near_Call), 0xFFF1F1C3(Code_Near_Call)
  FFF1F114  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F11A  81D1              mov.b   r1, 6[r5]
  FFF1F11C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F122  F054              bset    #4, [r5].b
  FFF1F124  02                rts
