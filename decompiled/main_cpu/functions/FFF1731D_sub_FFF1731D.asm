; ============================================================================
; Function: sub_FFF1731D
; Address:  0xFFF1731D - 0xFFF1733D (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15837 (sub_FFF157F5) [Code_Near_Call]
; ============================================================================

sub_FFF1731D:
  ; XREF IN: 0xFFF15837(Code_Near_Call)
  FFF1731D  EF1F              mov.l   r1, r15
  FFF1731F  6601              mov.l   #0, r1
  FFF17321  5B33              movu.b  r3, r3
  FFF17323  2E15              bra.b   loc_FFF17338  ; XREF OUT: 0xFFF17338:loc_FFF17338
loc_FFF17325:
  ; XREF IN: 0xFFF1733A(Code_Near_Jump)
  FFF17325  5825              movu.b  [r2], r5
  FFF17327  FF24F1            add     r15, r1, r4
  FFF1732A  7555FF            cmp     #-1, r5
  FFF1732D  1D                bne.s   loc_FFF17332  ; XREF OUT: 0xFFF17332:loc_FFF17332
  FFF1732E  F84420            mov.b   #20h, [r4] ; ' '
  FFF17331  0B                bra.s   loc_FFF17334  ; XREF OUT: 0xFFF17334:loc_FFF17334
loc_FFF17332:
  ; XREF IN: 0xFFF1732D(Code_Near_Jump)
  FFF17332  C345              mov.b   r5, [r4]
loc_FFF17334:
  ; XREF IN: 0xFFF17331(Code_Near_Jump)
  FFF17334  6211              add     #1, r1
  FFF17336  6212              add     #1, r2
loc_FFF17338:
  ; XREF IN: 0xFFF17323(Code_Near_Jump)
  FFF17338  4731              cmp     r3, r1
  FFF1733A  29EB              blt.b   loc_FFF17325  ; XREF OUT: 0xFFF17325:loc_FFF17325
  FFF1733C  02                rts
