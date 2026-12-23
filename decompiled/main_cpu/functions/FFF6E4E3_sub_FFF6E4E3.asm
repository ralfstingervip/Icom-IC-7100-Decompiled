; ============================================================================
; Function: sub_FFF6E4E3
; Address:  0xFFF6E4E3 - 0xFFF6E59C (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF430C2 (sub_FFF430BC) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
;   -> 0xFFF6E59C (sub_FFF6E59C) [Code_Near_Call]
;   -> 0xFFF6E71A (sub_FFF6E71A) [Code_Near_Call]
;   -> 0xFFF6E90C (sub_FFF6E90C) [Code_Near_Call]
;   -> 0xFFF6EA3E (sub_FFF6EA3E) [Code_Near_Call]
;   -> 0xFFF6EAEE (sub_FFF6EAEE) [Code_Near_Call]
;   -> 0xFFF6E6FD (sub_FFF6E6FD) [Code_Near_Call]
; ============================================================================

sub_FFF6E4E3:
  ; XREF IN: 0xFFF430C2(Code_Near_Call)
  FFF6E4E3  6E67              pushm   r6-r7
  FFF6E4E5  6040              sub     #4, sp
  FFF6E4E7  05F0F8FF          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6E4EB  FB727E270100      mov.l   #byte_1277E, r7  ; XREF OUT: 0x0001277E:byte_1277E
  FFF6E4F1  5875              movu.b  [r7], r5
  FFF6E4F3  6105              cmp     #0, r5
  FFF6E4F5  3BA200            bne.w   loc_FFF6E597  ; XREF OUT: 0xFFF6E597:loc_FFF6E597
  FFF6E4F8  6101              cmp     #0, r1
  FFF6E4FA  2124              bne.b   loc_FFF6E51E  ; XREF OUT: 0xFFF6E51E:loc_FFF6E51E
  FFF6E4FC  FB52A0260000      mov.l   #byte_26A0, r5  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E502  F457              btst    #7, [r5].b
  FFF6E504  211A              bne.b   loc_FFF6E51E  ; XREF OUT: 0xFFF6E51E:loc_FFF6E51E
  FFF6E506  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6E50C  CC45              mov.b   [r4], r5
  FFF6E50E  6105              cmp     #0, r5
  FFF6E510  2A0E              bgt.b   loc_FFF6E51E  ; XREF OUT: 0xFFF6E51E:loc_FFF6E51E
  FFF6E512  FB427D270100      mov.l   #byte_1277D, r4  ; XREF OUT: 0x0001277D:byte_1277D
  FFF6E518  5845              movu.b  [r4], r5
  FFF6E51A  6105              cmp     #0, r5
  FFF6E51C  207B              beq.b   loc_FFF6E597  ; XREF OUT: 0xFFF6E597:loc_FFF6E597
loc_FFF6E51E:
  ; XREF IN: 0xFFF6E4FA(Code_Near_Jump), 0xFFF6E504(Code_Near_Jump), 0xFFF6E510(Code_Near_Jump)
  FFF6E51E  6606              mov.l   #0, r6
  FFF6E520  C306              mov.b   r6, 4+var_4[sp]
  FFF6E522  397A00            bsr.w   sub_FFF6E59C  ; XREF OUT: 0xFFF6E59C:sub_FFF6E59C
  FFF6E525  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6E52B  CC45              mov.b   [r4], r5
  FFF6E52D  6105              cmp     #0, r5
  FFF6E52F  2B4E              ble.b   loc_FFF6E57D  ; XREF OUT: 0xFFF6E57D:loc_FFF6E57D
  FFF6E531  6115              cmp     #1, r5
  FFF6E533  17                beq.s   loc_FFF6E53A  ; XREF OUT: 0xFFF6E53A:loc_FFF6E53A
  FFF6E534  6125              cmp     #2, r5
  FFF6E536  2020              beq.b   loc_FFF6E556  ; XREF OUT: 0xFFF6E556:loc_FFF6E556
  FFF6E538  2E38              bra.b   loc_FFF6E570  ; XREF OUT: 0xFFF6E570:loc_FFF6E570
loc_FFF6E53A:
  ; XREF IN: 0xFFF6E533(Code_Near_Jump)
  FFF6E53A  FB327C270100      mov.l   #byte_1277C, r3  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6E540  5835              movu.b  [r3], r5
  FFF6E542  6125              cmp     #2, r5
  FFF6E544  2807              bge.b   loc_FFF6E54B  ; XREF OUT: 0xFFF6E54B:loc_FFF6E54B
  FFF6E546  39D401            bsr.w   sub_FFF6E71A  ; XREF OUT: 0xFFF6E71A:sub_FFF6E71A
  FFF6E549  EF16              mov.l   r1, r6
loc_FFF6E54B:
  ; XREF IN: 0xFFF6E544(Code_Near_Jump)
  FFF6E54B  6106              cmp     #0, r6
  FFF6E54D  212B              bne.b   loc_FFF6E578  ; XREF OUT: 0xFFF6E578:loc_FFF6E578
  FFF6E54F  EF01              mov.l   sp, r1
  FFF6E551  39BB03            bsr.w   sub_FFF6E90C  ; XREF OUT: 0xFFF6E90C:sub_FFF6E90C
  FFF6E554  2E1A              bra.b   loc_FFF6E56E  ; XREF OUT: 0xFFF6E56E:loc_FFF6E56E
loc_FFF6E556:
  ; XREF IN: 0xFFF6E536(Code_Near_Jump)
  FFF6E556  FB4280270100      mov.l   #byte_12780, r4  ; XREF OUT: 0x00012780:byte_12780
  FFF6E55C  5845              movu.b  [r4], r5
  FFF6E55E  6601              mov.l   #0, r1
  FFF6E560  6105              cmp     #0, r5
  FFF6E562  19                bne.s   loc_FFF6E56B  ; XREF OUT: 0xFFF6E56B:loc_FFF6E56B
  FFF6E563  FB327C270100      mov.l   #byte_1277C, r3  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6E569  5831              movu.b  [r3], r1
loc_FFF6E56B:
  ; XREF IN: 0xFFF6E562(Code_Near_Jump)
  FFF6E56B  39D304            bsr.w   sub_FFF6EA3E  ; XREF OUT: 0xFFF6EA3E:sub_FFF6EA3E
loc_FFF6E56E:
  ; XREF IN: 0xFFF6E554(Code_Near_Jump)
  FFF6E56E  EF16              mov.l   r1, r6
loc_FFF6E570:
  ; XREF IN: 0xFFF6E538(Code_Near_Jump)
  FFF6E570  6106              cmp     #0, r6
  FFF6E572  1E                bne.s   loc_FFF6E578  ; XREF OUT: 0xFFF6E578:loc_FFF6E578
  FFF6E573  5805              movu.b  4+var_4[sp], r5
  FFF6E575  6105              cmp     #0, r5
  FFF6E577  1E                bne.s   loc_FFF6E57D  ; XREF OUT: 0xFFF6E57D:loc_FFF6E57D
loc_FFF6E578:
  ; XREF IN: 0xFFF6E54D(Code_Near_Jump), 0xFFF6E572(Code_Near_Jump)
  FFF6E578  EF61              mov.l   r6, r1
  FFF6E57A  397405            bsr.w   sub_FFF6EAEE  ; XREF OUT: 0xFFF6EAEE:sub_FFF6EAEE
loc_FFF6E57D:
  ; XREF IN: 0xFFF6E52F(Code_Near_Jump), 0xFFF6E577(Code_Near_Jump)
  FFF6E57D  398001            bsr.w   sub_FFF6E6FD  ; XREF OUT: 0xFFF6E6FD:sub_FFF6E6FD
  FFF6E580  FB427D270100      mov.l   #byte_1277D, r4  ; XREF OUT: 0x0001277D:byte_1277D
  FFF6E586  5845              movu.b  [r4], r5
  FFF6E588  6105              cmp     #0, r5
  FFF6E58A  200D              beq.b   loc_FFF6E597  ; XREF OUT: 0xFFF6E597:loc_FFF6E597
  FFF6E58C  F84400            mov.b   #0, [r4]
  FFF6E58F  F87401            mov.b   #1, [r7]
  FFF6E592  6601              mov.l   #0, r1
  FFF6E594  39AA04            bsr.w   sub_FFF6EA3E  ; XREF OUT: 0xFFF6EA3E:sub_FFF6EA3E
loc_FFF6E597:
  ; XREF IN: 0xFFF6E4F5(Code_Near_Jump), 0xFFF6E51C(Code_Near_Jump), 0xFFF6E58A(Code_Near_Jump)
  FFF6E597  5871              movu.b  [r7], r1
  FFF6E599  3F6703            rtsd    #0Ch, r6-r7
