; ============================================================================
; Function: sub_FFF45E82
; Address:  0xFFF45E82 - 0xFFF45EE3 (size=97 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DE5 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F62 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290C7 (sub_FFF28FBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
; ============================================================================

sub_FFF45E82:
  ; XREF IN: 0xFFF28DE5(Code_Near_Call), 0xFFF28F62(Code_Near_Call), 0xFFF290C7(Code_Near_Call)
  FFF45E82  6E67              pushm   r6-r7
  FFF45E84  FB6260DC0000      mov.l   #byte_DC60, r6  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF45E8A  5865              movu.b  [r6], r5
  FFF45E8C  FB7E07C008        mov.l   #byte_8C007, r7  ; XREF OUT: 0x0008C007:byte_8C007
  FFF45E91  FD74C50F          tst     #0Fh, r5
  FFF45E95  2128              bne.b   loc_FFF45EBD  ; XREF OUT: 0xFFF45EBD:loc_FFF45EBD
  FFF45E97  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF45E9D  594564            movu.b  64h[r4], r5
  FFF45EA0  6105              cmp     #0, r5
  FFF45EA2  211B              bne.b   loc_FFF45EBD  ; XREF OUT: 0xFFF45EBD:loc_FFF45EBD
  FFF45EA4  F465              btst    #5, [r6].b
  FFF45EA6  2017              beq.b   loc_FFF45EBD  ; XREF OUT: 0xFFF45EBD:loc_FFF45EBD
  FFF45EA8  05F97D00          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF45EAC  6181              cmp     #8, r1
  FFF45EAE  1D                bne.s   loc_FFF45EB3  ; XREF OUT: 0xFFF45EB3:loc_FFF45EB3
  FFF45EAF  F464              btst    #4, [r6].b
  FFF45EB1  210C              bne.b   loc_FFF45EBD  ; XREF OUT: 0xFFF45EBD:loc_FFF45EBD
loc_FFF45EB3:
  ; XREF IN: 0xFFF45EAE(Code_Near_Jump)
  FFF45EB3  F066              bset    #6, [r6].b
  FFF45EB5  F067              bset    #7, [r6].b
  FFF45EB7  F17420            bset    #4, 20h[r7].b
  FFF45EBA  3F6702            rtsd    #8, r6-r7
loc_FFF45EBD:
  ; XREF IN: 0xFFF45E95(Code_Near_Jump), 0xFFF45EA2(Code_Near_Jump), 0xFFF45EA6(Code_Near_Jump), 0xFFF45EB1(Code_Near_Jump)
  FFF45EBD  F17C20            bclr    #4, 20h[r7].b
  FFF45EC0  F467              btst    #7, [r6].b
  FFF45EC2  200D              beq.b   loc_FFF45ECF  ; XREF OUT: 0xFFF45ECF:loc_FFF45ECF
  FFF45EC4  FB32CBE90000      mov.l   #byte_E9CB, r3  ; XREF OUT: 0x0000E9CB:byte_E9CB
  FFF45ECA  F83407            mov.b   #7, [r3]
  FFF45ECD  F06F              bclr    #7, [r6].b
loc_FFF45ECF:
  ; XREF IN: 0xFFF45EC2(Code_Near_Jump)
  FFF45ECF  F466              btst    #6, [r6].b
  FFF45ED1  200F              beq.b   loc_FFF45EE0  ; XREF OUT: 0xFFF45EE0:loc_FFF45EE0
  FFF45ED3  FB32CBE90000      mov.l   #byte_E9CB, r3  ; XREF OUT: 0x0000E9CB:byte_E9CB
  FFF45ED9  5835              movu.b  [r3], r5
  FFF45EDB  6105              cmp     #0, r5
  FFF45EDD  1B                bne.s   loc_FFF45EE0  ; XREF OUT: 0xFFF45EE0:loc_FFF45EE0
  FFF45EDE  F06E              bclr    #6, [r6].b
loc_FFF45EE0:
  ; XREF IN: 0xFFF45ED1(Code_Near_Jump), 0xFFF45EDD(Code_Near_Jump)
  FFF45EE0  3F6702            rtsd    #8, r6-r7
