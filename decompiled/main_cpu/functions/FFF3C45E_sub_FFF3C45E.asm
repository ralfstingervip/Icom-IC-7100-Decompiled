; ============================================================================
; Function: sub_FFF3C45E
; Address:  0xFFF3C45E - 0xFFF3C492 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3A0A8 (sub_FFF39FB2) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF3C45E:
  ; XREF IN: 0xFFF3A0A8(Code_Near_Call)
  FFF3C45E  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C464  B93D              movu.w  0Ah[r3], r5
  FFF3C466  6195              cmp     #9, r5
  FFF3C468  2029              beq.b   loc_FFF3C491  ; XREF OUT: 0xFFF3C491:loc_FFF3C491
  FFF3C46A  5B11              movu.b  r1, r1
  FFF3C46C  6101              cmp     #0, r1
  FFF3C46E  2023              beq.b   loc_FFF3C491  ; XREF OUT: 0xFFF3C491:loc_FFF3C491
  FFF3C470  053586FF          bsr.a   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF3C474  0C                bra.s   loc_FFF3C478  ; XREF OUT: 0xFFF3C478:loc_FFF3C478
loc_FFF3C475:
  ; XREF IN: 0xFFF3C482(Code_Near_Jump)
  FFF3C475  39FAFA            bsr.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF3C478:
  ; XREF IN: 0xFFF3C474(Code_Near_Jump)
  FFF3C478  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C47E  B93D              movu.w  0Ah[r3], r5
  FFF3C480  6125              cmp     #2, r5
  FFF3C482  2AF3              bgt.b   loc_FFF3C475  ; XREF OUT: 0xFFF3C475:loc_FFF3C475
  FFF3C484  6105              cmp     #0, r5
  FFF3C486  16                beq.s   loc_FFF3C48C  ; XREF OUT: 0xFFF3C48C:loc_FFF3C48C
  FFF3C487  6601              mov.l   #0, r1
  FFF3C489  3964FC            bsr.w   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF3C48C:
  ; XREF IN: 0xFFF3C486(Code_Near_Jump)
  FFF3C48C  6691              mov.l   #9, r1
  FFF3C48E  385FFC            bra.w   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF3C491:
  ; XREF IN: 0xFFF3C468(Code_Near_Jump), 0xFFF3C46E(Code_Near_Jump)
  FFF3C491  02                rts
