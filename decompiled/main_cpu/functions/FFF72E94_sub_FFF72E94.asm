; ============================================================================
; Function: sub_FFF72E94
; Address:  0xFFF72E94 - 0xFFF72F1A (size=134 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF75198 (sub_FFF74EB4) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF773BB (sub_FFF773BB) [Code_Near_Call]
;   -> 0xFFF72370 (sub_FFF72370) [Code_Near_Call]
;   -> 0xFFF7A5CA (sub_FFF7A5CA) [Code_Near_Call]
;   -> 0xFFF773D6 (sub_FFF773D6) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F6F8: 'FAT: failed to free FAT 0x%x\n(dev 0x%x)\n'
; ============================================================================

sub_FFF72E94:
  ; XREF IN: 0xFFF75198(Code_Near_Call)
  FFF72E94  6E6B              pushm   r6-r11
  FFF72E96  6040              sub     #4, sp
  FFF72E98  EF49              mov.l   r4, r9
  FFF72E9A  EF38              mov.l   r3, r8
  FFF72E9C  EF2A              mov.l   r2, r10
  FFF72E9E  EF17              mov.l   r1, r7
  FFF72EA0  6102              cmp     #0, r2
  FFF72EA2  1F                bne.s   locret_FFF72EA9  ; XREF OUT: 0xFFF72EA9:locret_FFF72EA9
  FFF72EA3  EF71              mov.l   r7, r1
  FFF72EA5  05164500          bsr.a   sub_FFF773BB  ; XREF OUT: 0xFFF773BB:sub_FFF773BB
locret_FFF72EA9:
  ; XREF IN: 0xFFF72EA2(Code_Near_Jump)
  FFF72EA9  AFF6              mov.l   78h[r7], r6
  FFF72EAB  F80600            mov.l   #0, 4+var_4[sp]
  FFF72EAE  EF04              mov.l   sp, r4
  FFF72EB0  EF82              mov.l   r8, r2
  FFF72EB2  EF71              mov.l   r7, r1
  FFF72EB4  EFA3              mov.l   r10, r3
  FFF72EB6  39BAF4            bsr.w   sub_FFF72370  ; XREF OUT: 0xFFF72370:sub_FFF72370
  FFF72EB9  EF1B              mov.l   r1, r11
  FFF72EBB  F892FFFFFF7F      mov.l   #7FFFFFFFh, [r9]
  FFF72EC1  6101              cmp     #0, r1
  FFF72EC3  2137              bne.b   loc_FFF72EFA  ; XREF OUT: 0xFFF72EFA:loc_FFF72EFA
  FFF72EC5  ED6527            mov.l   9Ch[r6], r5
  FFF72EC8  755510            cmp     #10h, r5
  FFF72ECB  2823              bge.b   loc_FFF72EEE  ; XREF OUT: 0xFFF72EEE:loc_FFF72EEE
  FFF72ECD  6215              add     #1, r5
  FFF72ECF  E76527            mov.l   r5, 9Ch[r6]
  FFF72ED2  ED6429            mov.l   0A4h[r6], r4
  FFF72ED5  714501            add     #1, r4, r5
  FFF72ED8  E76529            mov.l   r5, 0A4h[r6]
  FFF72EDB  7265A800          add     #0A8h, r6, r5
  FFF72EDF  FE2458            mov.l   r8, [r4, r5]
  FFF72EE2  ED6529            mov.l   0A4h[r6], r5
  FFF72EE5  755510            cmp     #10h, r5
  FFF72EE8  2906              blt.b   loc_FFF72EEE  ; XREF OUT: 0xFFF72EEE:loc_FFF72EEE
  FFF72EEA  F9662900          mov.l   #0, 0A4h[r6]
loc_FFF72EEE:
  ; XREF IN: 0xFFF72ECB(Code_Near_Jump), 0xFFF72EE8(Code_Near_Jump)
  FFF72EEE  AD75              mov.l   50h[r7], r5
  FFF72EF0  6215              add     #1, r5
  FFF72EF2  A575              mov.l   r5, 50h[r7]
  FFF72EF4  A57D              mov.l   r5, 54h[r7]
  FFF72EF6  E009              mov.l   4+var_4[sp], [r9]
  FFF72EF8  2E14              bra.b   loc_FFF72F0C  ; XREF OUT: 0xFFF72F0C:loc_FFF72F0C
loc_FFF72EFA:
  ; XREF IN: 0xFFF72EC3(Code_Near_Jump)
  FFF72EFA  F47A              push.l  [r7]
  FFF72EFC  7EA8              push.l  r8
  FFF72EFE  FB52F8F6F9FF      mov.l   #aFatFailedToFre_0, r5; "FAT: failed to free FAT 0x%x\n(dev 0x%x"...  ; XREF OUT: 0xFFF9F6F8:aFatFailedToFre_0
  FFF72F04  7EA5              push.l  r5
  FFF72F06  05C47600          bsr.a   sub_FFF7A5CA  ; XREF OUT: 0xFFF7A5CA:sub_FFF7A5CA
  FFF72F0A  62C0              add     #0Ch, sp
loc_FFF72F0C:
  ; XREF IN: 0xFFF72EF8(Code_Near_Jump)
  FFF72F0C  610A              cmp     #0, r10
  FFF72F0E  1F                bne.s   loc_FFF72F15  ; XREF OUT: 0xFFF72F15:loc_FFF72F15
  FFF72F0F  EF71              mov.l   r7, r1
  FFF72F11  05C54400          bsr.a   sub_FFF773D6  ; XREF OUT: 0xFFF773D6:sub_FFF773D6
loc_FFF72F15:
  ; XREF IN: 0xFFF72F0E(Code_Near_Jump)
  FFF72F15  EFB1              mov.l   r11, r1
  FFF72F17  3F6B07            rtsd    #1Ch, r6-r11
