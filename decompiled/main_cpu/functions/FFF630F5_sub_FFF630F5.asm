; ============================================================================
; Function: sub_FFF630F5
; Address:  0xFFF630F5 - 0xFFF63129 (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67737 (sub_FFF6760A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF630F5:
  ; XREF IN: 0xFFF67737(Code_Near_Call)
  FFF630F5  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF630FB  F84407            mov.b   #7, [r4]
  FFF630FE  FB420D1A0100      mov.l   #byte_11A0D, r4  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF63104  FB520E1A0100      mov.l   #byte_11A0E, r5  ; XREF OUT: 0x00011A0E:byte_11A0E
  FFF6310A  F84402            mov.b   #2, [r4]
  FFF6310D  C351              mov.b   r1, [r5]
  FFF6310F  FB120F1A0100      mov.l   #byte_11A0F, r1  ; XREF OUT: 0x00011A0F:byte_11A0F
  FFF63115  754310            mov.l   #10h, r3
  FFF63118  7F8F              smovf
  FFF6311A  FB120F1A0100      mov.l   #byte_11A0F, r1  ; XREF OUT: 0x00011A0F:byte_11A0F
  FFF63120  3C9000            mov.b   #0, 10h[r1]
  FFF63123  6681              mov.l   #8, r1
  FFF63125  042BD5F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
