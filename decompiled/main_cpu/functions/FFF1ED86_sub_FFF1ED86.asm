; ============================================================================
; Function: sub_FFF1ED86
; Address:  0xFFF1ED86 - 0xFFF1EDB0 (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1ED86:
  ; XREF IN: 0xFFF7F23C(Data_Offset)
  FFF1ED86  7EA6              push.l  r6
  FFF1ED88  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1ED8E  6616              mov.l   #1, r6
  FFF1ED90  F457              btst    #7, [r5].b
  FFF1ED92  15                beq.s   loc_FFF1ED97  ; XREF OUT: 0xFFF1ED97:loc_FFF1ED97
  FFF1ED93  6626              mov.l   #2, r6
  FFF1ED95  2E16              bra.b   loc_FFF1EDAB  ; XREF OUT: 0xFFF1EDAB:loc_FFF1EDAB
loc_FFF1ED97:
  ; XREF IN: 0xFFF1ED92(Code_Near_Jump)
  FFF1ED97  FB22BEEDF1FF      mov.l   #sub_FFF1EDBE, r2  ; XREF OUT: 0xFFF1EDBE:sub_FFF1EDBE
  FFF1ED9D  FB12B0EDF1FF      mov.l   #sub_FFF1EDB0, r1  ; XREF OUT: 0xFFF1EDB0:sub_FFF1EDB0
  FFF1EDA3  6604              mov.l   #0, r4
  FFF1EDA5  75437D            mov.l   #7Dh, r3 ; '}'
  FFF1EDA8  39A8FE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF1EDAB:
  ; XREF IN: 0xFFF1ED95(Code_Near_Jump)
  FFF1EDAB  EF61              mov.l   r6, r1
  FFF1EDAD  3F6601            rtsd    #4, r6-r6
