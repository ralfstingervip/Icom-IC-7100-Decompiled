; ============================================================================
; Function: sub_FFF29D18
; Address:  0xFFF29D18 - 0xFFF29D98 (size=128 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0DCAE (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E2F7 (sub_FFF0C94B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF29C9F (sub_FFF29C9F) [Code_Near_Call]
;   -> 0xFFF29D98 (sub_FFF29D98) [Code_Near_Call]
; ============================================================================

sub_FFF29D18:
  ; XREF IN: 0xFFF0DCAE(Code_Near_Call), 0xFFF0E2F7(Code_Near_Call)
  FFF29D18  6E67              pushm   r6-r7
  FFF29D1A  7100C0            add     #-40h, sp, sp
  FFF29D1D  E4100E            mov.l   [r1], 40h+var_8[sp]
  FFF29D20  E510010F          mov.l   4[r1], 40h+var_4[sp]
  FFF29D24  EC15              mov.l   [r1], r5
  FFF29D26  EF17              mov.l   r1, r7
  FFF29D28  6835              shlr    #3, r5
  FFF29D2A  75253F            and     #3Fh, r5 ; '?'
  FFF29D2D  754378            mov.l   #78h, r3 ; 'x'
  FFF29D30  755538            cmp     #38h, r5 ; '8'
  FFF29D33  2205              bgeu.b  loc_FFF29D38  ; XREF OUT: 0xFFF29D38:loc_FFF29D38
  FFF29D35  754338            mov.l   #38h, r3 ; '8'
loc_FFF29D38:
  ; XREF IN: 0xFFF29D33(Code_Near_Jump)
  FFF29D38  4353              sub     r5, r3
  FFF29D3A  FB226BC2F9FF      mov.l   #unk_FFF9C26B, r2  ; XREF OUT: 0xFFF9C26B:unk_FFF9C26B
  FFF29D40  EF71              mov.l   r7, r1
  FFF29D42  395DFF            bsr.w   sub_FFF29C9F  ; XREF OUT: 0xFFF29C9F:sub_FFF29C9F
  FFF29D45  717318            add     #18h, r7, r3
  FFF29D48  66E1              mov.l   #0Eh, r1
  FFF29D4A  EF02              mov.l   sp, r2
loc_FFF29D4C:
  ; XREF IN: 0xFFF29D65(Code_Near_Jump)
  FFF29D4C  B0BC              movu.b  3[r3], r4
  FFF29D4E  B0B5              movu.b  2[r3], r5
  FFF29D50  6D84              shll    #18h, r4
  FFF29D52  6D05              shll    #10h, r5
  FFF29D54  5754              or      r5, r4
  FFF29D56  B03D              movu.b  1[r3], r5
  FFF29D58  6C85              shll    #8, r5
  FFF29D5A  5754              or      r5, r4
  FFF29D5C  5434              or      [r3], r4
  FFF29D5E  FD2224            mov.l   r4, [r2+]
  FFF29D61  6243              add     #4, r3
  FFF29D63  6011              sub     #1, r1
  FFF29D65  21E7              bne.b   loc_FFF29D4C  ; XREF OUT: 0xFFF29D4C:loc_FFF29D4C
  FFF29D67  717608            add     #8, r7, r6
  FFF29D6A  EF02              mov.l   sp, r2
  FFF29D6C  EF61              mov.l   r6, r1
  FFF29D6E  392A00            bsr.w   sub_FFF29D98  ; XREF OUT: 0xFFF29D98:sub_FFF29D98
  FFF29D71  6642              mov.l   #4, r2
  FFF29D73  EF64              mov.l   r6, r4
  FFF29D75  717358            add     #58h, r7, r3 ; 'X'
loc_FFF29D78:
  ; XREF IN: 0xFFF29D93(Code_Near_Jump)
  FFF29D78  EC45              mov.l   [r4], r5
  FFF29D7A  C335              mov.b   r5, [r3]
  FFF29D7C  EC45              mov.l   [r4], r5
  FFF29D7E  6885              shlr    #8, r5
  FFF29D80  803D              mov.b   r5, 1[r3]
  FFF29D82  EC45              mov.l   [r4], r5
  FFF29D84  6905              shlr    #10h, r5
  FFF29D86  80B5              mov.b   r5, 2[r3]
  FFF29D88  FD2A45            mov.l   [r4+], r5
  FFF29D8B  6985              shlr    #18h, r5
  FFF29D8D  80BD              mov.b   r5, 3[r3]
  FFF29D8F  6243              add     #4, r3
  FFF29D91  6012              sub     #1, r2
  FFF29D93  21E5              bne.b   loc_FFF29D78  ; XREF OUT: 0xFFF29D78:loc_FFF29D78
  FFF29D95  3F6712            rtsd    #48h, r6-r7
