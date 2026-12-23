; ============================================================================
; Function: sub_FFF45760
; Address:  0xFFF45760 - 0xFFF4577C (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF45702 (isr_vec_161) [Code_Near_Call]
; ============================================================================

sub_FFF45760:
  ; XREF IN: 0xFFF45702(Code_Near_Call)
  FFF45760  FB12A5370000      mov.l   #byte_37A5, r1  ; XREF OUT: 0x000037A5:byte_37A5
  FFF45766  FB2278370000      mov.l   #byte_3778, r2  ; XREF OUT: 0x00003778:byte_3778
  FFF4576C  75432D            mov.l   #2Dh, r3 ; '-'
  FFF4576F  7F8F              smovf
  FFF45771  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45777  F9446601          mov.b   #1, 66h[r4]
  FFF4577B  02                rts
