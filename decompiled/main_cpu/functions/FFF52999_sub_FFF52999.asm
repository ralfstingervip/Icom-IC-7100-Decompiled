; ============================================================================
; Function: sub_FFF52999
; Address:  0xFFF52999 - 0xFFF52AC2 (size=297 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50333 (sub_FFF50320) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B8D (sub_FFF05B8D) [Code_Near_Call]
; ============================================================================

sub_FFF52999:
  ; XREF IN: 0xFFF50333(Code_Near_Call)
  FFF52999  7EA6              push.l  r6
  FFF5299B  6080              sub     #8, sp
  FFF5299D  6605              mov.l   #0, r5
  FFF5299F  FB42740F0000      mov.l   #byte_F74, r4  ; XREF OUT: 0x00000F74:byte_F74
  FFF529A5  E345              mov.l   r5, [r4]
  FFF529A7  FBF20C0F0000      mov.l   #byte_F0C, r15  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF529AD  FB4260EB0000      mov.l   #byte_EB60, r4  ; XREF OUT: 0x0000EB60:byte_EB60
  FFF529B3  FB6E688208        mov.l   #SCI5_BASE, r6  ; XREF OUT: 0x00088268:SCI5_BASE
  FFF529B8  C7F50C            mov.b   r5, 0Ch[r15]
  FFF529BB  F8F2780F0000      mov.l   #byte_F78, [r15]  ; XREF OUT: 0x00000F78:byte_F78
  FFF529C1  F9F201740F0000    mov.l   #byte_F74, 4[r15]  ; XREF OUT: 0x00000F74:byte_F74
  FFF529C8  F9F60202          mov.l   #2, 8[r15]
  FFF529CC  C7F519            mov.b   r5, 19h[r15]
  FFF529CF  E7F504            mov.l   r5, 10h[r15]
  FFF529D2  E7F505            mov.l   r5, 14h[r15]
  FFF529D5  C7F518            mov.b   r5, 18h[r15]
  FFF529D8  F9F41C03          mov.b   #3, 1Ch[r15]
  FFF529DC  F84500            mov.w   #0, [r4]
  FFF529DF  3C6200            mov.b   #0, 2[r6]
  FFF529E2  59F21C            movu.b  1Ch[r15], r2
  FFF529E5  6613              mov.l   #1, r3
  FFF529E7  6651              mov.l   #5, r1
  FFF529E9  05A431FB          bsr.a   sub_FFF05B8D  ; XREF OUT: 0xFFF05B8D:sub_FFF05B8D
  FFF529ED  FD6A03            mvfc    psw, r3
  FFF529F0  6605              mov.l   #0, r5
  FFF529F2  7D03              btst    #10h, r3
  FFF529F4  13                beq.s   loc_FFF529F7  ; XREF OUT: 0xFFF529F7:loc_FFF529F7
  FFF529F5  6615              mov.l   #1, r5
loc_FFF529F7:
  ; XREF IN: 0xFFF529F4(Code_Near_Jump)
  FFF529F7  C305              mov.b   r5, 8+var_8[sp]
  FFF529F9  7FB8              clrpsw  i
loc_FFF529FB:
  ; XREF IN: 0xFFF52A00(Code_Near_Jump)
  FFF529FB  FD6A05            mvfc    psw, r5
  FFF529FE  7D05              btst    #10h, r5
  FFF52A00  21FB              bne.b   loc_FFF529FB  ; XREF OUT: 0xFFF529FB:loc_FFF529FB
  FFF52A02  B165              movu.b  4[r6], r5
  FFF52A04  FD74C538          tst     #38h, r5 ; '8'
  FFF52A08  2012              beq.b   loc_FFF52A1A  ; XREF OUT: 0xFFF52A1A:loc_FFF52A1A
  FFF52A0A  B165              movu.b  4[r6], r5
  FFF52A0C  7625C700          and     #0C7h, r5
  FFF52A10  8165              mov.b   r5, 4[r6]
loc_FFF52A12:
  ; XREF IN: 0xFFF52A18(Code_Near_Jump)
  FFF52A12  B165              movu.b  4[r6], r5
  FFF52A14  FD74C538          tst     #38h, r5 ; '8'
  FFF52A18  21FA              bne.b   loc_FFF52A12  ; XREF OUT: 0xFFF52A12:loc_FFF52A12
loc_FFF52A1A:
  ; XREF IN: 0xFFF52A08(Code_Near_Jump)
  FFF52A1A  5805              movu.b  8+var_8[sp], r5
  FFF52A1C  6105              cmp     #0, r5
  FFF52A1E  13                beq.s   loc_FFF52A21  ; XREF OUT: 0xFFF52A21:loc_FFF52A21
  FFF52A1F  7FA8              setpsw  i
loc_FFF52A21:
  ; XREF IN: 0xFFF52A1E(Code_Near_Jump)
  FFF52A21  FB5E0CC008        mov.l   #byte_8C00C, r5  ; XREF OUT: 0x0008C00C:byte_8C00C
  FFF52A26  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF52A2B  3C66F2            mov.b   #-0Eh, 6[r6]
  FFF52A2E  3C6710            mov.b   #10h, 7[r6]
  FFF52A31  F15660            bset    #6, 60h[r5].b
  FFF52A34  3C6230            mov.b   #30h, 2[r6] ; '0'
  FFF52A37  5A258503          movu.b  385h[r2], r5
  FFF52A3B  7541F8            mov.l   #-8, r1
  FFF52A3E  5315              and     r1, r5
  FFF52A40  6535              or      #3, r5
  FFF52A42  CB258503          mov.b   r5, 385h[r2]
  FFF52A46  5A258503          movu.b  385h[r2], r5
  FFF52A4A  5315              and     r1, r5
  FFF52A4C  6535              or      #3, r5
  FFF52A4E  CB258503          mov.b   r5, 385h[r2]
  FFF52A52  5A258503          movu.b  385h[r2], r5
  FFF52A56  5315              and     r1, r5
  FFF52A58  6535              or      #3, r5
  FFF52A5A  CB258503          mov.b   r5, 385h[r2]
  FFF52A5E  7FB8              clrpsw  i
loc_FFF52A60:
  ; XREF IN: 0xFFF52A65(Code_Near_Jump)
  FFF52A60  FD6A05            mvfc    psw, r5
  FFF52A63  7D05              btst    #10h, r5
  FFF52A65  21FB              bne.b   loc_FFF52A60  ; XREF OUT: 0xFFF52A60:loc_FFF52A60
  FFF52A67  FD6A03            mvfc    psw, r3
  FFF52A6A  6605              mov.l   #0, r5
  FFF52A6C  7D03              btst    #10h, r3
  FFF52A6E  13                beq.s   loc_FFF52A71  ; XREF OUT: 0xFFF52A71:loc_FFF52A71
  FFF52A6F  6615              mov.l   #1, r5
loc_FFF52A71:
  ; XREF IN: 0xFFF52A6E(Code_Near_Jump)
  FFF52A71  8105              mov.b   r5, 8+var_4[sp]
  FFF52A73  7FB8              clrpsw  i
loc_FFF52A75:
  ; XREF IN: 0xFFF52A7A(Code_Near_Jump)
  FFF52A75  FD6A05            mvfc    psw, r5
  FFF52A78  7D05              btst    #10h, r5
  FFF52A7A  21FB              bne.b   loc_FFF52A75  ; XREF OUT: 0xFFF52A75:loc_FFF52A75
  FFF52A7C  B165              movu.b  4[r6], r5
  FFF52A7E  FD74C538          tst     #38h, r5 ; '8'
  FFF52A82  2012              beq.b   loc_FFF52A94  ; XREF OUT: 0xFFF52A94:loc_FFF52A94
  FFF52A84  B165              movu.b  4[r6], r5
  FFF52A86  7625C700          and     #0C7h, r5
  FFF52A8A  8165              mov.b   r5, 4[r6]
loc_FFF52A8C:
  ; XREF IN: 0xFFF52A92(Code_Near_Jump)
  FFF52A8C  B165              movu.b  4[r6], r5
  FFF52A8E  FD74C538          tst     #38h, r5 ; '8'
  FFF52A92  21FA              bne.b   loc_FFF52A8C  ; XREF OUT: 0xFFF52A8C:loc_FFF52A8C
loc_FFF52A94:
  ; XREF IN: 0xFFF52A82(Code_Near_Jump)
  FFF52A94  B105              movu.b  8+var_4[sp], r5
  FFF52A96  6105              cmp     #0, r5
  FFF52A98  13                beq.s   loc_FFF52A9B  ; XREF OUT: 0xFFF52A9B:loc_FFF52A9B
  FFF52A99  7FA8              setpsw  i
loc_FFF52A9B:
  ; XREF IN: 0xFFF52A98(Code_Near_Jump)
  FFF52A9B  F128EB            bclr    #0, 0EBh[r2].b
  FFF52A9E  F2231D02          bset    #3, 21Dh[r2].b
  FFF52AA2  F128EA            bclr    #0, 0EAh[r2].b
  FFF52AA5  F2221D02          bset    #2, 21Dh[r2].b
  FFF52AA9  F16602            bset    #6, 2[r6].b
  FFF52AAC  7FA8              setpsw  i
  FFF52AAE  FB220C0F0000      mov.l   #byte_F0C, r2  ; XREF OUT: 0x00000F0C:byte_F0C
  FFF52AB4  FB124C0F0000      mov.l   #byte_F4C, r1  ; XREF OUT: 0x00000F4C:byte_F4C
  FFF52ABA  754320            mov.l   #20h, r3 ; ' '
  FFF52ABD  7F8F              smovf
  FFF52ABF  3F6603            rtsd    #0Ch, r6-r6
