; ============================================================================
; Function: sub_FFF746A5
; Address:  0xFFF746A5 - 0xFFF74720 (size=123 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF745AD (sub_FFF745AD) [Code_Near_Call]
;   -> 0xFFF72526 (sub_FFF72526) [Code_Near_Call]
;   -> 0xFFF724AE (sub_FFF724AE) [Code_Near_Call]
; ============================================================================

sub_FFF746A5:
  ; XREF IN: 0xFFF87DE0(Data_Offset)
  FFF746A5  6E69              pushm   r6-r9
  FFF746A7  EF17              mov.l   r1, r7
  FFF746A9  AB19              mov.l   34h[r1], r1
  FFF746AB  5D7F01            movu.w  2[r7], r15
  FFF746AE  EF36              mov.l   r3, r6
  FFF746B0  EF29              mov.l   r2, r9
  FFF746B2  AF92              mov.l   78h[r1], r2
  FFF746B4  6608              mov.l   #0, r8
  FFF746B6  6683              mov.l   #8, r3
  FFF746B8  7C6F              btst    #6, r15
  FFF746BA  1A                bne.s   loc_FFF746C4  ; XREF OUT: 0xFFF746C4:loc_FFF746C4
  FFF746BB  B895              movu.w  4[r1], r5
  FFF746BD  7C25              btst    #2, r5
  FFF746BF  1B                bne.s   loc_FFF746C2  ; XREF OUT: 0xFFF746C2:loc_FFF746C2
  FFF746C0  66A3              mov.l   #0Ah, r3
loc_FFF746C2:
  ; XREF IN: 0xFFF746BF(Code_Near_Jump)
  FFF746C2  7823              bset    #2, r3
loc_FFF746C4:
  ; XREF IN: 0xFFF746BA(Code_Near_Jump)
  FFF746C4  A974              mov.l   10h[r7], r4
  FFF746C6  0685240B          cmp     2Ch[r2].l, r4
  FFF746CA  2113              bne.b   loc_FFF746DD  ; XREF OUT: 0xFFF746DD:loc_FFF746DD
  FFF746CC  E572071A          mov.l   1Ch[r7], 68h[r2]
  FFF746D0  E572081B          mov.l   20h[r7], 6Ch[r2]
  FFF746D4  B87D              movu.w  2[r7], r5
  FFF746D6  7525F1            and     #-0Fh, r5
  FFF746D9  907D              mov.w   r5, 2[r7]
  FFF746DB  2E1F              bra.b   loc_FFF746FA  ; XREF OUT: 0xFFF746FA:loc_FFF746FA
loc_FFF746DD:
  ; XREF IN: 0xFFF746CA(Code_Near_Jump)
  FFF746DD  B895              movu.w  4[r1], r5
  FFF746DF  7C05              btst    #0, r5
  FFF746E1  2119              bne.b   loc_FFF746FA  ; XREF OUT: 0xFFF746FA:loc_FFF746FA
  FFF746E3  7C8F              btst    #8, r15
  FFF746E5  2115              bne.b   loc_FFF746FA  ; XREF OUT: 0xFFF746FA:loc_FFF746FA
  FFF746E7  FC333F            tst     r3, r15
  FFF746EA  2010              beq.b   loc_FFF746FA  ; XREF OUT: 0xFFF746FA:loc_FFF746FA
  FFF746EC  ABF5              mov.l   38h[r7], r5
  FFF746EE  6105              cmp     #0, r5
  FFF746F0  12                beq.s   loc_FFF746FA  ; XREF OUT: 0xFFF746FA:loc_FFF746FA
  FFF746F1  EF71              mov.l   r7, r1
  FFF746F3  EF62              mov.l   r6, r2
  FFF746F5  39B8FE            bsr.w   sub_FFF745AD  ; XREF OUT: 0xFFF745AD:sub_FFF745AD
  FFF746F8  EF18              mov.l   r1, r8
loc_FFF746FA:
  ; XREF IN: 0xFFF746DB(Code_Near_Jump), 0xFFF746E1(Code_Near_Jump), 0xFFF746E5(Code_Near_Jump), 0xFFF746EA(Code_Near_Jump), 0xFFF746F0(Code_Near_Jump)
  FFF746FA  6109              cmp     #0, r9
  FFF746FC  211F              bne.b   loc_FFF7471B  ; XREF OUT: 0xFFF7471B:loc_FFF7471B
  FFF746FE  ABF6              mov.l   38h[r7], r6
  FFF74700  6106              cmp     #0, r6
  FFF74702  2019              beq.b   loc_FFF7471B  ; XREF OUT: 0xFFF7471B:loc_FFF7471B
  FFF74704  A975              mov.l   10h[r7], r5
  FFF74706  7DF5              btst    #1Fh, r5
  FFF74708  16                beq.s   loc_FFF7470E  ; XREF OUT: 0xFFF7470E:loc_FFF7470E
  FFF74709  EF61              mov.l   r6, r1
  FFF7470B  391BDE            bsr.w   sub_FFF72526  ; XREF OUT: 0xFFF72526:sub_FFF72526
loc_FFF7470E:
  ; XREF IN: 0xFFF74708(Code_Near_Jump)
  FFF7470E  EF61              mov.l   r6, r1
  FFF74710  399EDD            bsr.w   sub_FFF724AE  ; XREF OUT: 0xFFF724AE:sub_FFF724AE
  FFF74713  6605              mov.l   #0, r5
  FFF74715  A3F5              mov.l   r5, 38h[r7]
  FFF74717  A375              mov.l   r5, 30h[r7]
  FFF74719  A2FD              mov.l   r5, 2Ch[r7]
loc_FFF7471B:
  ; XREF IN: 0xFFF746FC(Code_Near_Jump), 0xFFF74702(Code_Near_Jump)
  FFF7471B  EF81              mov.l   r8, r1
  FFF7471D  3F6904            rtsd    #10h, r6-r9
