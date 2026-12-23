; ============================================================================
; Function: sub_FFF4301D
; Address:  0xFFF4301D - 0xFFF4303D (size=32 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF5C7D2 (sub_FFF5C7D2) [Code_Near_Call]
;   -> 0xFFF005DC (sub_FFF005DB) [Code_Near_Call]
; ============================================================================

sub_FFF4301D:
  FFF4301D  FB62E4DA0000      mov.l   #byte_DAE4, r6  ; XREF OUT: 0x0000DAE4:byte_DAE4
loc_FFF43023:
  ; XREF IN: 0xFFF4303B(Code_Near_Jump)
  FFF43023  39FB00            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF43026  F060              bset    #0, [r6].b
  FFF43028  391101            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF4302B  05A79701          bsr.a   sub_FFF5C7D2  ; XREF OUT: 0xFFF5C7D2:sub_FFF5C7D2
  FFF4302F  39EF00            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF43032  F068              bclr    #0, [r6].b
  FFF43034  390501            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF43037  05A5D5FB          bsr.a   loc_FFF005DC  ; XREF OUT: 0xFFF005DC:loc_FFF005DC
  FFF4303B  2EE8              bra.b   loc_FFF43023  ; XREF OUT: 0xFFF43023:loc_FFF43023
