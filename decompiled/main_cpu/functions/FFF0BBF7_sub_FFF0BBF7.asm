; ============================================================================
; Function: sub_FFF0BBF7
; Address:  0xFFF0BBF7 - 0xFFF0BD6A (size=371 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BB7A (sub_FFF0BA9F) [Code_Near_Call]
; Callees (18):
;   -> 0xFFF0BBB4 (sub_FFF0BBB4) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF1EC80 (sub_FFF1EC80) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36E17 (sub_FFF36E17) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3E8B4 (sub_FFF3E8B4) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF3E8B1 (sub_FFF3E8B1) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF0BDC3 (sub_FFF0BDC3) [Code_Near_Call]
;   -> 0xFFF2BC7E (sub_FFF2BC7E) [Code_Near_Call]
;   -> 0xFFF0BDAD (sub_FFF0BDAD) [Code_Near_Call]
;   -> 0xFFF0BDFB (sub_FFF0BDFB) [Code_Near_Call]
;   -> 0xFFF0BDF1 (sub_FFF0BDF1) [Code_Near_Call]
; ============================================================================

sub_FFF0BBF7:
  ; XREF IN: 0xFFF0BB7A(Code_Near_Call)
  FFF0BBF7  6E69              pushm   r6-r9
  FFF0BBF9  7100F0            add     #-10h, sp, sp
  FFF0BBFC  FB42F8AA0000      mov.l   #byte_AAF8, r4  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF0BC02  5845              movu.b  [r4], r5
  FFF0BC04  5B16              movu.b  r1, r6
  FFF0BC06  5B28              movu.b  r2, r8
  FFF0BC08  6609              mov.l   #0, r9
  FFF0BC0A  6135              cmp     #3, r5
  FFF0BC0C  2117              bne.b   loc_FFF0BC23  ; XREF OUT: 0xFFF0BC23:loc_FFF0BC23
  FFF0BC0E  FB72E0D4F7FF      mov.l   #unk_FFF7D4E0, r7  ; XREF OUT: 0xFFF7D4E0:unk_FFF7D4E0
  FFF0BC14  6C46              shll    #4, r6
  FFF0BC16  4B67              add     r6, r7
  FFF0BC18  A87D              mov.l   4[r7], r5
  FFF0BC1A  EF81              mov.l   r8, r1
  FFF0BC1C  7F15              jsr     r5
  FFF0BC1E  EF16              mov.l   r1, r6
  FFF0BC20  380B01            bra.w   loc_FFF0BD2B  ; XREF OUT: 0xFFF0BD2B:loc_FFF0BD2B
loc_FFF0BC23:
  ; XREF IN: 0xFFF0BC0C(Code_Near_Jump)
  FFF0BC23  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF0BC29  F457              btst    #7, [r5].b
  FFF0BC2B  210C              bne.b   loc_FFF0BC37  ; XREF OUT: 0xFFF0BC37:loc_FFF0BC37
  FFF0BC2D  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF0BC33  F457              btst    #7, [r5].b
  FFF0BC35  2012              beq.b   loc_FFF0BC47  ; XREF OUT: 0xFFF0BC47:loc_FFF0BC47
loc_FFF0BC37:
  ; XREF IN: 0xFFF0BC2B(Code_Near_Jump)
  FFF0BC37  FB52E0D4F7FF      mov.l   #unk_FFF7D4E0, r5  ; XREF OUT: 0xFFF7D4E0:unk_FFF7D4E0
  FFF0BC3D  FDC464            shll    #4, r6, r4
  FFF0BC40  4B45              add     r4, r5
  FFF0BC42  F455              btst    #5, [r5].b
  FFF0BC44  3A0D01            beq.w   loc_FFF0BD51  ; XREF OUT: 0xFFF0BD51:loc_FFF0BD51
loc_FFF0BC47:
  ; XREF IN: 0xFFF0BC35(Code_Near_Jump)
  FFF0BC47  EF61              mov.l   r6, r1
  FFF0BC49  396BFF            bsr.w   sub_FFF0BBB4  ; XREF OUT: 0xFFF0BBB4:sub_FFF0BBB4
  FFF0BC4C  6101              cmp     #0, r1
  FFF0BC4E  3B0301            bne.w   loc_FFF0BD51  ; XREF OUT: 0xFFF0BD51:loc_FFF0BD51
  FFF0BC51  05742803          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF0BC55  6101              cmp     #0, r1
  FFF0BC57  3BFA00            bne.w   loc_FFF0BD51  ; XREF OUT: 0xFFF0BD51:loc_FFF0BD51
  FFF0BC5A  6611              mov.l   #1, r1
  FFF0BC5C  05243001          bsr.a   sub_FFF1EC80  ; XREF OUT: 0xFFF1EC80:sub_FFF1EC80
  FFF0BC60  0576B102          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF0BC64  FDC467            shll    #4, r6, r7
  FFF0BC67  6101              cmp     #0, r1
  FFF0BC69  200F              beq.b   loc_FFF0BC78  ; XREF OUT: 0xFFF0BC78:loc_FFF0BC78
  FFF0BC6B  05ACB102          bsr.a   sub_FFF36E17  ; XREF OUT: 0xFFF36E17:sub_FFF36E17
  FFF0BC6F  6101              cmp     #0, r1
  FFF0BC71  13                beq.s   loc_FFF0BC74  ; XREF OUT: 0xFFF0BC74:loc_FFF0BC74
  FFF0BC72  6619              mov.l   #1, r9
loc_FFF0BC74:
  ; XREF IN: 0xFFF0BC71(Code_Near_Jump)
  FFF0BC74  059CB002          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
loc_FFF0BC78:
  ; XREF IN: 0xFFF0BC69(Code_Near_Jump)
  FFF0BC78  053C2C03          bsr.a   sub_FFF3E8B4  ; XREF OUT: 0xFFF3E8B4:sub_FFF3E8B4
  FFF0BC7C  FB22ADD50000      mov.l   #byte_D5AD, r2  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF0BC82  5824              movu.b  [r2], r4
  FFF0BC84  C301              mov.b   r1, 10h+var_10[sp]
  FFF0BC86  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0BC8C  751424            mul     #24h, r4 ; '$'
  FFF0BC8F  4B45              add     r4, r5
  FFF0BC91  6215              add     #1, r5
  FFF0BC93  EC51              mov.l   [r5], r1
  FFF0BC95  05403803          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF0BC99  FB52E0D4F7FF      mov.l   #unk_FFF7D4E0, r5  ; XREF OUT: 0xFFF7D4E0:unk_FFF7D4E0
  FFF0BC9F  4B57              add     r5, r7
  FFF0BCA1  A87C              mov.l   4[r7], r4
  FFF0BCA3  8101              mov.b   r1, 10h+var_C[sp]
  FFF0BCA5  EF81              mov.l   r8, r1
  FFF0BCA7  7F14              jsr     r4
  FFF0BCA9  EF16              mov.l   r1, r6
  FFF0BCAB  05062C03          bsr.a   sub_FFF3E8B1  ; XREF OUT: 0xFFF3E8B1:sub_FFF3E8B1
  FFF0BCAF  05052C03          bsr.a   sub_FFF3E8B4  ; XREF OUT: 0xFFF3E8B4:sub_FFF3E8B4
  FFF0BCB3  FB22ADD50000      mov.l   #byte_D5AD, r2  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF0BCB9  5825              movu.b  [r2], r5
  FFF0BCBB  8201              mov.b   r1, 10h+var_8[sp]
  FFF0BCBD  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF0BCC3  751524            mul     #24h, r5 ; '$'
  FFF0BCC6  4B54              add     r5, r4
  FFF0BCC8  EC41              mov.l   [r4], r1
  FFF0BCCA  050B3803          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF0BCCE  8301              mov.b   r1, 10h+var_4[sp]
  FFF0BCD0  B104              movu.b  10h+var_C[sp], r4
  FFF0BCD2  45040C            cmp     10h+var_4[sp], r4
  FFF0BCD5  200F              beq.b   loc_FFF0BCE4  ; XREF OUT: 0xFFF0BCE4:loc_FFF0BCE4
  FFF0BCD7  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0BCDD  B93D              movu.w  0Ah[r3], r5
  FFF0BCDF  7555C5            cmp     #-3Bh, r5
  FFF0BCE2  203D              beq.b   loc_FFF0BD1F  ; XREF OUT: 0xFFF0BD1F:loc_FFF0BD1F
loc_FFF0BCE4:
  ; XREF IN: 0xFFF0BCD5(Code_Near_Jump)
  FFF0BCE4  5804              movu.b  10h+var_10[sp], r4
  FFF0BCE6  450408            cmp     10h+var_8[sp], r4
  FFF0BCE9  2042              beq.b   loc_FFF0BD2B  ; XREF OUT: 0xFFF0BD2B:loc_FFF0BD2B
  FFF0BCEB  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0BCF1  B93D              movu.w  0Ah[r3], r5
  FFF0BCF3  755569            cmp     #69h, r5 ; 'i'
  FFF0BCF6  2112              bne.b   loc_FFF0BD08  ; XREF OUT: 0xFFF0BD08:loc_FFF0BD08
  FFF0BCF8  05565300          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0BCFC  05E2B602          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF0BD00  6601              mov.l   #0, r1
  FFF0BD02  05ABFB01          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF0BD06  2E25              bra.b   loc_FFF0BD2B  ; XREF OUT: 0xFFF0BD2B:loc_FFF0BD2B
loc_FFF0BD08:
  ; XREF IN: 0xFFF0BCF6(Code_Near_Jump)
  FFF0BD08  755526            cmp     #26h, r5 ; '&'
  FFF0BD0B  2120              bne.b   loc_FFF0BD2B  ; XREF OUT: 0xFFF0BD2B:loc_FFF0BD2B
  FFF0BD0D  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF0BD13  5C45              movu.w  [r4], r5
  FFF0BD15  7555E1            cmp     #-1Fh, r5
  FFF0BD18  2913              blt.b   loc_FFF0BD2B  ; XREF OUT: 0xFFF0BD2B:loc_FFF0BD2B
  FFF0BD1A  7555F2            cmp     #-0Eh, r5
  FFF0BD1D  2A0E              bgt.b   loc_FFF0BD2B  ; XREF OUT: 0xFFF0BD2B:loc_FFF0BD2B
loc_FFF0BD1F:
  ; XREF IN: 0xFFF0BCE2(Code_Near_Jump)
  FFF0BD1F  052F5300          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0BD23  05BBB602          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF0BD27  05480203          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF0BD2B:
  ; XREF IN: 0xFFF0BC20(Code_Near_Jump), 0xFFF0BCE9(Code_Near_Jump), 0xFFF0BD06(Code_Near_Jump), 0xFFF0BD0B(Code_Near_Jump), 0xFFF0BD18(Code_Near_Jump), 0xFFF0BD1D(Code_Near_Jump)
  FFF0BD2B  6106              cmp     #0, r6
  FFF0BD2D  2126              bne.b   loc_FFF0BD53  ; XREF OUT: 0xFFF0BD53:loc_FFF0BD53
  FFF0BD2F  399400            bsr.w   sub_FFF0BDC3  ; XREF OUT: 0xFFF0BDC3:sub_FFF0BDC3
  FFF0BD32  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0BD38  B93D              movu.w  0Ah[r3], r5
  FFF0BD3A  755526            cmp     #26h, r5 ; '&'
  FFF0BD3D  19                bne.s   loc_FFF0BD46  ; XREF OUT: 0xFFF0BD46:loc_FFF0BD46
  FFF0BD3E  6612              mov.l   #1, r2
  FFF0BD40  6601              mov.l   #0, r1
  FFF0BD42  053CFF01          bsr.a   sub_FFF2BC7E  ; XREF OUT: 0xFFF2BC7E:sub_FFF2BC7E
loc_FFF0BD46:
  ; XREF IN: 0xFFF0BD3D(Code_Near_Jump)
  FFF0BD46  F471              btst    #1, [r7].b
  FFF0BD48  201F              beq.b   loc_FFF0BD67  ; XREF OUT: 0xFFF0BD67:loc_FFF0BD67
  FFF0BD4A  05045300          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0BD4E  3F6908            rtsd    #20h, r6-r9 ; ' '
loc_FFF0BD51:
  ; XREF IN: 0xFFF0BC44(Code_Near_Jump), 0xFFF0BC4E(Code_Near_Jump), 0xFFF0BC57(Code_Near_Jump)
  FFF0BD51  6626              mov.l   #2, r6
loc_FFF0BD53:
  ; XREF IN: 0xFFF0BD2D(Code_Near_Jump)
  FFF0BD53  6109              cmp     #0, r9
  FFF0BD55  15                beq.s   loc_FFF0BD5A  ; XREF OUT: 0xFFF0BD5A:loc_FFF0BD5A
  FFF0BD56  395700            bsr.w   sub_FFF0BDAD  ; XREF OUT: 0xFFF0BDAD:sub_FFF0BDAD
  FFF0BD59  08                bra.s   loc_FFF0BD61  ; XREF OUT: 0xFFF0BD61:loc_FFF0BD61
loc_FFF0BD5A:
  ; XREF IN: 0xFFF0BD55(Code_Near_Jump)
  FFF0BD5A  6116              cmp     #1, r6
  FFF0BD5C  15                beq.s   loc_FFF0BD61  ; XREF OUT: 0xFFF0BD61:loc_FFF0BD61
  FFF0BD5D  399E00            bsr.w   sub_FFF0BDFB  ; XREF OUT: 0xFFF0BDFB:sub_FFF0BDFB
  FFF0BD60  0F                bra.s   loc_FFF0BD67  ; XREF OUT: 0xFFF0BD67:loc_FFF0BD67
loc_FFF0BD61:
  ; XREF IN: 0xFFF0BD59(Code_Near_Jump), 0xFFF0BD5C(Code_Near_Jump)
  FFF0BD61  399000            bsr.w   sub_FFF0BDF1  ; XREF OUT: 0xFFF0BDF1:sub_FFF0BDF1
  FFF0BD64  3F6908            rtsd    #20h, r6-r9 ; ' '
loc_FFF0BD67:
  ; XREF IN: 0xFFF0BD48(Code_Near_Jump), 0xFFF0BD60(Code_Near_Jump)
  FFF0BD67  3F6908            rtsd    #20h, r6-r9
