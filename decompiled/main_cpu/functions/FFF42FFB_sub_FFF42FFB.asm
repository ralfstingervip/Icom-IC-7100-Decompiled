; ============================================================================
; Function: sub_FFF42FFB
; Address:  0xFFF42FFB - 0xFFF4301D (size=34 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF545C5 (sub_FFF545C5) [Code_Near_Call]
;   -> 0xFFF005DC (sub_FFF005DB) [Code_Near_Call]
; ============================================================================

sub_FFF42FFB:
  FFF42FFB  FB62E4DA0000      mov.l   #byte_DAE4, r6  ; XREF OUT: 0x0000DAE4:byte_DAE4
loc_FFF43001:
  ; XREF IN: 0xFFF4301B(Code_Near_Jump)
  FFF43001  391D01            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF43004  F16701            bset    #7, 1[r6].b
  FFF43007  393201            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF4300A  05BB1501          bsr.a   sub_FFF545C5  ; XREF OUT: 0xFFF545C5:sub_FFF545C5
  FFF4300E  391001            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF43011  F16F01            bclr    #7, 1[r6].b
  FFF43014  392501            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF43017  05C5D5FB          bsr.a   loc_FFF005DC  ; XREF OUT: 0xFFF005DC:loc_FFF005DC
  FFF4301B  2EE6              bra.b   loc_FFF43001  ; XREF OUT: 0xFFF43001:loc_FFF43001
