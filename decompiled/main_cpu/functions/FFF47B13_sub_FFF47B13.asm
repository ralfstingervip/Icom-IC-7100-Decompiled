; ============================================================================
; Function: sub_FFF47B13
; Address:  0xFFF47B13 - 0xFFF47C26 (size=312 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF28DDD (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F5A (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290BF (sub_FFF28FBC) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF4694A (sub_FFF4694A) [Code_Near_Call]
;   -> 0xFFF47C26 (sub_FFF47C26) [Code_Near_Call]
;   -> 0xFFF48087 (sub_FFF48087) [Code_Near_Call]
;   -> 0xFFF46A7B (sub_FFF46A7B) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF4A675 (sub_FFF4A675) [Code_Near_Call]
;   -> 0xFFF58381 (sub_FFF58381) [Code_Near_Call]
;   -> 0xFFF4B6C2 (sub_FFF4B6C2) [Code_Near_Call]
;   -> 0xFFF47A83 (sub_FFF47A83) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF47B13..0xFFF47C26 ---
sub_FFF47B13:
  ; XREF IN: 0xFFF28DDD(Code_Near_Call), 0xFFF28F5A(Code_Near_Call), 0xFFF290BF(Code_Near_Call)
  FFF47B13  6E6C              pushm   r6-r12
  FFF47B15  FB924DE20000      mov.l   #byte_E24D, r9  ; XREF OUT: 0x0000E24D:byte_E24D
  FFF47B1B  FBC2D4E60000      mov.l   #byte_E6D4, r12  ; XREF OUT: 0x0000E6D4:byte_E6D4
  FFF47B21  FBB2D4E90000      mov.l   #byte_E9D4, r11  ; XREF OUT: 0x0000E9D4:byte_E9D4
  FFF47B27  FBA2AC390000      mov.l   #byte_39AC, r10  ; XREF OUT: 0x000039AC:byte_39AC
  FFF47B2D  38E100            bra.w   loc_FFF47C0E  ; XREF OUT: 0xFFF47C0E:loc_FFF47C0E
loc_FFF47B30:
  ; XREF IN: 0xFFF47C1E(Code_Near_Jump)
  FFF47B30  FB42A7E10000      mov.l   #byte_E1A7, r4  ; XREF OUT: 0x0000E1A7:byte_E1A7
  FFF47B36  FEC548            movu.b  [r5, r4], r8
  FFF47B39  5894              movu.b  [r9], r4
  FFF47B3B  FB724EE20000      mov.l   #byte_E24E, r7  ; XREF OUT: 0x0000E24E:byte_E24E
  FFF47B41  6215              add     #1, r5
  FFF47B43  FE0478            mov.b   r8, [r4, r7]
  FFF47B46  6214              add     #1, r4
  FFF47B48  C3F5              mov.b   r5, [r15]
  FFF47B4A  5B44              movu.b  r4, r4
  FFF47B4C  5B55              movu.b  r5, r5
  FFF47B4E  C394              mov.b   r4, [r9]
  FFF47B50  755563            cmp     #63h, r5 ; 'c'
  FFF47B53  2B05              ble.b   loc_FFF47B58  ; XREF OUT: 0xFFF47B58:loc_FFF47B58
  FFF47B55  F8F400            mov.b   #0, [r15]
loc_FFF47B58:
  ; XREF IN: 0xFFF47B53(Code_Near_Jump)
  FFF47B58  EF42              mov.l   r4, r2
  FFF47B5A  755454            cmp     #54h, r4 ; 'T'
  FFF47B5D  2B05              ble.b   loc_FFF47B62  ; XREF OUT: 0xFFF47B62:loc_FFF47B62
  FFF47B5F  389A00            bra.w   loc_FFF47BF9  ; XREF OUT: 0xFFF47BF9:loc_FFF47BF9
loc_FFF47B62:
  ; XREF IN: 0xFFF47B5D(Code_Near_Jump)
  FFF47B62  6112              cmp     #1, r2
  FFF47B64  2A05              bgt.b   loc_FFF47B69  ; XREF OUT: 0xFFF47B69:loc_FFF47B69
  FFF47B66  389600            bra.w   loc_FFF47BFC  ; XREF OUT: 0xFFF47BFC:loc_FFF47BFC
loc_FFF47B69:
  ; XREF IN: 0xFFF47B64(Code_Near_Jump)
  FFF47B69  FF2374            add     r7, r4, r3
  FFF47B6C  7135FE            add     #-2, r3, r5
  FFF47B6F  5854              movu.b  [r5], r4
  FFF47B71  61D4              cmp     #0Dh, r4
  FFF47B73  3B8900            bne.w   loc_FFF47BFC  ; XREF OUT: 0xFFF47BFC:loc_FFF47BFC
  FFF47B76  FD3C34            movu.b  [-r3], r4
  FFF47B79  61A4              cmp     #0Ah, r4
  FFF47B7B  3B8100            bne.w   loc_FFF47BFC  ; XREF OUT: 0xFFF47BFC:loc_FFF47BFC
  FFF47B7E  5875              movu.b  [r7], r5
  FFF47B80  755524            cmp     #24h, r5 ; '$'
  FFF47B83  1E                bne.s   loc_FFF47B89  ; XREF OUT: 0xFFF47B89:loc_FFF47B89
  FFF47B84  39A200            bsr.w   sub_FFF47C26  ; XREF OUT: 0xFFF47C26:sub_FFF47C26
  FFF47B87  2E72              bra.b   loc_FFF47BF9  ; XREF OUT: 0xFFF47BF9:loc_FFF47BF9
loc_FFF47B89:
  ; XREF IN: 0xFFF47B83(Code_Near_Jump)
  FFF47B89  FB62A5E10000      mov.l   #byte_E1A5, r6  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF47B8F  F464              btst    #4, [r6].b
  FFF47B91  2066              beq.b   loc_FFF47BF7  ; XREF OUT: 0xFFF47BF7:loc_FFF47BF7
  FFF47B93  75521F            cmp     #1Fh, r2
  FFF47B96  2161              bne.b   loc_FFF47BF7  ; XREF OUT: 0xFFF47BF7:loc_FFF47BF7
  FFF47B98  39EF04            bsr.w   sub_FFF48087  ; XREF OUT: 0xFFF48087:sub_FFF48087
  FFF47B9B  6101              cmp     #0, r1
  FFF47B9D  215A              bne.b   loc_FFF47BF7  ; XREF OUT: 0xFFF47BF7:loc_FFF47BF7
  FFF47B9F  FB12700B0000      mov.l   #byte_B70, r1  ; XREF OUT: 0x00000B70:byte_B70
  FFF47BA5  75432B            mov.l   #2Bh, r3 ; '+'
  FFF47BA8  754220            mov.l   #20h, r2 ; ' '
  FFF47BAB  7F88              sstr.b
  FFF47BAD  FB12700B0000      mov.l   #byte_B70, r1  ; XREF OUT: 0x00000B70:byte_B70
  FFF47BB3  717209            add     #9, r7, r2
  FFF47BB6  754314            mov.l   #14h, r3
  FFF47BB9  7F8F              smovf
  FFF47BBB  FB12480B0000      mov.l   #byte_B48, r1  ; XREF OUT: 0x00000B48:byte_B48
  FFF47BC1  3C1820            mov.b   #20h, 8[r1] ; ' '
  FFF47BC4  EF72              mov.l   r7, r2
  FFF47BC6  6683              mov.l   #8, r3
  FFF47BC8  7F8F              smovf
  FFF47BCA  FBE2D43F0000      mov.l   #byte_3FD4, r14  ; XREF OUT: 0x00003FD4:byte_3FD4
  FFF47BD0  F063              bset    #3, [r6].b
  FFF47BD2  F8E9100E          mov.w   #0E10h, [r14]
  FFF47BD6  39A5EE            bsr.w   sub_FFF46A7B  ; XREF OUT: 0xFFF46A7B:sub_FFF46A7B
  FFF47BD9  F8C401            mov.b   #1, [r12]
  FFF47BDC  052C6200          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF47BE0  58B5              movu.b  [r11], r5
  FFF47BE2  6105              cmp     #0, r5
  FFF47BE4  2113              bne.b   loc_FFF47BF7  ; XREF OUT: 0xFFF47BF7:loc_FFF47BF7
  FFF47BE6  F8B41E            mov.b   #1Eh, [r11]
  FFF47BE9  398C2A            bsr.w   sub_FFF4A675  ; XREF OUT: 0xFFF4A675:sub_FFF4A675
  FFF47BEC  F8C400            mov.b   #0, [r12]
  FFF47BEF  05920701          bsr.a   sub_FFF58381  ; XREF OUT: 0xFFF58381:sub_FFF58381
  FFF47BF3  05CF3A00          bsr.a   sub_FFF4B6C2  ; XREF OUT: 0xFFF4B6C2:sub_FFF4B6C2
loc_FFF47BF7:
  ; XREF IN: 0xFFF47B91(Code_Near_Jump), 0xFFF47B96(Code_Near_Jump), 0xFFF47B9D(Code_Near_Jump), 0xFFF47BE4(Code_Near_Jump)
  FFF47BF7  F06C              bclr    #4, [r6].b
loc_FFF47BF9:
  ; XREF IN: 0xFFF47B5F(Code_Near_Jump), 0xFFF47B87(Code_Near_Jump)
  FFF47BF9  F89400            mov.b   #0, [r9]
loc_FFF47BFC:
  ; XREF IN: 0xFFF47B66(Code_Near_Jump), 0xFFF47B73(Code_Near_Jump), 0xFFF47B7B(Code_Near_Jump)
  FFF47BFC  5CA5              movu.w  [r10], r5
  FFF47BFE  FB42B5E20000      mov.l   #byte_E2B5, r4  ; XREF OUT: 0x0000E2B5:byte_E2B5
  FFF47C04  FE0548            mov.b   r8, [r5, r4]
  FFF47C07  6215              add     #1, r5
  FFF47C09  D3A5              mov.w   r5, [r10]
  FFF47C0B  3978FE            bsr.w   sub_FFF47A83  ; XREF OUT: 0xFFF47A83:sub_FFF47A83
loc_FFF47C0E:
  ; XREF IN: 0xFFF47B2D(Code_Near_Jump)
  FFF47C0E  FBF236E40000      mov.l   #byte_E436, r15  ; XREF OUT: 0x0000E436:byte_E436
  FFF47C14  58F5              movu.b  [r15], r5
  FFF47C16  FBE235E40000      mov.l   #byte_E435, r14  ; XREF OUT: 0x0000E435:byte_E435
  FFF47C1C  44E5              cmp     [r14], r5
  FFF47C1E  3B12FF            bne.w   loc_FFF47B30  ; XREF OUT: 0xFFF47B30:loc_FFF47B30
  FFF47C21  6F6C              popm    r6-r12
  FFF47C23  383BFE            bra.w   loc_FFF47A5E  ; XREF OUT: 0xFFF47A5E:loc_FFF47A5E
; --- Chunk 0xFFF47A5E..0xFFF47A83 ---
loc_FFF47A5E:
  ; XREF IN: 0xFFF47C23(Code_Near_Jump)
  FFF47A5E  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF47A64  F453              btst    #3, [r5].b
  FFF47A66  201C              beq.b   loc_FFF47A82  ; XREF OUT: 0xFFF47A82:loc_FFF47A82
  FFF47A68  FB42D43F0000      mov.l   #byte_3FD4, r4  ; XREF OUT: 0x00003FD4:byte_3FD4
  FFF47A6E  5C44              movu.w  [r4], r4
  FFF47A70  6104              cmp     #0, r4
  FFF47A72  2110              bne.b   loc_FFF47A82  ; XREF OUT: 0xFFF47A82:loc_FFF47A82
  FFF47A74  F05B              bclr    #3, [r5].b
  FFF47A76  39D4EE            bsr.w   sub_FFF4694A  ; XREF OUT: 0xFFF4694A:sub_FFF4694A
  FFF47A79  FB42A00B0000      mov.l   #byte_BA0, r4  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF47A7F  F84401            mov.b   #1, [r4]
loc_FFF47A82:
  ; XREF IN: 0xFFF47A66(Code_Near_Jump), 0xFFF47A72(Code_Near_Jump)
  FFF47A82  02                rts
