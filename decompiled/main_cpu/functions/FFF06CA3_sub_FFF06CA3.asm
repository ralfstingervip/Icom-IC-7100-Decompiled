; ============================================================================
; Function: sub_FFF06CA3
; Address:  0xFFF06CA3 - 0xFFF06DD6 (size=307 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B73C (sub_FFF1B612) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B8D (sub_FFF05B8D) [Code_Near_Call]
; ============================================================================

sub_FFF06CA3:
  ; XREF IN: 0xFFF1B73C(Code_Near_Call)
  FFF06CA3  7EA6              push.l  r6
  FFF06CA5  6605              mov.l   #0, r5
  FFF06CA7  FB423B8A0000      mov.l   #byte_8A3B, r4  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF06CAD  C345              mov.b   r5, [r4]
  FFF06CAF  FB423D8A0000      mov.l   #byte_8A3D, r4  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF06CB5  C345              mov.b   r5, [r4]
  FFF06CB7  FB423E8A0000      mov.l   #byte_8A3E, r4  ; XREF OUT: 0x00008A3E:byte_8A3E
  FFF06CBD  C345              mov.b   r5, [r4]
  FFF06CBF  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF06CC5  C345              mov.b   r5, [r4]
  FFF06CC7  FB42408A0000      mov.l   #byte_8A40, r4  ; XREF OUT: 0x00008A40:byte_8A40
  FFF06CCD  C345              mov.b   r5, [r4]
  FFF06CCF  FB423C8A0000      mov.l   #byte_8A3C, r4  ; XREF OUT: 0x00008A3C:byte_8A3C
  FFF06CD5  C345              mov.b   r5, [r4]
  FFF06CD7  FB42438A0000      mov.l   #byte_8A43, r4  ; XREF OUT: 0x00008A43:byte_8A43
  FFF06CDD  C345              mov.b   r5, [r4]
  FFF06CDF  FB5218D60000      mov.l   #byte_D618, r5  ; XREF OUT: 0x0000D618:byte_D618
  FFF06CE5  F057              bset    #7, [r5].b
  FFF06CE7  F051              bset    #1, [r5].b
  FFF06CE9  F050              bset    #0, [r5].b
  FFF06CEB  F05E              bclr    #6, [r5].b
  FFF06CED  6605              mov.l   #0, r5
  FFF06CEF  FB42398A0000      mov.l   #byte_8A39, r4  ; XREF OUT: 0x00008A39:byte_8A39
  FFF06CF5  C345              mov.b   r5, [r4]
  FFF06CF7  FB423A8A0000      mov.l   #byte_8A3A, r4  ; XREF OUT: 0x00008A3A:byte_8A3A
  FFF06CFD  FB62388A0000      mov.l   #byte_8A38, r6  ; XREF OUT: 0x00008A38:byte_8A38
  FFF06D03  C345              mov.b   r5, [r4]
  FFF06D05  5865              movu.b  [r6], r5
  FFF06D07  6155              cmp     #5, r5
  FFF06D09  210E              bne.b   loc_FFF06D17  ; XREF OUT: 0xFFF06D17:loc_FFF06D17
  FFF06D0B  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF06D11  F05F              bclr    #7, [r5].b
  FFF06D13  F86403            mov.b   #3, [r6]
  FFF06D16  09                bra.s   loc_FFF06D1F  ; XREF OUT: 0xFFF06D1F:loc_FFF06D1F
loc_FFF06D17:
  ; XREF IN: 0xFFF06D09(Code_Near_Jump)
  FFF06D17  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF06D1D  F057              bset    #7, [r5].b
loc_FFF06D1F:
  ; XREF IN: 0xFFF06D16(Code_Near_Jump)
  FFF06D1F  7FB8              clrpsw  i
loc_FFF06D21:
  ; XREF IN: 0xFFF06D26(Code_Near_Jump)
  FFF06D21  FD6A05            mvfc    psw, r5
  FFF06D24  7D05              btst    #10h, r5
  FFF06D26  21FB              bne.b   loc_FFF06D21  ; XREF OUT: 0xFFF06D21:loc_FFF06D21
  FFF06D28  FBFE007008        mov.l   #ICU_IR_BASE, r15  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF06D2D  5AF58203          movu.b  382h[r15], r5
  FFF06D31  7543F8            mov.l   #-8, r3
  FFF06D34  5335              and     r3, r5
  FFF06D36  6535              or      #3, r5
  FFF06D38  CBF58203          mov.b   r5, 382h[r15]
  FFF06D3C  5AF58203          movu.b  382h[r15], r5
  FFF06D40  FB4E508208        mov.l   #SCI2_BASE, r4  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF06D45  5335              and     r3, r5
  FFF06D47  6535              or      #3, r5
  FFF06D49  CBF58203          mov.b   r5, 382h[r15]
  FFF06D4D  5AF58203          movu.b  382h[r15], r5
  FFF06D51  6621              mov.l   #2, r1
  FFF06D53  5335              and     r3, r5
  FFF06D55  6535              or      #3, r5
  FFF06D57  CBF58203          mov.b   r5, 382h[r15]
  FFF06D5B  5AF58203          movu.b  382h[r15], r5
  FFF06D5F  5335              and     r3, r5
  FFF06D61  6535              or      #3, r5
  FFF06D63  CBF58203          mov.b   r5, 382h[r15]
  FFF06D67  5AF55003          movu.b  350h[r15], r5
  FFF06D6B  5335              and     r3, r5
  FFF06D6D  6535              or      #3, r5
  FFF06D6F  CBF55003          mov.b   r5, 350h[r15]
  FFF06D73  5AF52203          movu.b  322h[r15], r5
  FFF06D77  5335              and     r3, r5
  FFF06D79  6535              or      #3, r5
  FFF06D7B  CBF52203          mov.b   r5, 322h[r15]
  FFF06D7F  3C4200            mov.b   #0, 2[r4]
  FFF06D82  5862              movu.b  [r6], r2
  FFF06D84  6613              mov.l   #1, r3
  FFF06D86  0507EEFF          bsr.a   sub_FFF05B8D  ; XREF OUT: 0xFFF05B8D:sub_FFF05B8D
  FFF06D8A  FB4E508208        mov.l   #SCI2_BASE, r4  ; XREF OUT: 0x00088250:SCI2_BASE
  FFF06D8F  3C46F2            mov.b   #-0Eh, 6[r4]
  FFF06D92  3C4710            mov.b   #10h, 7[r4]
  FFF06D95  FB4E01C008        mov.l   #byte_8C001, r4  ; XREF OUT: 0x0008C001:byte_8C001
  FFF06D9A  FB5E308108        mov.l   #byte_88130, r5  ; XREF OUT: 0x00088130:byte_88130
  FFF06D9F  F14260            bset    #2, 60h[r4].b
  FFF06DA2  F8540A            mov.b   #0Ah, [r5]
  FFF06DA5  3C5100            mov.b   #0, 1[r5]
  FFF06DA8  3C5200            mov.b   #0, 2[r5]
  FFF06DAB  3C5441            mov.b   #41h, 4[r5] ; 'A'
  FFF06DAE  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF06DB3  F052              bset    #2, [r5].b
  FFF06DB5  FB5E00C108        mov.l   #byte_8C100, r5  ; XREF OUT: 0x0008C100:byte_8C100
  FFF06DBA  FBFE007008        mov.l   #ICU_IR_BASE, r15  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF06DBF  F15209            bset    #2, 9[r5].b
  FFF06DC2  5AF52253          movu.b  5322h[r15], r5
  FFF06DC6  7625F300          and     #0F3h, r5
  FFF06DCA  CBF52253          mov.b   r5, 5322h[r15]
  FFF06DCE  F14260            bset    #2, 60h[r4].b
  FFF06DD1  7FA8              setpsw  i
  FFF06DD3  3F6601            rtsd    #4, r6-r6
