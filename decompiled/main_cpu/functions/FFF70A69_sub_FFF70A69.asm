; ============================================================================
; Function: sub_FFF70A69
; Address:  0xFFF70A69 - 0xFFF70B3A (size=209 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF70A32 (sub_FFF70974) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF70A69:
  ; XREF IN: 0xFFF70A32(Code_Near_Call)
  FFF70A69  6E67              pushm   r6-r7
  FFF70A6B  5B17              movu.b  r1, r7
  FFF70A6D  B12B              movu.b  5[r2], r3
  FFF70A6F  EF75              mov.l   r7, r5
  FFF70A71  FB62C02B0000      mov.l   #byte_2BC0, r6  ; XREF OUT: 0x00002BC0:byte_2BC0
  FFF70A77  751514            mul     #14h, r5
  FFF70A7A  64F3              and     #0Fh, r3
  FFF70A7C  EF2F              mov.l   r2, r15
  FFF70A7E  4B56              add     r5, r6
  FFF70A80  6183              cmp     #8, r3
  FFF70A82  2405              bgtu.b  loc_FFF70A87  ; XREF OUT: 0xFFF70A87:loc_FFF70A87
  FFF70A84  38A600            bra.w   loc_FFF70B2A  ; XREF OUT: 0xFFF70B2A:loc_FFF70B2A
loc_FFF70A87:
  ; XREF IN: 0xFFF70A82(Code_Near_Jump)
  FFF70A87  61C3              cmp     #0Ch, r3
  FFF70A89  2305              bltu.b  loc_FFF70A8E  ; XREF OUT: 0xFFF70A8E:loc_FFF70A8E
  FFF70A8B  389F00            bra.w   loc_FFF70B2A  ; XREF OUT: 0xFFF70B2A:loc_FFF70B2A
loc_FFF70A8E:
  ; XREF IN: 0xFFF70A89(Code_Near_Jump)
  FFF70A8E  59F506            movu.b  6[r15], r5
  FFF70A91  59F407            movu.b  7[r15], r4
  FFF70A94  6CA5              shll    #0Ah, r5
  FFF70A96  6C24              shll    #2, r4
  FFF70A98  FF5154            or      r5, r4, r1
  FFF70A9B  59F408            movu.b  8[r15], r4
  FFF70A9E  59F509            movu.b  9[r15], r5
  FFF70AA1  6864              shlr    #6, r4
  FFF70AA3  5741              or      r4, r1
  FFF70AA5  59F40A            movu.b  0Ah[r15], r4
  FFF70AA8  6C15              shll    #1, r5
  FFF70AAA  6874              shlr    #7, r4
  FFF70AAC  5754              or      r5, r4
  FFF70AAE  6474              and     #7, r4
  FFF70AB0  7621FF0F          and     #0FFFh, r1
  FFF70AB4  6184              cmp     #8, r4
  FFF70AB6  230A              bltu.b  loc_FFF70AC0  ; XREF OUT: 0xFFF70AC0:loc_FFF70AC0
  FFF70AB8  FB1200E680C0      mov.l   #-3F7F1A00h, r1
  FFF70ABE  2E72              bra.b   loc_FFF70B30  ; XREF OUT: 0xFFF70B30:loc_FFF70B30
loc_FFF70AC0:
  ; XREF IN: 0xFFF70AB6(Code_Near_Jump)
  FFF70AC0  711201            add     #1, r1, r2
  FFF70AC3  6611              mov.l   #1, r1
  FFF70AC5  6224              add     #2, r4
  FFF70AC7  EF15              mov.l   r1, r5
  FFF70AC9  FD6245            shll    r4, r5
  FFF70ACC  FD6231            shll    r3, r1
  FFF70ACF  FF3425            mul     r2, r5, r4
  FFF70AD2  EF15              mov.l   r1, r5
  FFF70AD4  4F54              mul     r5, r4
  FFF70AD6  A0E4              mov.l   r4, 8[r6]
  FFF70AD8  6104              cmp     #0, r4
  FFF70ADA  19                bne.s   loc_FFF70AE3  ; XREF OUT: 0xFFF70AE3:loc_FFF70AE3
  FFF70ADB  FB1200ED80C0      mov.l   #-3F7F1300h, r1
  FFF70AE1  2E4F              bra.b   loc_FFF70B30  ; XREF OUT: 0xFFF70B30:loc_FFF70B30
loc_FFF70AE3:
  ; XREF IN: 0xFFF70ADA(Code_Near_Jump)
  FFF70AE3  6894              shlr    #9, r4
  FFF70AE5  6014              sub     #1, r4
  FFF70AE7  A0EC              mov.l   r4, 0Ch[r6]
  FFF70AE9  59F501            movu.b  1[r15], r5
  FFF70AEC  D365              mov.w   r5, [r6]
  FFF70AEE  59F502            movu.b  2[r15], r5
  FFF70AF1  751564            mul     #64h, r5 ; 'd'
  FFF70AF4  5F54              movu.w  r5, r4
  FFF70AF6  6214              add     #1, r4
  FFF70AF8  63A4              mul     #0Ah, r4
  FFF70AFA  906D              mov.w   r5, 2[r6]
  FFF70AFC  A06C              mov.l   r4, 4[r6]
  FFF70AFE  59F40E            movu.b  0Eh[r15], r4
  FFF70B01  FB52B22B0100      mov.l   #byte_12BB2, r5  ; XREF OUT: 0x00012BB2:byte_12BB2
  FFF70B07  6A44              shar    #4, r4
  FFF70B09  6434              and     #3, r4
  FFF70B0B  4B75              add     r7, r5
  FFF70B0D  8464              mov.b   r4, 10h[r6]
  FFF70B0F  F85400            mov.b   #0, [r5]
  FFF70B12  6104              cmp     #0, r4
  FFF70B14  14                beq.s   loc_FFF70B18  ; XREF OUT: 0xFFF70B18:loc_FFF70B18
  FFF70B15  F85402            mov.b   #2, [r5]
loc_FFF70B18:
  ; XREF IN: 0xFFF70B14(Code_Near_Jump)
  FFF70B18  FB52EA880000      mov.l   #byte_88EA, r5  ; XREF OUT: 0x000088EA:byte_88EA
  FFF70B1E  FB4A0002          mov.l   #200h, r4
  FFF70B22  FE1754            mov.w   r4, [r7, r5]
  FFF70B25  6601              mov.l   #0, r1
  FFF70B27  3F6702            rtsd    #8, r6-r7
loc_FFF70B2A:
  ; XREF IN: 0xFFF70A84(Code_Near_Jump), 0xFFF70A8B(Code_Near_Jump)
  FFF70B2A  FB1200DD80C0      mov.l   #-3F7F2300h, r1
loc_FFF70B30:
  ; XREF IN: 0xFFF70ABE(Code_Near_Jump), 0xFFF70AE1(Code_Near_Jump)
  FFF70B30  0515F7FF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF70B34  FB16F9            mov.l   #-7, r1
  FFF70B37  3F6702            rtsd    #8, r6-r7
