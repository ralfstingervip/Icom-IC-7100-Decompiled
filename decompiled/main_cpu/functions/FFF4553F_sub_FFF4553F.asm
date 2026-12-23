; ============================================================================
; Function: sub_FFF4553F
; Address:  0xFFF4553F - 0xFFF4555A (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7C8 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF4553F:
  ; XREF IN: 0xFFF1B7C8(Code_Near_Call)
  FFF4553F  FB5E09C008        mov.l   #byte_8C009, r5  ; XREF OUT: 0x0008C009:byte_8C009
  FFF45544  F05B              bclr    #3, [r5].b
  FFF45546  6605              mov.l   #0, r5
  FFF45548  FB42CFDB0000      mov.l   #byte_DBCF, r4  ; XREF OUT: 0x0000DBCF:byte_DBCF
  FFF4554E  C345              mov.b   r5, [r4]
  FFF45550  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45556  C74566            mov.b   r5, 66h[r4]
  FFF45559  02                rts
