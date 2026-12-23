; ============================================================================
; Function: sub_FFF1EFDD
; Address:  0xFFF1EFDD - 0xFFF1F00D (size=48 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF3F6A2 (sub_FFF3F6A2) [Code_Near_Call]
;   -> 0xFFF1F036 (sub_FFF1F036) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1EFDD:
  ; XREF IN: 0xFFF7F24C(Data_Offset)
  FFF1EFDD  05C50602          bsr.a   sub_FFF3F6A2  ; XREF OUT: 0xFFF3F6A2:sub_FFF3F6A2
  FFF1EFE1  6101              cmp     #0, r1
  FFF1EFE3  2127              bne.b   loc_FFF1F00A  ; XREF OUT: 0xFFF1F00A:loc_FFF1F00A
  FFF1EFE5  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF1EFEB  F455              btst    #5, [r5].b
  FFF1EFED  16                beq.s   loc_FFF1EFF3  ; XREF OUT: 0xFFF1EFF3:loc_FFF1EFF3
  FFF1EFEE  394800            bsr.w   sub_FFF1F036  ; XREF OUT: 0xFFF1F036:sub_FFF1F036
  FFF1EFF1  2E16              bra.b   loc_FFF1F007  ; XREF OUT: 0xFFF1F007:loc_FFF1F007
loc_FFF1EFF3:
  ; XREF IN: 0xFFF1EFED(Code_Near_Jump)
  FFF1EFF3  FB2236F0F1FF      mov.l   #sub_FFF1F036, r2  ; XREF OUT: 0xFFF1F036:sub_FFF1F036
  FFF1EFF9  FB120DF0F1FF      mov.l   #sub_FFF1F00D, r1  ; XREF OUT: 0xFFF1F00D:sub_FFF1F00D
  FFF1EFFF  6604              mov.l   #0, r4
  FFF1F001  75437D            mov.l   #7Dh, r3 ; '}'
  FFF1F004  394CFC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF1F007:
  ; XREF IN: 0xFFF1EFF1(Code_Near_Jump)
  FFF1F007  6611              mov.l   #1, r1
  FFF1F009  02                rts
loc_FFF1F00A:
  ; XREF IN: 0xFFF1EFE3(Code_Near_Jump)
  FFF1F00A  6621              mov.l   #2, r1
  FFF1F00C  02                rts
