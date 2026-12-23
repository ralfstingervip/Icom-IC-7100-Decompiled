; ============================================================================
; Function: sub_FFF2148C
; Address:  0xFFF2148C - 0xFFF2149F (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF087F0 (sub_FFF087C3) [Code_Near_Call]
;   <- 0xFFF215B2 (sub_FFF21546) [Code_Near_Call]
; ============================================================================

sub_FFF2148C:
  ; XREF IN: 0xFFF087F0(Code_Near_Call), 0xFFF215B2(Code_Near_Call)
  FFF2148C  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21492  8259              mov.b   r1, 9[r5]
  FFF21494  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2149A  F056              bset    #6, [r5].b
  FFF2149C  F054              bset    #4, [r5].b
  FFF2149E  02                rts
