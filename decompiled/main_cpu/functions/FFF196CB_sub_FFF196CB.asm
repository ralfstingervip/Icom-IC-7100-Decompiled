; ============================================================================
; Function: sub_FFF196CB
; Address:  0xFFF196CB - 0xFFF196F3 (size=81 bytes, chunks=2)
; Callers (4):
;   <- 0xFFF1CE4C (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DFF (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F7C (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290E1 (sub_FFF28FBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF138C8 (sub_FFF19693) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF196CB..0xFFF196F3 ---
sub_FFF196CB:
  ; XREF IN: 0xFFF1CE4C(Code_Near_Call), 0xFFF28DFF(Code_Near_Call), 0xFFF28F7C(Code_Near_Call), 0xFFF290E1(Code_Near_Call)
  FFF196CB  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF196D1  F457              btst    #7, [r5].b
  FFF196D3  201F              beq.b   loc_FFF196F2  ; XREF OUT: 0xFFF196F2:loc_FFF196F2
  FFF196D5  FB4285DA0000      mov.l   #byte_DA85, r4  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF196DB  F446              btst    #6, [r4].b
  FFF196DD  200F              beq.b   loc_FFF196EC  ; XREF OUT: 0xFFF196EC:loc_FFF196EC
  FFF196DF  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF196E5  B0B4              movu.b  2[r3], r4
  FFF196E7  75541E            cmp     #1Eh, r4
  FFF196EA  2908              blt.b   loc_FFF196F2  ; XREF OUT: 0xFFF196F2:loc_FFF196F2
loc_FFF196EC:
  ; XREF IN: 0xFFF196DD(Code_Near_Jump)
  FFF196EC  F05F              bclr    #7, [r5].b
  FFF196EE  04DAA1FF          bra.a   loc_FFF138C8  ; XREF OUT: 0xFFF138C8:loc_FFF138C8
loc_FFF196F2:
  ; XREF IN: 0xFFF196D3(Code_Near_Jump), 0xFFF196EA(Code_Near_Jump)
  FFF196F2  02                rts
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
