; ============================================================================
; Function: sub_FFF70CA4
; Address:  0xFFF70CA4 - 0xFFF70D83 (size=223 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70C71 (sub_FFF70B3A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF70D83 (sub_FFF70D83) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70CA4:
  ; XREF IN: 0xFFF70C71(Code_Near_Call)
  FFF70CA4  6E68              pushm   r6-r8
  FFF70CA6  5B18              movu.b  r1, r8
  FFF70CA8  EF85              mov.l   r8, r5
  FFF70CAA  FB72C02B0000      mov.l   #byte_2BC0, r7  ; XREF OUT: 0x00002BC0:byte_2BC0
  FFF70CB0  751514            mul     #14h, r5
  FFF70CB3  4B57              add     r5, r7
  FFF70CB5  5825              movu.b  [r2], r5
  FFF70CB7  EF26              mov.l   r2, r6
  FFF70CB9  FD78C5C000        tst     #0C0h, r5
  FFF70CBE  12                beq.s   loc_FFF70CC8  ; XREF OUT: 0xFFF70CC8:loc_FFF70CC8
  FFF70CBF  FB120060A1C0      mov.l   #-3F5EA000h, r1
  FFF70CC5  38B400            bra.w   loc_FFF70D79  ; XREF OUT: 0xFFF70D79:loc_FFF70D79
loc_FFF70CC8:
  ; XREF IN: 0xFFF70CBE(Code_Near_Jump)
  FFF70CC8  B16C              movu.b  5[r6], r4
  FFF70CCA  64F4              and     #0Fh, r4
  FFF70CCC  6184              cmp     #8, r4
  FFF70CCE  2405              bgtu.b  loc_FFF70CD3  ; XREF OUT: 0xFFF70CD3:loc_FFF70CD3
  FFF70CD0  38A300            bra.w   loc_FFF70D73  ; XREF OUT: 0xFFF70D73:loc_FFF70D73
loc_FFF70CD3:
  ; XREF IN: 0xFFF70CCE(Code_Near_Jump)
  FFF70CD3  61C4              cmp     #0Ch, r4
  FFF70CD5  2305              bltu.b  loc_FFF70CDA  ; XREF OUT: 0xFFF70CDA:loc_FFF70CDA
  FFF70CD7  389C00            bra.w   loc_FFF70D73  ; XREF OUT: 0xFFF70D73:loc_FFF70D73
loc_FFF70CDA:
  ; XREF IN: 0xFFF70CD5(Code_Near_Jump)
  FFF70CDA  B1E5              movu.b  6[r6], r5
  FFF70CDC  B1EB              movu.b  7[r6], r3
  FFF70CDE  6CA5              shll    #0Ah, r5
  FFF70CE0  6C23              shll    #2, r3
  FFF70CE2  FF5F53            or      r5, r3, r15
  FFF70CE5  B263              movu.b  8[r6], r3
  FFF70CE7  B2E5              movu.b  0Ah[r6], r5
  FFF70CE9  6863              shlr    #6, r3
  FFF70CEB  573F              or      r3, r15
  FFF70CED  B26B              movu.b  9[r6], r3
  FFF70CEF  6875              shlr    #7, r5
  FFF70CF1  FDC132            shll    #1, r3, r2
  FFF70CF4  5752              or      r5, r2
  FFF70CF6  6472              and     #7, r2
  FFF70CF8  762FFF0F          and     #0FFFh, r15
  FFF70CFC  FB120070A1C0      mov.l   #-3F5E9000h, r1
  FFF70D02  6182              cmp     #8, r2
  FFF70D04  2275              bgeu.b  loc_FFF70D79  ; XREF OUT: 0xFFF70D79:loc_FFF70D79
  FFF70D06  71F101            add     #1, r15, r1
  FFF70D09  661F              mov.l   #1, r15
  FFF70D0B  6222              add     #2, r2
  FFF70D0D  EFF5              mov.l   r15, r5
  FFF70D0F  FD6225            shll    r2, r5
  FFF70D12  FD624F            shll    r4, r15
  FFF70D15  FF3315            mul     r1, r5, r3
  FFF70D18  EFF5              mov.l   r15, r5
  FFF70D1A  4F53              mul     r5, r3
  FFF70D1C  A0F3              mov.l   r3, 8[r7]
  FFF70D1E  FB120076A1C0      mov.l   #-3F5E8A00h, r1
  FFF70D24  6103              cmp     #0, r3
  FFF70D26  2053              beq.b   loc_FFF70D79  ; XREF OUT: 0xFFF70D79:loc_FFF70D79
  FFF70D28  6893              shlr    #9, r3
  FFF70D2A  6013              sub     #1, r3
  FFF70D2C  A0FB              mov.l   r3, 0Ch[r7]
  FFF70D2E  B06D              movu.b  1[r6], r5
  FFF70D30  EF81              mov.l   r8, r1
  FFF70D32  D375              mov.w   r5, [r7]
  FFF70D34  B0E5              movu.b  2[r6], r5
  FFF70D36  751564            mul     #64h, r5 ; 'd'
  FFF70D39  5F54              movu.w  r5, r4
  FFF70D3B  6214              add     #1, r4
  FFF70D3D  63A4              mul     #0Ah, r4
  FFF70D3F  907D              mov.w   r5, 2[r7]
  FFF70D41  A07C              mov.l   r4, 4[r7]
  FFF70D43  B3E5              movu.b  0Eh[r6], r5
  FFF70D45  FB62B22B0100      mov.l   #byte_12BB2, r6  ; XREF OUT: 0x00012BB2:byte_12BB2
  FFF70D4B  6A45              shar    #4, r5
  FFF70D4D  6435              and     #3, r5
  FFF70D4F  8475              mov.b   r5, 10h[r7]
  FFF70D51  393200            bsr.w   sub_FFF70D83  ; XREF OUT: 0xFFF70D83:sub_FFF70D83
  FFF70D54  B475              movu.b  10h[r7], r5
  FFF70D56  4B86              add     r8, r6
  FFF70D58  C361              mov.b   r1, [r6]
  FFF70D5A  6105              cmp     #0, r5
  FFF70D5C  15                beq.s   loc_FFF70D61  ; XREF OUT: 0xFFF70D61:loc_FFF70D61
  FFF70D5D  7811              bset    #1, r1
  FFF70D5F  C361              mov.b   r1, [r6]
loc_FFF70D61:
  ; XREF IN: 0xFFF70D5C(Code_Near_Jump)
  FFF70D61  FB52EA880000      mov.l   #byte_88EA, r5  ; XREF OUT: 0x000088EA:byte_88EA
  FFF70D67  FB4A0002          mov.l   #200h, r4
  FFF70D6B  FE1854            mov.w   r4, [r8, r5]
  FFF70D6E  6601              mov.l   #0, r1
  FFF70D70  3F6803            rtsd    #0Ch, r6-r8
loc_FFF70D73:
  ; XREF IN: 0xFFF70CD0(Code_Near_Jump), 0xFFF70CD7(Code_Near_Jump)
  FFF70D73  FB120068A1C0      mov.l   #-3F5E9800h, r1
loc_FFF70D79:
  ; XREF IN: 0xFFF70CC5(Code_Near_Jump), 0xFFF70D04(Code_Near_Jump), 0xFFF70D26(Code_Near_Jump)
  FFF70D79  05CCF4FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70D7D  FB16F9            mov.l   #-7, r1
  FFF70D80  3F6803            rtsd    #0Ch, r6-r8
