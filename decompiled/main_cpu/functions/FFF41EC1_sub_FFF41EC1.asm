; ============================================================================
; Function: sub_FFF41EC1
; Address:  0xFFF41EC1 - 0xFFF41ED8 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41818 (sub_FFF417CD) [Code_Near_Call]
; ============================================================================

sub_FFF41EC1:
  ; XREF IN: 0xFFF41818(Code_Near_Call)
  FFF41EC1  FB1289DA0000      mov.l   #byte_DA89, r1  ; XREF OUT: 0x0000DA89:byte_DA89
  FFF41EC7  6633              mov.l   #3, r3
  FFF41EC9  7542FF            mov.l   #-1, r2
  FFF41ECC  7F88              sstr.b
  FFF41ECE  FB428CDA0000      mov.l   #byte_DA8C, r4  ; XREF OUT: 0x0000DA8C:byte_DA8C
  FFF41ED4  F844FF            mov.b   #-1, [r4]
  FFF41ED7  02                rts
