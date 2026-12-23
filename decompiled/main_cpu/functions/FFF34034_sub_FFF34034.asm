; ============================================================================
; Function: sub_FFF34034
; Address:  0xFFF34034 - 0xFFF34119 (size=229 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF6BB4A (sub_FFF6BB4A) [Code_Near_Call]
;   -> 0xFFF33EE9 (sub_FFF33EE9) [Code_Near_Call]
;   -> 0xFFF33F63 (sub_FFF33F63) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF34034:
  ; XREF IN: 0xFFF81A3C(Data_Offset)
  FFF34034  6E68              pushm   r6-r8
  FFF34036  6080              sub     #8, sp
  FFF34038  6605              mov.l   #0, r5
  FFF3403A  FB82FAB10000      mov.l   #byte_B1FA, r8  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF34040  FB721CB20000      mov.l   #byte_B21C, r7  ; XREF OUT: 0x0000B21C:byte_B21C
  FFF34046  A00D              mov.l   r5, 8+var_4[sp]
  FFF34048  E305              mov.l   r5, 8+var_8[sp]
  FFF3404A  F88418            mov.b   #18h, [r8]
  FFF3404D  C78521            mov.b   r5, 21h[r8]
  FFF34050  C78541            mov.b   r5, 41h[r8]
  FFF34053  EF71              mov.l   r7, r1
  FFF34055  66A3              mov.l   #0Ah, r3
  FFF34057  754220            mov.l   #20h, r2 ; ' '
  FFF3405A  7F88              sstr.b
  FFF3405C  FB6226B20000      mov.l   #byte_B226, r6  ; XREF OUT: 0x0000B226:byte_B226
  FFF34062  EF61              mov.l   r6, r1
  FFF34064  66A3              mov.l   #0Ah, r3
  FFF34066  754220            mov.l   #20h, r2 ; ' '
  FFF34069  7F88              sstr.b
  FFF3406B  FB1230B20000      mov.l   #byte_B230, r1  ; XREF OUT: 0x0000B230:byte_B230
  FFF34071  66B3              mov.l   #0Bh, r3
  FFF34073  754220            mov.l   #20h, r2 ; ' '
  FFF34076  7F88              sstr.b
  FFF34078  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3407E  B94D              movu.w  0Ah[r4], r5
  FFF34080  FB1217B20000      mov.l   #byte_B217, r1  ; XREF OUT: 0x0000B217:byte_B217
  FFF34086  7152DB            add     #-25h, r5, r2
  FFF34089  5F22              movu.w  r2, r2
  FFF3408B  392CA6            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF3408E  6615              mov.l   #1, r5
  FFF34090  C7851F            mov.b   r5, 1Fh[r8]
  FFF34093  C78520            mov.b   r5, 20h[r8]
  FFF34096  EF02              mov.l   sp, r2
  FFF34098  710104            add     #8+var_4, sp, r1
  FFF3409B  05AF7A03          bsr.a   sub_FFF6BB4A  ; XREF OUT: 0xFFF6BB4A:sub_FFF6BB4A
  FFF3409F  A809              mov.l   8+var_4[sp], r1
  FFF340A1  6101              cmp     #0, r1
  FFF340A3  1F                bne.s   loc_FFF340AA  ; XREF OUT: 0xFFF340AA:loc_FFF340AA
  FFF340A4  EC05              mov.l   8+var_8[sp], r5
  FFF340A6  6105              cmp     #0, r5
  FFF340A8  2062              beq.b   loc_FFF3410A  ; XREF OUT: 0xFFF3410A:loc_FFF3410A
loc_FFF340AA:
  ; XREF IN: 0xFFF340A3(Code_Near_Jump)
  FFF340AA  EC03              mov.l   8+var_8[sp], r3
  FFF340AC  7403285C8F02      cmp     #28F5C28h, r3
  FFF340B2  2515              bleu.b  loc_FFF340C7  ; XREF OUT: 0xFFF340C7:loc_FFF340C7
  FFF340B4  EF14              mov.l   r1, r4
  FFF340B6  FD749464          divu    #64h, r4 ; 'd'
  FFF340BA  FD749364          divu    #64h, r3 ; 'd'
  FFF340BE  751464            mul     #64h, r4 ; 'd'
  FFF340C1  FC2734            divu    r3, r4
  FFF340C4  EF45              mov.l   r4, r5
  FFF340C6  09                bra.s   loc_FFF340CF  ; XREF OUT: 0xFFF340CF:loc_FFF340CF
loc_FFF340C7:
  ; XREF IN: 0xFFF340B2(Code_Near_Jump)
  FFF340C7  EF15              mov.l   r1, r5
  FFF340C9  751564            mul     #64h, r5 ; 'd'
  FFF340CC  FC2735            divu    r3, r5
loc_FFF340CF:
  ; XREF IN: 0xFFF340C6(Code_Near_Jump)
  FFF340CF  EF12              mov.l   r1, r2
  FFF340D1  63A2              mul     #0Ah, r2
  FFF340D3  72220004          add     #400h, r2, r2
  FFF340D7  C78521            mov.b   r5, 21h[r8]
  FFF340DA  68B2              shlr    #0Bh, r2
  FFF340DC  EF71              mov.l   r7, r1
  FFF340DE  390BFE            bsr.w   sub_FFF33EE9  ; XREF OUT: 0xFFF33EE9:sub_FFF33EE9
  FFF340E1  EC02              mov.l   8+var_8[sp], r2
  FFF340E3  EF61              mov.l   r6, r1
  FFF340E5  63A2              mul     #0Ah, r2
  FFF340E7  72220004          add     #400h, r2, r2
  FFF340EB  68B2              shlr    #0Bh, r2
  FFF340ED  39FCFD            bsr.w   sub_FFF33EE9  ; XREF OUT: 0xFFF33EE9:sub_FFF33EE9
  FFF340F0  A80D              mov.l   8+var_4[sp], r5
  FFF340F2  FB1230B20000      mov.l   #byte_B230, r1  ; XREF OUT: 0x0000B230:byte_B230
  FFF340F8  6C55              shll    #5, r5
  FFF340FA  7252F401          add     #1F4h, r5, r2
  FFF340FE  FD7892E803        divu    #3E8h, r2
  FFF34103  3960FE            bsr.w   sub_FFF33F63  ; XREF OUT: 0xFFF33F63:sub_FFF33F63
  FFF34106  F9844101          mov.b   #1, 41h[r8]
loc_FFF3410A:
  ; XREF IN: 0xFFF340A8(Code_Near_Jump)
  FFF3410A  FB223CB20000      mov.l   #byte_B23C, r2  ; XREF OUT: 0x0000B23C:byte_B23C
  FFF34110  6601              mov.l   #0, r1
  FFF34112  050D0FFF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF34116  3F6805            rtsd    #14h, r6-r8
