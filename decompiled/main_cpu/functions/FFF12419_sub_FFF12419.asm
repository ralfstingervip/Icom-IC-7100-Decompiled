; ============================================================================
; Function: sub_FFF12419
; Address:  0xFFF12419 - 0xFFF12443 (size=42 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF123AC (sub_FFF123AC) [Code_Near_Jump]
;   -> 0xFFF122E3 (sub_FFF122E3) [Code_Near_Call]
; ============================================================================

sub_FFF12419:
  FFF12419  FB32788D0000      mov.l   #byte_8D78, r3  ; XREF OUT: 0x00008D78:byte_8D78
  FFF1241F  5835              movu.b  [r3], r5
  FFF12421  6105              cmp     #0, r5
  FFF12423  1B                bne.s   loc_FFF12426  ; XREF OUT: 0xFFF12426:loc_FFF12426
  FFF12424  2E88              bra.b   sub_FFF123AC  ; XREF OUT: 0xFFF123AC:sub_FFF123AC
loc_FFF12426:
  ; XREF IN: 0xFFF12423(Code_Near_Jump)
  FFF12426  39BDFE            bsr.w   sub_FFF122E3  ; XREF OUT: 0xFFF122E3:sub_FFF122E3
  FFF12429  FB42798D0000      mov.l   #byte_8D79, r4  ; XREF OUT: 0x00008D79:byte_8D79
  FFF1242F  FB52748D0000      mov.l   #byte_8D74, r5  ; XREF OUT: 0x00008D74:byte_8D74
  FFF12435  E045              mov.l   [r4], [r5]
  FFF12437  F057              bset    #7, [r5].b
  FFF12439  FB32788D0000      mov.l   #byte_8D78, r3  ; XREF OUT: 0x00008D78:byte_8D78
  FFF1243F  F83400            mov.b   #0, [r3]
  FFF12442  02                rts
