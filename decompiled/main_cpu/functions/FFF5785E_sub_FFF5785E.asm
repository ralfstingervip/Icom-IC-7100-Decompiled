; ============================================================================
; Function: sub_FFF5785E
; Address:  0xFFF5785E - 0xFFF57A26 (size=456 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CA7F (sub_FFF4CA6D) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF5A820 (sub_FFF5A820) [Code_Near_Call]
;   -> 0xFFF575B1 (sub_FFF575B1) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CD3C: '        '
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF5785E:
  ; XREF IN: 0xFFF4CA7F(Code_Near_Call)
  FFF5785E  6E69              pushm   r6-r9
  FFF57860  EF17              mov.l   r1, r7
  FFF57862  399FF9            bsr.w   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
  FFF57865  EF16              mov.l   r1, r6
  FFF57867  05EC1300          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF5786B  4716              cmp     r1, r6
  FFF5786D  2914              blt.b   loc_FFF57881  ; XREF OUT: 0xFFF57881:loc_FFF57881
  FFF5786F  FB92B40F0000      mov.l   #byte_FB4, r9  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57875  ED9403            mov.l   0Ch[r9], r4
  FFF57878  6274              add     #7, r4
  FFF5787A  EC44              mov.l   [r4], r4
  FFF5787C  6104              cmp     #0, r4
  FFF5787E  3A8A01            beq.w   loc_FFF57A08  ; XREF OUT: 0xFFF57A08:loc_FFF57A08
loc_FFF57881:
  ; XREF IN: 0xFFF5786D(Code_Near_Jump)
  FFF57881  3984FB            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF57884  FB92B40F0000      mov.l   #byte_FB4, r9  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF5788A  ED9403            mov.l   0Ch[r9], r4
  FFF5788D  EF16              mov.l   r1, r6
  FFF5788F  594538            movu.b  38h[r4], r5
  FFF57892  6608              mov.l   #0, r8
  FFF57894  755547            cmp     #47h, r5 ; 'G'
  FFF57897  2116              bne.b   loc_FFF578AD  ; XREF OUT: 0xFFF578AD:loc_FFF578AD
  FFF57899  FB223CCDF9FF      mov.l   #asc_FFF9CD3C, r2; "        "  ; XREF OUT: 0xFFF9CD3C:asc_FFF9CD3C
  FFF5789F  714129            add     #29h, r4, r1 ; ')'
  FFF578A2  6683              mov.l   #8, r3
  FFF578A4  05573D02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF578A8  6101              cmp     #0, r1
  FFF578AA  13                beq.s   loc_FFF578AD  ; XREF OUT: 0xFFF578AD:loc_FFF578AD
  FFF578AB  6618              mov.l   #1, r8
loc_FFF578AD:
  ; XREF IN: 0xFFF57897(Code_Near_Jump), 0xFFF578AA(Code_Near_Jump)
  FFF578AD  057E2F00          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF578B1  6101              cmp     #0, r1
  FFF578B3  12                beq.s   loc_FFF578BD  ; XREF OUT: 0xFFF578BD:loc_FFF578BD
  FFF578B4  EC71              mov.l   [r7], r1
  FFF578B6  056A2F00          bsr.a   sub_FFF5A820  ; XREF OUT: 0xFFF5A820:sub_FFF5A820
  FFF578BA  38FA00            bra.w   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF578BD:
  ; XREF IN: 0xFFF578B3(Code_Near_Jump)
  FFF578BD  EF61              mov.l   r6, r1
  FFF578BF  39F2FC            bsr.w   sub_FFF575B1  ; XREF OUT: 0xFFF575B1:sub_FFF575B1
  FFF578C2  6121              cmp     #2, r1
  FFF578C4  201A              beq.b   loc_FFF578DE  ; XREF OUT: 0xFFF578DE:loc_FFF578DE
  FFF578C6  6111              cmp     #1, r1
  FFF578C8  2025              beq.b   loc_FFF578ED  ; XREF OUT: 0xFFF578ED:loc_FFF578ED
  FFF578CA  6131              cmp     #3, r1
  FFF578CC  2040              beq.b   loc_FFF5790C  ; XREF OUT: 0xFFF5790C:loc_FFF5790C
  FFF578CE  6141              cmp     #4, r1
  FFF578D0  204B              beq.b   loc_FFF5791B  ; XREF OUT: 0xFFF5791B:loc_FFF5791B
  FFF578D2  6161              cmp     #6, r1
  FFF578D4  2056              beq.b   loc_FFF5792A  ; XREF OUT: 0xFFF5792A:loc_FFF5792A
  FFF578D6  6151              cmp     #5, r1
  FFF578D8  3AA900            beq.w   loc_FFF57981  ; XREF OUT: 0xFFF57981:loc_FFF57981
  FFF578DB  38CB00            bra.w   loc_FFF579A6  ; XREF OUT: 0xFFF579A6:loc_FFF579A6
loc_FFF578DE:
  ; XREF IN: 0xFFF578C4(Code_Near_Jump)
  FFF578DE  ED9503            mov.l   0Ch[r9], r5
  FFF578E1  EC71              mov.l   [r7], r1
  FFF578E3  71527D            add     #7Dh, r5, r2 ; '}'
  FFF578E6  6683              mov.l   #8, r3
  FFF578E8  7F8F              smovf
  FFF578EA  38CA00            bra.w   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF578ED:
  ; XREF IN: 0xFFF578C8(Code_Near_Jump)
  FFF578ED  EC75              mov.l   [r7], r5
  FFF578EF  6663              mov.l   #6, r3
  FFF578F1  F8542F            mov.b   #2Fh, [r5] ; '/'
  FFF578F4  EC71              mov.l   [r7], r1
  FFF578F6  ED9503            mov.l   0Ch[r9], r5
  FFF578F9  6211              add     #1, r1
  FFF578FB  71527D            add     #7Dh, r5, r2 ; '}'
  FFF578FE  7F8F              smovf
  FFF57900  EC75              mov.l   [r7], r5
  FFF57902  ED9403            mov.l   0Ch[r9], r4
  FFF57905  C5458407          mov.b   84h[r4], 7[r5]
  FFF57909  38AB00            bra.w   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF5790C:
  ; XREF IN: 0xFFF578CC(Code_Near_Jump)
  FFF5790C  ED9503            mov.l   0Ch[r9], r5
  FFF5790F  EC71              mov.l   [r7], r1
  FFF57911  71527D            add     #7Dh, r5, r2 ; '}'
  FFF57914  6683              mov.l   #8, r3
  FFF57916  7F8F              smovf
  FFF57918  389C00            bra.w   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF5791B:
  ; XREF IN: 0xFFF578D0(Code_Near_Jump)
  FFF5791B  ED9503            mov.l   0Ch[r9], r5
  FFF5791E  EC71              mov.l   [r7], r1
  FFF57920  71527D            add     #7Dh, r5, r2 ; '}'
  FFF57923  6683              mov.l   #8, r3
  FFF57925  7F8F              smovf
  FFF57927  388D00            bra.w   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF5792A:
  ; XREF IN: 0xFFF578D4(Code_Near_Jump)
  FFF5792A  ED9503            mov.l   0Ch[r9], r5
  FFF5792D  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF57933  71517D            add     #7Dh, r5, r1 ; '}'
  FFF57936  6683              mov.l   #8, r3
  FFF57938  05C33C02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5793C  6101              cmp     #0, r1
  FFF5793E  2112              bne.b   loc_FFF57950  ; XREF OUT: 0xFFF57950:loc_FFF57950
  FFF57940  ED9503            mov.l   0Ch[r9], r5
  FFF57943  EC71              mov.l   [r7], r1
  FFF57945  71527D            add     #7Dh, r5, r2 ; '}'
  FFF57948  6683              mov.l   #8, r3
  FFF5794A  7F8F              smovf
  FFF5794C  6608              mov.l   #0, r8
  FFF5794E  2E66              bra.b   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF57950:
  ; XREF IN: 0xFFF5793E(Code_Near_Jump)
  FFF57950  ED9403            mov.l   0Ch[r9], r4
  FFF57953  EC71              mov.l   [r7], r1
  FFF57955  59457D            movu.b  7Dh[r4], r5
  FFF57958  75552F            cmp     #2Fh, r5 ; '/'
  FFF5795B  1A                bne.s   loc_FFF57965  ; XREF OUT: 0xFFF57965:loc_FFF57965
  FFF5795C  71427D            add     #7Dh, r4, r2 ; '}'
  FFF5795F  6683              mov.l   #8, r3
  FFF57961  7F8F              smovf
  FFF57963  2E51              bra.b   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF57965:
  ; XREF IN: 0xFFF5795B(Code_Near_Jump)
  FFF57965  F8142F            mov.b   #2Fh, [r1] ; '/'
  FFF57968  EC71              mov.l   [r7], r1
  FFF5796A  ED9503            mov.l   0Ch[r9], r5
  FFF5796D  6211              add     #1, r1
  FFF5796F  71527D            add     #7Dh, r5, r2 ; '}'
  FFF57972  6663              mov.l   #6, r3
  FFF57974  7F8F              smovf
  FFF57976  EC75              mov.l   [r7], r5
  FFF57978  ED9403            mov.l   0Ch[r9], r4
  FFF5797B  C5458407          mov.b   84h[r4], 7[r5]
  FFF5797F  2E35              bra.b   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF57981:
  ; XREF IN: 0xFFF578D8(Code_Near_Jump)
  FFF57981  ED9503            mov.l   0Ch[r9], r5
  FFF57984  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF5798A  71517D            add     #7Dh, r5, r1 ; '}'
  FFF5798D  6683              mov.l   #8, r3
  FFF5798F  056C3C02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF57993  6101              cmp     #0, r1
  FFF57995  1B                bne.s   loc_FFF57998  ; XREF OUT: 0xFFF57998:loc_FFF57998
  FFF57996  6608              mov.l   #0, r8
loc_FFF57998:
  ; XREF IN: 0xFFF57995(Code_Near_Jump)
  FFF57998  ED9503            mov.l   0Ch[r9], r5
  FFF5799B  EC71              mov.l   [r7], r1
  FFF5799D  71527D            add     #7Dh, r5, r2 ; '}'
  FFF579A0  6683              mov.l   #8, r3
  FFF579A2  7F8F              smovf
  FFF579A4  2E10              bra.b   loc_FFF579B4  ; XREF OUT: 0xFFF579B4:loc_FFF579B4
loc_FFF579A6:
  ; XREF IN: 0xFFF578DB(Code_Near_Jump)
  FFF579A6  EC71              mov.l   [r7], r1
  FFF579A8  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF579AE  6683              mov.l   #8, r3
  FFF579B0  6608              mov.l   #0, r8
  FFF579B2  7F8F              smovf
loc_FFF579B4:
  ; XREF IN: 0xFFF578BA(Code_Near_Jump), 0xFFF578EA(Code_Near_Jump), 0xFFF57909(Code_Near_Jump), 0xFFF57918(Code_Near_Jump), 0xFFF57927(Code_Near_Jump), 0xFFF5794E(Code_Near_Jump), 0xFFF57963(Code_Near_Jump), 0xFFF5797F(Code_Near_Jump), ... (+1)
  FFF579B4  ED9503            mov.l   0Ch[r9], r5
  FFF579B7  FB223CCDF9FF      mov.l   #asc_FFF9CD3C, r2; "        "  ; XREF OUT: 0xFFF9CD3C:asc_FFF9CD3C
  FFF579BD  715129            add     #29h, r5, r1 ; ')'
  FFF579C0  6683              mov.l   #8, r3
  FFF579C2  05393C02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF579C6  6101              cmp     #0, r1
  FFF579C8  202B              beq.b   loc_FFF579F3  ; XREF OUT: 0xFFF579F3:loc_FFF579F3
  FFF579CA  ED9503            mov.l   0Ch[r9], r5
  FFF579CD  A879              mov.l   4[r7], r1
  FFF579CF  715229            add     #29h, r5, r2 ; ')'
  FFF579D2  6683              mov.l   #8, r3
  FFF579D4  7F8F              smovf
  FFF579D6  A8F1              mov.l   8[r7], r1
  FFF579D8  6108              cmp     #0, r8
  FFF579DA  210C              bne.b   loc_FFF579E6  ; XREF OUT: 0xFFF579E6:loc_FFF579E6
  FFF579DC  6683              mov.l   #8, r3
  FFF579DE  754220            mov.l   #20h, r2 ; ' '
  FFF579E1  7F88              sstr.b
  FFF579E3  3F6904            rtsd    #10h, r6-r9
loc_FFF579E6:
  ; XREF IN: 0xFFF579DA(Code_Near_Jump)
  FFF579E6  ED9503            mov.l   0Ch[r9], r5
  FFF579E9  6683              mov.l   #8, r3
  FFF579EB  715231            add     #31h, r5, r2 ; '1'
  FFF579EE  7F8F              smovf
  FFF579F0  3F6904            rtsd    #10h, r6-r9
loc_FFF579F3:
  ; XREF IN: 0xFFF579C8(Code_Near_Jump)
  FFF579F3  A879              mov.l   4[r7], r1
  FFF579F5  6683              mov.l   #8, r3
  FFF579F7  754220            mov.l   #20h, r2 ; ' '
  FFF579FA  7F88              sstr.b
  FFF579FC  6683              mov.l   #8, r3
  FFF579FE  A8F1              mov.l   8[r7], r1
  FFF57A00  754220            mov.l   #20h, r2 ; ' '
  FFF57A03  7F88              sstr.b
  FFF57A05  3F6904            rtsd    #10h, r6-r9
loc_FFF57A08:
  ; XREF IN: 0xFFF5787E(Code_Near_Jump)
  FFF57A08  EC71              mov.l   [r7], r1
  FFF57A0A  6683              mov.l   #8, r3
  FFF57A0C  754220            mov.l   #20h, r2 ; ' '
  FFF57A0F  7F88              sstr.b
  FFF57A11  6683              mov.l   #8, r3
  FFF57A13  A879              mov.l   4[r7], r1
  FFF57A15  754220            mov.l   #20h, r2 ; ' '
  FFF57A18  7F88              sstr.b
  FFF57A1A  6683              mov.l   #8, r3
  FFF57A1C  A8F1              mov.l   8[r7], r1
  FFF57A1E  754220            mov.l   #20h, r2 ; ' '
  FFF57A21  7F88              sstr.b
  FFF57A23  3F6904            rtsd    #10h, r6-r9
