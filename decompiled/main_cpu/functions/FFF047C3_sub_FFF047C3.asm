; ============================================================================
; Function: sub_FFF047C3
; Address:  0xFFF047C3 - 0xFFF047D4 (size=17 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF03727 (sub_FFF03691) [Code_Near_Call]
;   <- 0xFFF037B4 (sub_FFF03794) [Code_Near_Call]
; ============================================================================

sub_FFF047C3:
  ; XREF IN: 0xFFF03727(Code_Near_Call), 0xFFF037B4(Code_Near_Call)
  FFF047C3  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF047C9  6605              mov.l   #0, r5
  FFF047CB  81CD              mov.b   r5, 7[r4]
  FFF047CD  834D              mov.b   r5, 0Dh[r4]
  FFF047CF  81C1              mov.b   r1, 6[r4]
  FFF047D1  8242              mov.b   r2, 8[r4]
  FFF047D3  02                rts
