; ============================================================================
; Function: sub_FFF65898
; Address:  0xFFF65898 - 0xFFF65922 (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65936 (sub_FFF65922) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF36ED6 (sub_FFF36ED6) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF65898:
  ; XREF IN: 0xFFF65936(Code_Near_Call)
  FFF65898  7EA6              push.l  r6
  FFF6589A  EF16              mov.l   r1, r6
  FFF6589C  053A16FD          bsr.a   sub_FFF36ED6  ; XREF OUT: 0xFFF36ED6:sub_FFF36ED6
  FFF658A0  6101              cmp     #0, r1
  FFF658A2  3B7D00            bne.w   loc_FFF6591F  ; XREF OUT: 0xFFF6591F:loc_FFF6591F
  FFF658A5  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF658AB  F454              btst    #4, [r5].b
  FFF658AD  2172              bne.b   loc_FFF6591F  ; XREF OUT: 0xFFF6591F:loc_FFF6591F
  FFF658AF  FB4202D60000      mov.l   #byte_D602, r4  ; XREF OUT: 0x0000D602:byte_D602
  FFF658B5  5845              movu.b  [r4], r5
  FFF658B7  6105              cmp     #0, r5
  FFF658B9  2166              bne.b   loc_FFF6591F  ; XREF OUT: 0xFFF6591F:loc_FFF6591F
  FFF658BB  FB12E478F8FF      mov.l   #unk_FFF878E4, r1  ; XREF OUT: 0xFFF878E4:unk_FFF878E4
  FFF658C1  EF12              mov.l   r1, r2
  FFF658C3  6603              mov.l   #0, r3
loc_FFF658C5:
  ; XREF IN: 0xFFF6591D(Code_Near_Jump)
  FFF658C5  EC24              mov.l   [r2], r4
  FFF658C7  5845              movu.b  [r4], r5
  FFF658C9  6105              cmp     #0, r5
  FFF658CB  2049              beq.b   loc_FFF65914  ; XREF OUT: 0xFFF65914:loc_FFF65914
  FFF658CD  6C33              shll    #3, r3
  FFF658CF  6241              add     #4, r1
  FFF658D1  FEC311            movu.b  [r3, r1], r1
  FFF658D4  755133            cmp     #33h, r1 ; '3'
  FFF658D7  211A              bne.b   loc_FFF658F1  ; XREF OUT: 0xFFF658F1:loc_FFF658F1
  FFF658D9  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF658DF  B94D              movu.w  0Ah[r4], r5
  FFF658E1  75553C            cmp     #3Ch, r5 ; '<'
  FFF658E4  16                beq.s   loc_FFF658EA  ; XREF OUT: 0xFFF658EA:loc_FFF658EA
  FFF658E5  755538            cmp     #38h, r5 ; '8'
  FFF658E8  16                beq.s   loc_FFF658EE  ; XREF OUT: 0xFFF658EE:loc_FFF658EE
  FFF658E9  08                bra.s   loc_FFF658F1  ; XREF OUT: 0xFFF658F1:loc_FFF658F1
loc_FFF658EA:
  ; XREF IN: 0xFFF658E4(Code_Near_Jump)
  FFF658EA  754134            mov.l   #34h, r1 ; '4'
  FFF658ED  0C                bra.s   loc_FFF658F1  ; XREF OUT: 0xFFF658F1:loc_FFF658F1
loc_FFF658EE:
  ; XREF IN: 0xFFF658E8(Code_Near_Jump)
  FFF658EE  754135            mov.l   #35h, r1 ; '5'
loc_FFF658F1:
  ; XREF IN: 0xFFF658D7(Code_Near_Jump), 0xFFF658E9(Code_Near_Jump), 0xFFF658ED(Code_Near_Jump)
  FFF658F1  FB327F58F6FF      mov.l   #sub_FFF6587F, r3  ; XREF OUT: 0xFFF6587F:sub_FFF6587F
  FFF658F7  6602              mov.l   #0, r2
  FFF658F9  5B66              movu.b  r6, r6
  FFF658FB  05B3B6FA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF658FF  6106              cmp     #0, r6
  FFF65901  10                beq.s   loc_FFF65909  ; XREF OUT: 0xFFF65909:loc_FFF65909
  FFF65902  754110            mov.l   #10h, r1
  FFF65905  05CB02FA          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF65909:
  ; XREF IN: 0xFFF65901(Code_Near_Jump)
  FFF65909  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6590F  F054              bset    #4, [r5].b
  FFF65911  3F6601            rtsd    #4, r6-r6
loc_FFF65914:
  ; XREF IN: 0xFFF658CB(Code_Near_Jump)
  FFF65914  6213              add     #1, r3
  FFF65916  5B33              movu.b  r3, r3
  FFF65918  6282              add     #8, r2
  FFF6591A  755310            cmp     #10h, r3
  FFF6591D  29A8              blt.b   loc_FFF658C5  ; XREF OUT: 0xFFF658C5:loc_FFF658C5
loc_FFF6591F:
  ; XREF IN: 0xFFF658A2(Code_Near_Jump), 0xFFF658AD(Code_Near_Jump), 0xFFF658B9(Code_Near_Jump)
  FFF6591F  3F6601            rtsd    #4, r6-r6
