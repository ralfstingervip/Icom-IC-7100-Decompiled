; ============================================================================
; Function: sub_FFF19816
; Address:  0xFFF19816 - 0xFFF19830 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18349 (sub_FFF1832D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Jump]
; ============================================================================

sub_FFF19816:
  ; XREF IN: 0xFFF18349(Code_Near_Call)
  FFF19816  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF1981C  5952CB            movu.b  0CBh[r5], r2
  FFF1981F  FB3250340000      mov.l   #byte_3450, r3  ; XREF OUT: 0x00003450:byte_3450
  FFF19825  453206            cmp     6[r3], r2
  FFF19828  17                beq.s   loc_FFF1982F  ; XREF OUT: 0xFFF1982F:loc_FFF1982F
  FFF19829  6661              mov.l   #6, r1
  FFF1982B  0478CD01          bra.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF1982F:
  ; XREF IN: 0xFFF19828(Code_Near_Jump)
  FFF1982F  02                rts
