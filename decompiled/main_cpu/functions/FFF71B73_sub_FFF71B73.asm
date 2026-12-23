; ============================================================================
; Function: sub_FFF71B73
; Address:  0xFFF71B73 - 0xFFF71CE0 (size=365 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF65076 (sub_FFF6505E) [Code_Near_Call]
;   <- 0xFFF71B6E (sub_FFF71B6A) [Code_Near_Call]
;   <- 0xFFF7A5C2 (sub_FFF7A5C2) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF71ADE (sub_FFF71ADE) [Code_Near_Call]
;   -> 0xFFF71B2E (sub_FFF71B2E) [Code_Near_Call]
; ============================================================================

sub_FFF71B73:
  ; XREF IN: 0xFFF65076(Code_Near_Call), 0xFFF71B6E(Code_Near_Call), 0xFFF7A5C2(Code_Near_Jump)
  FFF71B73  7EA6              push.l  r6
  FFF71B75  FD3815            movu.b  [r1+], r5
  FFF71B78  EF26              mov.l   r2, r6
  FFF71B7A  715200            add     #0, r5, r2
  FFF71B7D  3A5B01            beq.w   loc_FFF71CD8  ; XREF OUT: 0xFFF71CD8:loc_FFF71CD8
  FFF71B80  755280            cmp     #-80h, r2
  FFF71B83  2806              bge.b   loc_FFF71B89  ; XREF OUT: 0xFFF71B89:loc_FFF71B89
  FFF71B85  E362              mov.l   r2, [r6]
  FFF71B87  2E13              bra.b   loc_FFF71B9A  ; XREF OUT: 0xFFF71B9A:loc_FFF71B9A
loc_FFF71B89:
  ; XREF IN: 0xFFF71B83(Code_Near_Jump)
  FFF71B89  7552A1            cmp     #-5Fh, r2
  FFF71B8C  2913              blt.b   loc_FFF71B9F  ; XREF OUT: 0xFFF71B9F:loc_FFF71B9F
  FFF71B8E  7552E0            cmp     #-20h, r2
  FFF71B91  280E              bge.b   loc_FFF71B9F  ; XREF OUT: 0xFFF71B9F:loc_FFF71B9F
  FFF71B93  7325C0FE00        add     #0FEC0h, r2, r5
  FFF71B98  E365              mov.l   r5, [r6]
loc_FFF71B9A:
  ; XREF IN: 0xFFF71B87(Code_Near_Jump)
  FFF71B9A  6611              mov.l   #1, r1
  FFF71B9C  3F6601            rtsd    #4, r6-r6
loc_FFF71B9F:
  ; XREF IN: 0xFFF71B8C(Code_Near_Jump), 0xFFF71B91(Code_Near_Jump)
  FFF71B9F  755281            cmp     #-7Fh, r2
  FFF71BA2  2805              bge.b   loc_FFF71BA7  ; XREF OUT: 0xFFF71BA7:loc_FFF71BA7
  FFF71BA4  388F00            bra.w   loc_FFF71C33  ; XREF OUT: 0xFFF71C33:loc_FFF71C33
loc_FFF71BA7:
  ; XREF IN: 0xFFF71BA2(Code_Near_Jump)
  FFF71BA7  7552A0            cmp     #-60h, r2
  FFF71BAA  2905              blt.b   loc_FFF71BAF  ; XREF OUT: 0xFFF71BAF:loc_FFF71BAF
  FFF71BAC  388700            bra.w   loc_FFF71C33  ; XREF OUT: 0xFFF71C33:loc_FFF71C33
loc_FFF71BAF:
  ; XREF IN: 0xFFF71BAA(Code_Near_Jump)
  FFF71BAF  5813              movu.b  [r1], r3
  FFF71BB1  FDC821            shll    #8, r2, r1
  FFF71BB4  4B31              add     r3, r1
  FFF71BB6  7701408200        cmp     #8240h, r1
  FFF71BBB  232B              bltu.b  loc_FFF71BE6  ; XREF OUT: 0xFFF71BE6:loc_FFF71BE6
  FFF71BBD  7701808400        cmp     #8480h, r1
  FFF71BC2  2224              bgeu.b  loc_FFF71BE6  ; XREF OUT: 0xFFF71BE6:loc_FFF71BE6
  FFF71BC4  754510            mov.l   #10h, r5
  FFF71BC7  7EA5              push.l  r5
  FFF71BC9  FB328FD3F9FF      mov.l   #unk_FFF9D38F, r3  ; XREF OUT: 0xFFF9D38F:unk_FFF9D38F
  FFF71BCF  FB22C8D3F8FF      mov.l   #unk_FFF8D3C8, r2  ; XREF OUT: 0xFFF8D3C8:unk_FFF8D3C8
  FFF71BD5  6604              mov.l   #0, r4
  FFF71BD7  3907FF            bsr.w   sub_FFF71ADE  ; XREF OUT: 0xFFF71ADE:sub_FFF71ADE
  FFF71BDA  6240              add     #4, sp
  FFF71BDC  E361              mov.l   r1, [r6]
  FFF71BDE  6101              cmp     #0, r1
  FFF71BE0  3AF200            beq.w   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
  FFF71BE3  38EA00            bra.w   loc_FFF71CCD  ; XREF OUT: 0xFFF71CCD:loc_FFF71CCD
loc_FFF71BE6:
  ; XREF IN: 0xFFF71BBB(Code_Near_Jump), 0xFFF71BC2(Code_Near_Jump)
  FFF71BE6  755340            cmp     #40h, r3 ; '@'
  FFF71BE9  2921              blt.b   loc_FFF71C0A  ; XREF OUT: 0xFFF71C0A:loc_FFF71C0A
  FFF71BEB  75537F            cmp     #7Fh, r3
  FFF71BEE  281C              bge.b   loc_FFF71C0A  ; XREF OUT: 0xFFF71C0A:loc_FFF71C0A
  FFF71BF0  EF25              mov.l   r2, r5
  FFF71BF2  75153F            mul     #3Fh, r5 ; '?'
  FFF71BF5  4B35              add     r3, r5
  FFF71BF7  725401E0          add     #-1FFFh, r5, r4
  FFF71BFB  FB221AD4F8FF      mov.l   #unk_FFF8D41A, r2  ; XREF OUT: 0xFFF8D41A:unk_FFF8D41A
  FFF71C01  FB3208D4F8FF      mov.l   #unk_FFF8D408, r3  ; XREF OUT: 0xFFF8D408:unk_FFF8D408
  FFF71C07  388100            bra.w   loc_FFF71C88  ; XREF OUT: 0xFFF71C88:loc_FFF71C88
loc_FFF71C0A:
  ; XREF IN: 0xFFF71BE9(Code_Near_Jump), 0xFFF71BEE(Code_Near_Jump)
  FFF71C0A  755380            cmp     #-80h, r3
  FFF71C0D  2805              bge.b   loc_FFF71C12  ; XREF OUT: 0xFFF71C12:loc_FFF71C12
  FFF71C0F  38C300            bra.w   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
loc_FFF71C12:
  ; XREF IN: 0xFFF71C0D(Code_Near_Jump)
  FFF71C12  7553FD            cmp     #-3, r3
  FFF71C15  2905              blt.b   loc_FFF71C1A  ; XREF OUT: 0xFFF71C1A:loc_FFF71C1A
  FFF71C17  38BB00            bra.w   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
loc_FFF71C1A:
  ; XREF IN: 0xFFF71C15(Code_Near_Jump)
  FFF71C1A  EF24              mov.l   r2, r4
  FFF71C1C  75147D            mul     #7Dh, r4 ; '}'
  FFF71C1F  4B34              add     r3, r4
  FFF71C21  724483C0          add     #-3F7Dh, r4, r4
  FFF71C25  FB2208E0F8FF      mov.l   #unk_FFF8E008, r2  ; XREF OUT: 0xFFF8E008:unk_FFF8E008
  FFF71C2B  FB32EADFF8FF      mov.l   #unk_FFF8DFEA, r3  ; XREF OUT: 0xFFF8DFEA:unk_FFF8DFEA
  FFF71C31  2E57              bra.b   loc_FFF71C88  ; XREF OUT: 0xFFF71C88:loc_FFF71C88
loc_FFF71C33:
  ; XREF IN: 0xFFF71BA4(Code_Near_Jump), 0xFFF71BAC(Code_Near_Jump)
  FFF71C33  7552E0            cmp     #-20h, r2
  FFF71C36  295C              blt.b   loc_FFF71C92  ; XREF OUT: 0xFFF71C92:loc_FFF71C92
  FFF71C38  7552EB            cmp     #-15h, r2
  FFF71C3B  2857              bge.b   loc_FFF71C92  ; XREF OUT: 0xFFF71C92:loc_FFF71C92
  FFF71C3D  5814              movu.b  [r1], r4
  FFF71C3F  FDC821            shll    #8, r2, r1
  FFF71C42  4B41              add     r4, r1
  FFF71C44  755440            cmp     #40h, r4 ; '@'
  FFF71C47  2920              blt.b   loc_FFF71C67  ; XREF OUT: 0xFFF71C67:loc_FFF71C67
  FFF71C49  75547F            cmp     #7Fh, r4
  FFF71C4C  281B              bge.b   loc_FFF71C67  ; XREF OUT: 0xFFF71C67:loc_FFF71C67
  FFF71C4E  EF25              mov.l   r2, r5
  FFF71C50  75153F            mul     #3Fh, r5 ; '?'
  FFF71C53  4B45              add     r4, r5
  FFF71C55  7254A0C8          add     #-3760h, r5, r4
  FFF71C59  FB227AF8F8FF      mov.l   #unk_FFF8F87A, r2  ; XREF OUT: 0xFFF8F87A:unk_FFF8F87A
  FFF71C5F  FB3274F8F8FF      mov.l   #unk_FFF8F874, r3  ; XREF OUT: 0xFFF8F874:unk_FFF8F874
  FFF71C65  2E23              bra.b   loc_FFF71C88  ; XREF OUT: 0xFFF71C88:loc_FFF71C88
loc_FFF71C67:
  ; XREF IN: 0xFFF71C47(Code_Near_Jump), 0xFFF71C4C(Code_Near_Jump)
  FFF71C67  755480            cmp     #-80h, r4
  FFF71C6A  2968              blt.b   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
  FFF71C6C  7554FD            cmp     #-3, r4
  FFF71C6F  2863              bge.b   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
  FFF71C71  EF25              mov.l   r2, r5
  FFF71C73  75157D            mul     #7Dh, r5 ; '}'
  FFF71C76  4B45              add     r4, r5
  FFF71C78  72542092          add     #-6DE0h, r5, r4
  FFF71C7C  FB22F0FDF8FF      mov.l   #unk_FFF8FDF0, r2  ; XREF OUT: 0xFFF8FDF0:unk_FFF8FDF0
  FFF71C82  FB32E4FDF8FF      mov.l   #unk_FFF8FDE4, r3  ; XREF OUT: 0xFFF8FDE4:unk_FFF8FDE4
loc_FFF71C88:
  ; XREF IN: 0xFFF71C07(Code_Near_Jump), 0xFFF71C31(Code_Near_Jump), 0xFFF71C65(Code_Near_Jump)
  FFF71C88  7EA6              push.l  r6
  FFF71C8A  39A4FE            bsr.w   sub_FFF71B2E  ; XREF OUT: 0xFFF71B2E:sub_FFF71B2E
  FFF71C8D  6240              add     #4, sp
  FFF71C8F  3F6601            rtsd    #4, r6-r6
loc_FFF71C92:
  ; XREF IN: 0xFFF71C36(Code_Near_Jump), 0xFFF71C3B(Code_Near_Jump)
  FFF71C92  7552F0            cmp     #-10h, r2
  FFF71C95  293D              blt.b   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
  FFF71C97  7552FA            cmp     #-6, r2
  FFF71C9A  2838              bge.b   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
  FFF71C9C  5815              movu.b  [r1], r5
  FFF71C9E  EF53              mov.l   r5, r3
  FFF71CA0  755540            cmp     #40h, r5 ; '@'
  FFF71CA3  2907              blt.b   loc_FFF71CAA  ; XREF OUT: 0xFFF71CAA:loc_FFF71CAA
  FFF71CA5  75537F            cmp     #7Fh, r3
  FFF71CA8  290C              blt.b   loc_FFF71CB4  ; XREF OUT: 0xFFF71CB4:loc_FFF71CB4
loc_FFF71CAA:
  ; XREF IN: 0xFFF71CA3(Code_Near_Jump)
  FFF71CAA  755380            cmp     #-80h, r3
  FFF71CAD  2925              blt.b   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
  FFF71CAF  7553FD            cmp     #-3, r3
  FFF71CB2  2820              bge.b   loc_FFF71CD2  ; XREF OUT: 0xFFF71CD2:loc_FFF71CD2
loc_FFF71CB4:
  ; XREF IN: 0xFFF71CA8(Code_Near_Jump)
  FFF71CB4  EF25              mov.l   r2, r5
  FFF71CB6  7615BC00          mul     #0BCh, r5
  FFF71CBA  7254C02F          add     #2FC0h, r5, r4
  FFF71CBE  7135BF            add     #-41h, r3, r5
  FFF71CC1  755380            cmp     #-80h, r3
  FFF71CC4  2805              bge.b   loc_FFF71CC9  ; XREF OUT: 0xFFF71CC9:loc_FFF71CC9
  FFF71CC6  7135C0            add     #-40h, r3, r5
loc_FFF71CC9:
  ; XREF IN: 0xFFF71CC4(Code_Near_Jump)
  FFF71CC9  4B54              add     r5, r4
  FFF71CCB  E364              mov.l   r4, [r6]
loc_FFF71CCD:
  ; XREF IN: 0xFFF71BE3(Code_Near_Jump)
  FFF71CCD  6621              mov.l   #2, r1
  FFF71CCF  3F6601            rtsd    #4, r6-r6
loc_FFF71CD2:
  ; XREF IN: 0xFFF71BE0(Code_Near_Jump), 0xFFF71C0F(Code_Near_Jump), 0xFFF71C17(Code_Near_Jump), 0xFFF71C6A(Code_Near_Jump), 0xFFF71C6F(Code_Near_Jump), 0xFFF71C95(Code_Near_Jump), 0xFFF71C9A(Code_Near_Jump), 0xFFF71CAD(Code_Near_Jump), ... (+1)
  FFF71CD2  FB16FF            mov.l   #-1, r1
  FFF71CD5  3F6601            rtsd    #4, r6-r6
loc_FFF71CD8:
  ; XREF IN: 0xFFF71B7D(Code_Near_Jump)
  FFF71CD8  F86600            mov.l   #0, [r6]
  FFF71CDB  6601              mov.l   #0, r1
  FFF71CDD  3F6601            rtsd    #4, r6-r6
