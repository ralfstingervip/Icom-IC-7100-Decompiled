; ============================================================================
; Function: sub_FFF3CE51
; Address:  0xFFF3CE51 - 0xFFF3CE6C (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB7E (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF3CE51:
  ; XREF IN: 0xFFF1BB7E(Code_Near_Call)
  FFF3CE51  6605              mov.l   #0, r5
  FFF3CE53  FB42C9C20000      mov.l   #byte_C2C9, r4  ; XREF OUT: 0x0000C2C9:byte_C2C9
  FFF3CE59  C74556            mov.b   r5, 56h[r4]
  FFF3CE5C  C345              mov.b   r5, [r4]
  FFF3CE5E  C7457B            mov.b   r5, 7Bh[r4]
  FFF3CE61  C7457C            mov.b   r5, 7Ch[r4]
  FFF3CE64  D74545            mov.w   r5, 8Ah[r4]
  FFF3CE67  CB455501          mov.b   r5, 155h[r4]
  FFF3CE6B  02                rts
