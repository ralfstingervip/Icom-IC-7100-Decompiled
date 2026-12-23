; ============================================================================
; Function: sub_FFF2C025
; Address:  0xFFF2C025 - 0xFFF2C0D2 (size=173 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0FCE9 (sub_FFF0FCB8) [Code_Near_Call]
;   <- 0xFFF1FA24 (sub_FFF1FA15) [Code_Near_Call]
;   <- 0xFFF1FA4C (sub_FFF1FA3D) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF1B444 (sub_FFF1B444) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF2BEC1 (sub_FFF2BEC1) [Code_Near_Call]
; ============================================================================

sub_FFF2C025:
  ; XREF IN: 0xFFF0FCE9(Code_Near_Call), 0xFFF1FA24(Code_Near_Call), 0xFFF1FA4C(Code_Near_Call)
  FFF2C025  6E6B              pushm   r6-r11
  FFF2C027  FB4224340000      mov.l   #byte_3424, r4  ; XREF OUT: 0x00003424:byte_3424
  FFF2C02D  5C45              movu.w  [r4], r5
  FFF2C02F  5B11              movu.b  r1, r1
  FFF2C031  6A25              shar    #2, r5
  FFF2C033  5F5F              movu.w  r5, r15
  FFF2C035  5F55              movu.w  r5, r5
  FFF2C037  EF37              mov.l   r3, r7
  FFF2C039  6606              mov.l   #0, r6
  FFF2C03B  6105              cmp     #0, r5
  FFF2C03D  3A9000            beq.w   loc_FFF2C0CD  ; XREF OUT: 0xFFF2C0CD:loc_FFF2C0CD
  FFF2C040  FBB222340000      mov.l   #byte_3422, r11  ; XREF OUT: 0x00003422:byte_3422
  FFF2C046  5CB5              movu.w  [r11], r5
  FFF2C048  FBA2A8360000      mov.l   #byte_36A8, r10  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2C04E  59A305            movu.b  5[r10], r3
  FFF2C051  6A25              shar    #2, r5
  FFF2C053  5F59              movu.w  r5, r9
  FFF2C055  5B28              movu.b  r2, r8
  FFF2C057  7553FF            cmp     #-1, r3
  FFF2C05A  2040              beq.b   loc_FFF2C09A  ; XREF OUT: 0xFFF2C09A:loc_FFF2C09A
  FFF2C05C  6101              cmp     #0, r1
  FFF2C05E  2113              bne.b   loc_FFF2C071  ; XREF OUT: 0xFFF2C071:loc_FFF2C071
  FFF2C060  EF34              mov.l   r3, r4
  FFF2C062  FB52F455F8FF      mov.l   #unk_FFF855F4, r5  ; XREF OUT: 0xFFF855F4:unk_FFF855F4
  FFF2C068  63C4              mul     #0Ch, r4
  FFF2C06A  4B45              add     r4, r5
  FFF2C06C  F55708            btst    #7, 8[r5].b
  FFF2C06F  211D              bne.b   loc_FFF2C08C  ; XREF OUT: 0xFFF2C08C:loc_FFF2C08C
loc_FFF2C071:
  ; XREF IN: 0xFFF2C05E(Code_Near_Jump)
  FFF2C071  6101              cmp     #0, r1
  FFF2C073  2027              beq.b   loc_FFF2C09A  ; XREF OUT: 0xFFF2C09A:loc_FFF2C09A
  FFF2C075  EF35              mov.l   r3, r5
  FFF2C077  FB42F455F8FF      mov.l   #unk_FFF855F4, r4  ; XREF OUT: 0xFFF855F4:unk_FFF855F4
  FFF2C07D  63C5              mul     #0Ch, r5
  FFF2C07F  4B54              add     r5, r4
  FFF2C081  F54608            btst    #6, 8[r4].b
  FFF2C084  2016              beq.b   loc_FFF2C09A  ; XREF OUT: 0xFFF2C09A:loc_FFF2C09A
  FFF2C086  5B77              movu.b  r7, r7
  FFF2C088  6107              cmp     #0, r7
  FFF2C08A  2110              bne.b   loc_FFF2C09A  ; XREF OUT: 0xFFF2C09A:loc_FFF2C09A
loc_FFF2C08C:
  ; XREF IN: 0xFFF2C06F(Code_Near_Jump)
  FFF2C08C  6602              mov.l   #0, r2
  FFF2C08E  EFF3              mov.l   r15, r3
  FFF2C090  EF84              mov.l   r8, r4
  FFF2C092  EF91              mov.l   r9, r1
  FFF2C094  050CEDFE          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF2C098  2E0E              bra.b   loc_FFF2C0A6  ; XREF OUT: 0xFFF2C0A6:loc_FFF2C0A6
loc_FFF2C09A:
  ; XREF IN: 0xFFF2C05A(Code_Near_Jump), 0xFFF2C073(Code_Near_Jump), 0xFFF2C084(Code_Near_Jump), 0xFFF2C08A(Code_Near_Jump)
  FFF2C09A  6602              mov.l   #0, r2
  FFF2C09C  EFF3              mov.l   r15, r3
  FFF2C09E  EF84              mov.l   r8, r4
  FFF2C0A0  EF91              mov.l   r9, r1
  FFF2C0A2  05A2F3FE          bsr.a   sub_FFF1B444  ; XREF OUT: 0xFFF1B444:sub_FFF1B444
loc_FFF2C0A6:
  ; XREF IN: 0xFFF2C098(Code_Near_Jump)
  FFF2C0A6  4791              cmp     r9, r1
  FFF2C0A8  2025              beq.b   loc_FFF2C0CD  ; XREF OUT: 0xFFF2C0CD:loc_FFF2C0CD
  FFF2C0AA  59A505            movu.b  5[r10], r5
  FFF2C0AD  FDC214            shll    #2, r1, r4
  FFF2C0B0  6616              mov.l   #1, r6
  FFF2C0B2  D3B4              mov.w   r4, [r11]
  FFF2C0B4  75555C            cmp     #5Ch, r5 ; '\'
  FFF2C0B7  15                beq.s   loc_FFF2C0BC  ; XREF OUT: 0xFFF2C0BC:loc_FFF2C0BC
  FFF2C0B8  755561            cmp     #61h, r5 ; 'a'
  FFF2C0BB  19                bne.s   loc_FFF2C0C4  ; XREF OUT: 0xFFF2C0C4:loc_FFF2C0C4
loc_FFF2C0BC:
  ; XREF IN: 0xFFF2C0B7(Code_Near_Jump)
  FFF2C0BC  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF2C0C2  D354              mov.w   r4, [r5]
loc_FFF2C0C4:
  ; XREF IN: 0xFFF2C0BB(Code_Near_Jump)
  FFF2C0C4  6601              mov.l   #0, r1
  FFF2C0C6  0593C6FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF2C0CA  39F7FD            bsr.w   sub_FFF2BEC1  ; XREF OUT: 0xFFF2BEC1:sub_FFF2BEC1
loc_FFF2C0CD:
  ; XREF IN: 0xFFF2C03D(Code_Near_Jump), 0xFFF2C0A8(Code_Near_Jump)
  FFF2C0CD  EF61              mov.l   r6, r1
  FFF2C0CF  3F6B06            rtsd    #18h, r6-r11
