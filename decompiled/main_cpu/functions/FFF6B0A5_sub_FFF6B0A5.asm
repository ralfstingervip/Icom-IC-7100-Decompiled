; ============================================================================
; Function: sub_FFF6B0A5
; Address:  0xFFF6B0A5 - 0xFFF6B12D (size=136 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF6B0A5:
  ; XREF IN: 0xFFF7FBE8(Data_Offset)
  FFF6B0A5  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF6B0AB  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF6B0B1  5C51              movu.w  [r5], r1
  FFF6B0B3  5842              movu.b  [r4], r2
  FFF6B0B5  FF2512            add     r1, r2, r5
  FFF6B0B8  EF54              mov.l   r5, r4
  FFF6B0BA  FD748404          div     #4, r4
  FFF6B0BE  6344              mul     #4, r4
  FFF6B0C0  FF0345            sub     r4, r5, r3
  FFF6B0C3  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6B0C9  EC45              mov.l   [r4], r5
  FFF6B0CB  6105              cmp     #0, r5
  FFF6B0CD  2B5F              ble.b   loc_FFF6B12C  ; XREF OUT: 0xFFF6B12C:loc_FFF6B12C
  FFF6B0CF  5F35              movu.w  r3, r5
  FFF6B0D1  FB4200230000      mov.l   #byte_2300, r4  ; XREF OUT: 0x00002300:byte_2300
  FFF6B0D7  76159400          mul     #94h, r5
  FFF6B0DB  4B54              add     r5, r4
  FFF6B0DD  F54790            btst    #7, 90h[r4].b
  FFF6B0E0  204C              beq.b   loc_FFF6B12C  ; XREF OUT: 0xFFF6B12C:loc_FFF6B12C
  FFF6B0E2  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B0E8  5835              movu.b  [r3], r5
  FFF6B0EA  6105              cmp     #0, r5
  FFF6B0EC  2140              bne.b   loc_FFF6B12C  ; XREF OUT: 0xFFF6B12C:loc_FFF6B12C
  FFF6B0EE  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B0F4  F55778            btst    #7, 78h[r5].b
  FFF6B0F7  2135              bne.b   loc_FFF6B12C  ; XREF OUT: 0xFFF6B12C:loc_FFF6B12C
  FFF6B0F9  B04D              movu.b  1[r4], r5
  FFF6B0FB  6105              cmp     #0, r5
  FFF6B0FD  210F              bne.b   loc_FFF6B10C  ; XREF OUT: 0xFFF6B10C:loc_FFF6B10C
  FFF6B0FF  6603              mov.l   #0, r3
  FFF6B101  6612              mov.l   #1, r2
  FFF6B103  75412E            mov.l   #2Eh, r1 ; '.'
  FFF6B106  05A85EFA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF6B10A  2E1A              bra.b   loc_FFF6B124  ; XREF OUT: 0xFFF6B124:loc_FFF6B124
loc_FFF6B10C:
  ; XREF IN: 0xFFF6B0FD(Code_Near_Jump)
  FFF6B10C  FF2521            add     r2, r1, r5
  FFF6B10F  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B115  90C5              mov.w   r5, 4[r4]
  FFF6B117  5F55              movu.w  r5, r5
  FFF6B119  6A25              shar    #2, r5
  FFF6B11B  90CD              mov.w   r5, 6[r4]
  FFF6B11D  754136            mov.l   #36h, r1 ; '6'
  FFF6B120  05CD0FFD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6B124:
  ; XREF IN: 0xFFF6B10A(Code_Near_Jump)
  FFF6B124  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6B12A  F054              bset    #4, [r5].b
loc_FFF6B12C:
  ; XREF IN: 0xFFF6B0CD(Code_Near_Jump), 0xFFF6B0E0(Code_Near_Jump), 0xFFF6B0EC(Code_Near_Jump), 0xFFF6B0F7(Code_Near_Jump)
  FFF6B12C  02                rts
