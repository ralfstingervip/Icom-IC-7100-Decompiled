; ============================================================================
; Function: sub_FFF24577
; Address:  0xFFF24577 - 0xFFF2467D (size=262 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1CB49 (sub_FFF1CB43) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B8D (sub_FFF05B8D) [Code_Near_Call]
; ============================================================================

sub_FFF24577:
  ; XREF IN: 0xFFF1CB49(Code_Near_Call)
  FFF24577  7EA6              push.l  r6
  FFF24579  6080              sub     #8, sp
  FFF2457B  6605              mov.l   #0, r5
  FFF2457D  FB4280B90000      mov.l   #byte_B980, r4  ; XREF OUT: 0x0000B980:byte_B980
  FFF24583  C345              mov.b   r5, [r4]
  FFF24585  FB42F5AE0000      mov.l   #byte_AEF5, r4  ; XREF OUT: 0x0000AEF5:byte_AEF5
  FFF2458B  C345              mov.b   r5, [r4]
  FFF2458D  FB42F7AE0000      mov.l   #byte_AEF7, r4  ; XREF OUT: 0x0000AEF7:byte_AEF7
  FFF24593  C345              mov.b   r5, [r4]
  FFF24595  FB42F8AE0000      mov.l   #byte_AEF8, r4  ; XREF OUT: 0x0000AEF8:byte_AEF8
  FFF2459B  F84401            mov.b   #1, [r4]
  FFF2459E  FB4219AB0000      mov.l   #byte_AB19, r4  ; XREF OUT: 0x0000AB19:byte_AB19
  FFF245A4  6611              mov.l   #1, r1
  FFF245A6  F84400            mov.b   #0, [r4]
  FFF245A9  FB6E488208        mov.l   #SCI1_BASE, r6  ; XREF OUT: 0x00088248:SCI1_BASE
  FFF245AE  EF13              mov.l   r1, r3
  FFF245B0  6652              mov.l   #5, r2
  FFF245B2  3C6200            mov.b   #0, 2[r6]
  FFF245B5  05D815FE          bsr.a   sub_FFF05B8D  ; XREF OUT: 0xFFF05B8D:sub_FFF05B8D
  FFF245B9  FD6A03            mvfc    psw, r3
  FFF245BC  6605              mov.l   #0, r5
  FFF245BE  7D03              btst    #10h, r3
  FFF245C0  13                beq.s   loc_FFF245C3  ; XREF OUT: 0xFFF245C3:loc_FFF245C3
  FFF245C1  6615              mov.l   #1, r5
loc_FFF245C3:
  ; XREF IN: 0xFFF245C0(Code_Near_Jump)
  FFF245C3  C305              mov.b   r5, 8+var_8[sp]
  FFF245C5  7FB8              clrpsw  i
loc_FFF245C7:
  ; XREF IN: 0xFFF245CC(Code_Near_Jump)
  FFF245C7  FD6A05            mvfc    psw, r5
  FFF245CA  7D05              btst    #10h, r5
  FFF245CC  21FB              bne.b   loc_FFF245C7  ; XREF OUT: 0xFFF245C7:loc_FFF245C7
  FFF245CE  B165              movu.b  4[r6], r5
  FFF245D0  FD74C538          tst     #38h, r5 ; '8'
  FFF245D4  2012              beq.b   loc_FFF245E6  ; XREF OUT: 0xFFF245E6:loc_FFF245E6
  FFF245D6  B165              movu.b  4[r6], r5
  FFF245D8  7625C700          and     #0C7h, r5
  FFF245DC  8165              mov.b   r5, 4[r6]
loc_FFF245DE:
  ; XREF IN: 0xFFF245E4(Code_Near_Jump)
  FFF245DE  B165              movu.b  4[r6], r5
  FFF245E0  FD74C538          tst     #38h, r5 ; '8'
  FFF245E4  21FA              bne.b   loc_FFF245DE  ; XREF OUT: 0xFFF245DE:loc_FFF245DE
loc_FFF245E6:
  ; XREF IN: 0xFFF245D4(Code_Near_Jump)
  FFF245E6  5805              movu.b  8+var_8[sp], r5
  FFF245E8  6105              cmp     #0, r5
  FFF245EA  13                beq.s   loc_FFF245ED  ; XREF OUT: 0xFFF245ED:loc_FFF245ED
  FFF245EB  7FA8              setpsw  i
loc_FFF245ED:
  ; XREF IN: 0xFFF245EA(Code_Near_Jump)
  FFF245ED  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF245F2  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF245F7  3C66F2            mov.b   #-0Eh, 6[r6]
  FFF245FA  3C6710            mov.b   #10h, 7[r6]
  FFF245FD  F15560            bset    #5, 60h[r5].b
  FFF24600  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFF24603  5A258103          movu.b  381h[r2], r5
  FFF24607  7541F8            mov.l   #-8, r1
  FFF2460A  5315              and     r1, r5
  FFF2460C  6535              or      #3, r5
  FFF2460E  CB258103          mov.b   r5, 381h[r2]
  FFF24612  5A258103          movu.b  381h[r2], r5
  FFF24616  5315              and     r1, r5
  FFF24618  6535              or      #3, r5
  FFF2461A  CB258103          mov.b   r5, 381h[r2]
  FFF2461E  5A258103          movu.b  381h[r2], r5
  FFF24622  5315              and     r1, r5
  FFF24624  6535              or      #3, r5
  FFF24626  CB258103          mov.b   r5, 381h[r2]
  FFF2462A  7FB8              clrpsw  i
loc_FFF2462C:
  ; XREF IN: 0xFFF24631(Code_Near_Jump)
  FFF2462C  FD6A05            mvfc    psw, r5
  FFF2462F  7D05              btst    #10h, r5
  FFF24631  21FB              bne.b   loc_FFF2462C  ; XREF OUT: 0xFFF2462C:loc_FFF2462C
  FFF24633  FD6A03            mvfc    psw, r3
  FFF24636  6605              mov.l   #0, r5
  FFF24638  7D03              btst    #10h, r3
  FFF2463A  13                beq.s   loc_FFF2463D  ; XREF OUT: 0xFFF2463D:loc_FFF2463D
  FFF2463B  6615              mov.l   #1, r5
loc_FFF2463D:
  ; XREF IN: 0xFFF2463A(Code_Near_Jump)
  FFF2463D  8105              mov.b   r5, 8+var_4[sp]
  FFF2463F  7FB8              clrpsw  i
loc_FFF24641:
  ; XREF IN: 0xFFF24646(Code_Near_Jump)
  FFF24641  FD6A05            mvfc    psw, r5
  FFF24644  7D05              btst    #10h, r5
  FFF24646  21FB              bne.b   loc_FFF24641  ; XREF OUT: 0xFFF24641:loc_FFF24641
  FFF24648  B165              movu.b  4[r6], r5
  FFF2464A  FD74C538          tst     #38h, r5 ; '8'
  FFF2464E  2012              beq.b   loc_FFF24660  ; XREF OUT: 0xFFF24660:loc_FFF24660
  FFF24650  B165              movu.b  4[r6], r5
  FFF24652  7625C700          and     #0C7h, r5
  FFF24656  8165              mov.b   r5, 4[r6]
loc_FFF24658:
  ; XREF IN: 0xFFF2465E(Code_Near_Jump)
  FFF24658  B165              movu.b  4[r6], r5
  FFF2465A  FD74C538          tst     #38h, r5 ; '8'
  FFF2465E  21FA              bne.b   loc_FFF24658  ; XREF OUT: 0xFFF24658:loc_FFF24658
loc_FFF24660:
  ; XREF IN: 0xFFF2464E(Code_Near_Jump)
  FFF24660  B105              movu.b  8+var_4[sp], r5
  FFF24662  6105              cmp     #0, r5
  FFF24664  13                beq.s   loc_FFF24667  ; XREF OUT: 0xFFF24667:loc_FFF24667
  FFF24665  7FA8              setpsw  i
loc_FFF24667:
  ; XREF IN: 0xFFF24664(Code_Near_Jump)
  FFF24667  F128DB            bclr    #0, 0DBh[r2].b
  FFF2466A  F2231B02          bset    #3, 21Bh[r2].b
  FFF2466E  F128DA            bclr    #0, 0DAh[r2].b
  FFF24671  F2221B02          bset    #2, 21Bh[r2].b
  FFF24675  F16602            bset    #6, 2[r6].b
  FFF24678  7FA8              setpsw  i
  FFF2467A  3F6603            rtsd    #0Ch, r6-r6
