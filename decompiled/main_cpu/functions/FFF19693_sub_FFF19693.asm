; ============================================================================
; Function: sub_FFF19693
; Address:  0xFFF19693 - 0xFFF196CB (size=97 bytes, chunks=2)
; Callers (7):
;   <- 0xFFF04F82 (sub_FFF04EFA) [Code_Near_Call]
;   <- 0xFFF134DC (sub_FFF13422) [Code_Near_Call]
;   <- 0xFFF1968F (sub_FFF19687) [Code_Near_Jump]
;   <- 0xFFF196EE (sub_FFF196CB) [Code_Near_Jump]
;   <- 0xFFF35FE5 (sub_FFF35F84) [Code_Near_Call]
;   <- 0xFFF363A0 (sub_FFF36371) [Code_Near_Jump]
;   <- 0xFFF41F47 (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13837 (sub_FFF13837) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF19693..0xFFF196CB ---
sub_FFF19693:
  ; XREF IN: 0xFFF04F82(Code_Near_Call), 0xFFF134DC(Code_Near_Call), 0xFFF35FE5(Code_Near_Call), 0xFFF363A0(Code_Near_Jump), 0xFFF41F47(Code_Near_Call)
  FFF19693  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF19699  F456              btst    #6, [r5].b
  FFF1969B  202F              beq.b   loc_FFF196CA  ; XREF OUT: 0xFFF196CA:loc_FFF196CA
  FFF1969D  6C11              shll    #1, r1
  FFF1969F  75421E            mov.l   #1Eh, r2
  FFF196A2  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF196A8  4312              sub     r1, r2
  FFF196AA  F457              btst    #7, [r5].b
  FFF196AC  2010              beq.b   loc_FFF196BC  ; XREF OUT: 0xFFF196BC:loc_FFF196BC
  FFF196AE  FB42FCD90000      mov.l   #byte_D9FC, r4  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF196B4  B0C3              movu.b  2[r4], r3
  FFF196B6  5B22              movu.b  r2, r2
  FFF196B8  4723              cmp     r2, r3
  FFF196BA  2B10              ble.b   loc_FFF196CA  ; XREF OUT: 0xFFF196CA:loc_FFF196CA
loc_FFF196BC:
  ; XREF IN: 0xFFF196AC(Code_Near_Jump)
  FFF196BC  F057              bset    #7, [r5].b
  FFF196BE  FB42FCD90000      mov.l   #byte_D9FC, r4  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF196C4  80C2              mov.b   r2, 2[r4]
  FFF196C6  0402A2FF          bra.a   loc_FFF138C8  ; XREF OUT: 0xFFF138C8:loc_FFF138C8
loc_FFF196CA:
  ; XREF IN: 0xFFF1969B(Code_Near_Jump), 0xFFF196BA(Code_Near_Jump)
  FFF196CA  02                rts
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
