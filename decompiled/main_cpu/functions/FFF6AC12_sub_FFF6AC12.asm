; ============================================================================
; Function: sub_FFF6AC12
; Address:  0xFFF6AC12 - 0xFFF6AC8C (size=122 bytes, chunks=1)
; ============================================================================

sub_FFF6AC12:
  ; XREF IN: 0xFFF7FBEC(Data_Offset)
  FFF6AC12  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF6AC18  5C45              movu.w  [r4], r5
  FFF6AC1A  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF6AC20  4835              add     [r3], r5
  FFF6AC22  EF54              mov.l   r5, r4
  FFF6AC24  FD748404          div     #4, r4
  FFF6AC28  EF12              mov.l   r1, r2
  FFF6AC2A  6344              mul     #4, r4
  FFF6AC2C  FF0345            sub     r4, r5, r3
  FFF6AC2F  F81402            mov.b   #2, [r1]
  FFF6AC32  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF6AC38  6601              mov.l   #0, r1
  FFF6AC3A  F457              btst    #7, [r5].b
  FFF6AC3C  214C              bne.b   loc_FFF6AC88  ; XREF OUT: 0xFFF6AC88:loc_FFF6AC88
  FFF6AC3E  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6AC44  EC45              mov.l   [r4], r5
  FFF6AC46  6105              cmp     #0, r5
  FFF6AC48  2A08              bgt.b   loc_FFF6AC50  ; XREF OUT: 0xFFF6AC50:loc_FFF6AC50
  FFF6AC4A  6105              cmp     #0, r5
  FFF6AC4C  2138              bne.b   loc_FFF6AC84  ; XREF OUT: 0xFFF6AC84:loc_FFF6AC84
  FFF6AC4E  2E3D              bra.b   loc_FFF6AC8B  ; XREF OUT: 0xFFF6AC8B:loc_FFF6AC8B
loc_FFF6AC50:
  ; XREF IN: 0xFFF6AC48(Code_Near_Jump)
  FFF6AC50  5F35              movu.w  r3, r5
  FFF6AC52  FB4200230000      mov.l   #byte_2300, r4  ; XREF OUT: 0x00002300:byte_2300
  FFF6AC58  76159400          mul     #94h, r5
  FFF6AC5C  4B54              add     r5, r4
  FFF6AC5E  F54790            btst    #7, 90h[r4].b
  FFF6AC61  2023              beq.b   loc_FFF6AC84  ; XREF OUT: 0xFFF6AC84:loc_FFF6AC84
  FFF6AC63  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6AC69  5835              movu.b  [r3], r5
  FFF6AC6B  6105              cmp     #0, r5
  FFF6AC6D  2117              bne.b   loc_FFF6AC84  ; XREF OUT: 0xFFF6AC84:loc_FFF6AC84
  FFF6AC6F  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6AC75  F55778            btst    #7, 78h[r5].b
  FFF6AC78  210C              bne.b   loc_FFF6AC84  ; XREF OUT: 0xFFF6AC84:loc_FFF6AC84
  FFF6AC7A  B04D              movu.b  1[r4], r5
  FFF6AC7C  6105              cmp     #0, r5
  FFF6AC7E  200D              beq.b   loc_FFF6AC8B  ; XREF OUT: 0xFFF6AC8B:loc_FFF6AC8B
  FFF6AC80  F82401            mov.b   #1, [r2]
  FFF6AC83  08                bra.s   loc_FFF6AC8B  ; XREF OUT: 0xFFF6AC8B:loc_FFF6AC8B
loc_FFF6AC84:
  ; XREF IN: 0xFFF6AC4C(Code_Near_Jump), 0xFFF6AC61(Code_Near_Jump), 0xFFF6AC6D(Code_Near_Jump), 0xFFF6AC78(Code_Near_Jump)
  FFF6AC84  F82400            mov.b   #0, [r2]
  FFF6AC87  02                rts
loc_FFF6AC88:
  ; XREF IN: 0xFFF6AC3C(Code_Near_Jump)
  FFF6AC88  6611              mov.l   #1, r1
  FFF6AC8A  02                rts
loc_FFF6AC8B:
  ; XREF IN: 0xFFF6AC4E(Code_Near_Jump), 0xFFF6AC7E(Code_Near_Jump), 0xFFF6AC83(Code_Near_Jump)
  FFF6AC8B  02                rts
