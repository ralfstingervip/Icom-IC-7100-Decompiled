; ============================================================================
; Function: sub_FFF0589D
; Address:  0xFFF0589D - 0xFFF058BA (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05A19 (sub_FFF05910) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF06ECA (sub_FFF06ECA) [Code_Near_Call]
; ============================================================================

sub_FFF0589D:
  ; XREF IN: 0xFFF05A19(Code_Near_Call)
  FFF0589D  FB5284020000      mov.l   #byte_284, r5  ; XREF OUT: 0x00000284:byte_284
  FFF058A3  B0D4              movu.b  2[r5], r4
  FFF058A5  F85400            mov.b   #0, [r5]
  FFF058A8  6104              cmp     #0, r4
  FFF058AA  1D                bne.s   loc_FFF058AF  ; XREF OUT: 0xFFF058AF:loc_FFF058AF
  FFF058AB  051F1600          bsr.a   sub_FFF06ECA  ; XREF OUT: 0xFFF06ECA:sub_FFF06ECA
loc_FFF058AF:
  ; XREF IN: 0xFFF058AA(Code_Near_Jump)
  FFF058AF  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF058B5  F054              bset    #4, [r5].b
  FFF058B7  F056              bset    #6, [r5].b
  FFF058B9  02                rts
