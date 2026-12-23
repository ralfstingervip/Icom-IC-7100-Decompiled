; ============================================================================
; Function: sub_FFF4F744
; Address:  0xFFF4F744 - 0xFFF4F76A (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF53694 (sub_FFF53676) [Code_Near_Call]
;   <- 0xFFF53792 (sub_FFF53762) [Code_Near_Call]
; ============================================================================

sub_FFF4F744:
  ; XREF IN: 0xFFF53694(Code_Near_Call), 0xFFF53792(Code_Near_Call)
  FFF4F744  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F74A  F056              bset    #6, [r5].b
  FFF4F74C  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F752  F056              bset    #6, [r5].b
  FFF4F754  FB42403E0000      mov.l   #byte_3E40, r4  ; XREF OUT: 0x00003E40:byte_3E40
  FFF4F75A  EF12              mov.l   r1, r2
  FFF4F75C  F84400            mov.b   #0, [r4]
  FFF4F75F  FB12A5E80000      mov.l   #byte_E8A5, r1  ; XREF OUT: 0x0000E8A5:byte_E8A5
  FFF4F765  6683              mov.l   #8, r3
  FFF4F767  7F8F              smovf
  FFF4F769  02                rts
