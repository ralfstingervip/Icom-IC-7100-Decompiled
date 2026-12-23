; ============================================================================
; Function: sub_FFF19687
; Address:  0xFFF19687 - 0xFFF19693 (size=53 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1BD77 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF138C8 (sub_FFF19693) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF19687..0xFFF19693 ---
sub_FFF19687:
  ; XREF IN: 0xFFF1BD77(Code_Near_Call)
  FFF19687  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF1968D  F05F              bclr    #7, [r5].b
  FFF1968F  0439A2FF          bra.a   loc_FFF138C8  ; XREF OUT: 0xFFF138C8:loc_FFF138C8
; --- Chunk 0xFFF138C8..0xFFF138F1 ---
loc_FFF138C8:
  ; XREF IN: 0xFFF1968F(Code_Near_Jump), 0xFFF196C6(Code_Near_Jump), 0xFFF196EE(Code_Near_Jump)
  FFF138C8  FBF2D0040000      mov.l   #byte_4D0, r15  ; XREF OUT: 0x000004D0:byte_4D0
  FFF138CE  EDF301            mov.l   4[r15], r3
  FFF138D1  FB5274040000      mov.l   #byte_474, r5  ; XREF OUT: 0x00000474:byte_474
  FFF138D7  A05B              mov.l   r3, 4[r5]
  FFF138D9  FB42A9D50000      mov.l   #byte_D5A9, r4  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF138DF  F447              btst    #7, [r4].b
  FFF138E1  FCE15207          bmgeu   #0, 7[r5].b
  FFF138E5  A859              mov.l   4[r5], r1
  FFF138E7  4731              cmp     r3, r1
  FFF138E9  17                beq.s   loc_FFF138F0  ; XREF OUT: 0xFFF138F0:loc_FFF138F0
  FFF138EA  E7F101            mov.l   r1, 4[r15]
  FFF138ED  384AFF            bra.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
loc_FFF138F0:
  ; XREF IN: 0xFFF138E9(Code_Near_Jump)
  FFF138F0  02                rts
