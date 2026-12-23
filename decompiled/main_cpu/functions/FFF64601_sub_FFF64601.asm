; ============================================================================
; Function: sub_FFF64601
; Address:  0xFFF64601 - 0xFFF6462B (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6837C (sub_FFF68448) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF64601:
  ; XREF IN: 0xFFF6837C(Code_Near_Call)
  FFF64601  7EA6              push.l  r6
  FFF64603  EF26              mov.l   r2, r6
  FFF64605  EF12              mov.l   r1, r2
  FFF64607  FB1254180100      mov.l   #byte_11854, r1  ; XREF OUT: 0x00011854:byte_11854
  FFF6460D  FB36FF            mov.l   #-1, r3
  FFF64610  7F87              smovu
  FFF64612  FB52D8180000      mov.l   #byte_18D8, r5  ; XREF OUT: 0x000018D8:byte_18D8
  FFF64618  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF6461E  E356              mov.l   r6, [r5]
  FFF64620  F84407            mov.b   #7, [r4]
  FFF64623  66C1              mov.l   #0Ch, r1
  FFF64625  7EB6              pop     r6
  FFF64627  0429C0F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
