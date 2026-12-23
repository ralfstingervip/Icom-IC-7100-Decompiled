; ============================================================================
; Function: sub_FFF35F20
; Address:  0xFFF35F20 - 0xFFF35F54 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D82 (sub_FFF35D6D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF43A6F (sub_FFF43A6F) [Code_Near_Call]
;   -> 0xFFF0E49F (sub_FFF0E49F) [Code_Near_Call]
; ============================================================================

sub_FFF35F20:
  ; XREF IN: 0xFFF35D82(Code_Near_Call)
  FFF35F20  054FDB00          bsr.a   sub_FFF43A6F  ; XREF OUT: 0xFFF43A6F:sub_FFF43A6F
  FFF35F24  057B85FD          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF35F28  FB3274070000      mov.l   #byte_774, r3  ; XREF OUT: 0x00000774:byte_774
  FFF35F2E  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF35F34  D5430206          mov.w   4[r4], 0Ch[r3]
  FFF35F38  FB420CC40000      mov.l   #byte_C40C, r4  ; XREF OUT: 0x0000C40C:byte_C40C
  FFF35F3E  C44309            mov.b   [r4], 9[r3]
  FFF35F41  C543010A          mov.b   1[r4], 0Ah[r3]
  FFF35F45  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF35F4B  F447              btst    #7, [r4].b
  FFF35F4D  FCFD320E          bmgeu   #7, 0Eh[r3].b
  FFF35F51  8231              mov.b   r1, 8[r3]
  FFF35F53  02                rts
