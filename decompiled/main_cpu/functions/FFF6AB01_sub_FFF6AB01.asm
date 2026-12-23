; ============================================================================
; Function: sub_FFF6AB01
; Address:  0xFFF6AB01 - 0xFFF6AB41 (size=64 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
; ============================================================================

sub_FFF6AB01:
  ; XREF IN: 0xFFF7FB44(Data_Offset), 0xFFF7FB50(Data_Offset)
  FFF6AB01  7EA6              push.l  r6
  FFF6AB03  F81400            mov.b   #0, [r1]
  FFF6AB06  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6AB0C  5845              movu.b  [r4], r5
  FFF6AB0E  EF16              mov.l   r1, r6
  FFF6AB10  6105              cmp     #0, r5
  FFF6AB12  212A              bne.b   loc_FFF6AB3C  ; XREF OUT: 0xFFF6AB3C:loc_FFF6AB3C
  FFF6AB14  05D1AEFF          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF6AB18  6101              cmp     #0, r1
  FFF6AB1A  211F              bne.b   loc_FFF6AB39  ; XREF OUT: 0xFFF6AB39:loc_FFF6AB39
  FFF6AB1C  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF6AB22  5C45              movu.w  [r4], r5
  FFF6AB24  6105              cmp     #0, r5
  FFF6AB26  210F              bne.b   loc_FFF6AB35  ; XREF OUT: 0xFFF6AB35:loc_FFF6AB35
  FFF6AB28  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6AB2E  EC45              mov.l   [r4], r5
  FFF6AB30  755565            cmp     #65h, r5 ; 'e'
  FFF6AB33  2806              bge.b   loc_FFF6AB39  ; XREF OUT: 0xFFF6AB39:loc_FFF6AB39
loc_FFF6AB35:
  ; XREF IN: 0xFFF6AB26(Code_Near_Jump)
  FFF6AB35  F86401            mov.b   #1, [r6]
  FFF6AB38  0C                bra.s   loc_FFF6AB3C  ; XREF OUT: 0xFFF6AB3C:loc_FFF6AB3C
loc_FFF6AB39:
  ; XREF IN: 0xFFF6AB1A(Code_Near_Jump), 0xFFF6AB33(Code_Near_Jump)
  FFF6AB39  F86402            mov.b   #2, [r6]
loc_FFF6AB3C:
  ; XREF IN: 0xFFF6AB12(Code_Near_Jump), 0xFFF6AB38(Code_Near_Jump)
  FFF6AB3C  6601              mov.l   #0, r1
  FFF6AB3E  3F6601            rtsd    #4, r6-r6
