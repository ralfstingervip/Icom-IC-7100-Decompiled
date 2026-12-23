; ============================================================================
; Function: sub_FFF4303D
; Address:  0xFFF4303D - 0xFFF4306A (size=45 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF57D52 (sub_FFF57D52) [Code_Near_Call]
;   -> 0xFFF582A0 (sub_FFF582A0) [Code_Near_Call]
;   -> 0xFFF005DC (sub_FFF005DB) [Code_Near_Call]
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
; ============================================================================

sub_FFF4303D:
  FFF4303D  FB62E4DA0000      mov.l   #byte_DAE4, r6  ; XREF OUT: 0x0000DAE4:byte_DAE4
loc_FFF43043:
  ; XREF IN: 0xFFF43063(Code_Near_Jump)
  FFF43043  39DB00            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF43046  F061              bset    #1, [r6].b
  FFF43048  39F100            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
loc_FFF4304B:
  ; XREF IN: 0xFFF43068(Code_Near_Jump)
  FFF4304B  05074D01          bsr.a   sub_FFF57D52  ; XREF OUT: 0xFFF57D52:sub_FFF57D52
  FFF4304F  05515201          bsr.a   sub_FFF582A0  ; XREF OUT: 0xFFF582A0:sub_FFF582A0
  FFF43053  6101              cmp     #0, r1
  FFF43055  2010              beq.b   loc_FFF43065  ; XREF OUT: 0xFFF43065:loc_FFF43065
  FFF43057  39C700            bsr.w   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF4305A  F069              bclr    #1, [r6].b
  FFF4305C  39DD00            bsr.w   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF4305F  057DD5FB          bsr.a   loc_FFF005DC  ; XREF OUT: 0xFFF005DC:loc_FFF005DC
  FFF43063  2EE0              bra.b   loc_FFF43043  ; XREF OUT: 0xFFF43043:loc_FFF43043
loc_FFF43065:
  ; XREF IN: 0xFFF43055(Code_Near_Jump)
  FFF43065  399400            bsr.w   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF43068  2EE3              bra.b   loc_FFF4304B  ; XREF OUT: 0xFFF4304B:loc_FFF4304B
