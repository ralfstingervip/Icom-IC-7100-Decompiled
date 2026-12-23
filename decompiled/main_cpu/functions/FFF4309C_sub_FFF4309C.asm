; ============================================================================
; Function: sub_FFF4309C
; Address:  0xFFF4309C - 0xFFF430BC (size=32 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF1A1FC (sub_FFF1A1FC) [Code_Near_Call]
;   -> 0xFFF005DC (sub_FFF005DB) [Code_Near_Call]
; ============================================================================

sub_FFF4309C:
  FFF4309C  FB62E4DA0000      mov.l   #byte_DAE4, r6  ; XREF OUT: 0x0000DAE4:byte_DAE4
loc_FFF430A2:
  ; XREF IN: 0xFFF430BA(Code_Near_Jump)
  FFF430A2  397C00            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF430A5  F066              bset    #6, [r6].b
  FFF430A7  399200            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF430AA  055271FD          bsr.a   sub_FFF1A1FC  ; XREF OUT: 0xFFF1A1FC:sub_FFF1A1FC
  FFF430AE  397000            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF430B1  F06E              bclr    #6, [r6].b
  FFF430B3  398600            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF430B6  0526D5FB          bsr.a   loc_FFF005DC  ; XREF OUT: 0xFFF005DC:loc_FFF005DC
  FFF430BA  2EE8              bra.b   loc_FFF430A2  ; XREF OUT: 0xFFF430A2:loc_FFF430A2
