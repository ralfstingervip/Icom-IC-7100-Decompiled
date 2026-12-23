; ============================================================================
; Function: sub_FFF0661A
; Address:  0xFFF0661A - 0xFFF0667A (size=96 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06909 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFF06915 (sub_FFF067C5) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF42F64 (sub_FFF42F64) [Code_Near_Call]
;   -> 0xFFF061EB (sub_FFF061EB) [Code_Near_Call]
;   -> 0xFFF06241 (sub_FFF06241) [Code_Near_Call]
;   -> 0xFFF063A0 (sub_FFF063A0) [Code_Near_Call]
;   -> 0xFFF06567 (sub_FFF06567) [Code_Near_Call]
; ============================================================================

sub_FFF0661A:
  ; XREF IN: 0xFFF06909(Code_Near_Call), 0xFFF06915(Code_Near_Call)
  FFF0661A  6E67              pushm   r6-r7
  FFF0661C  7100EC            add     #-14h, sp, sp
  FFF0661F  FB2291DCF9FF      mov.l   #(aResetexitError_0+0Fh), r2; ""  ; XREF OUT: 0xFFF9DC91
  FFF06625  EF01              mov.l   sp, r1
  FFF06627  6693              mov.l   #9, r3
  FFF06629  7F8F              smovf
  FFF0662B  6606              mov.l   #0, r6
  FFF0662D  8406              mov.b   r6, 14h+var_4[sp]
  FFF0662F  8306              mov.b   r6, 14h+var_8[sp]
loc_FFF06631:
  ; XREF IN: 0xFFF0663D(Code_Near_Jump)
  FFF06631  0533C903          bsr.a   sub_FFF42F64  ; XREF OUT: 0xFFF42F64:sub_FFF42F64
  FFF06635  EF01              mov.l   sp, r1
  FFF06637  39B4FB            bsr.w   sub_FFF061EB  ; XREF OUT: 0xFFF061EB:sub_FFF061EB
  FFF0663A  711700            add     #0, r1, r7
  FFF0663D  20F4              beq.b   loc_FFF06631  ; XREF OUT: 0xFFF06631:loc_FFF06631
  FFF0663F  71020C            add     #14h+var_8, sp, r2
  FFF06642  710110            add     #14h+var_4, sp, r1
  FFF06645  39FCFB            bsr.w   sub_FFF06241  ; XREF OUT: 0xFFF06241:sub_FFF06241
  FFF06648  6101              cmp     #0, r1
  FFF0664A  2129              bne.b   loc_FFF06673  ; XREF OUT: 0xFFF06673:loc_FFF06673
  FFF0664C  6117              cmp     #1, r7
  FFF0664E  210D              bne.b   loc_FFF0665B  ; XREF OUT: 0xFFF0665B:loc_FFF0665B
  FFF06650  71020C            add     #14h+var_8, sp, r2
  FFF06653  710110            add     #14h+var_4, sp, r1
  FFF06656  394AFD            bsr.w   sub_FFF063A0  ; XREF OUT: 0xFFF063A0:sub_FFF063A0
  FFF06659  2E1C              bra.b   loc_FFF06675  ; XREF OUT: 0xFFF06675:loc_FFF06675
loc_FFF0665B:
  ; XREF IN: 0xFFF0664E(Code_Near_Jump)
  FFF0665B  6127              cmp     #2, r7
  FFF0665D  2118              bne.b   loc_FFF06675  ; XREF OUT: 0xFFF06675:loc_FFF06675
  FFF0665F  71020C            add     #14h+var_8, sp, r2
  FFF06662  710110            add     #14h+var_4, sp, r1
  FFF06665  3902FF            bsr.w   sub_FFF06567  ; XREF OUT: 0xFFF06567:sub_FFF06567
  FFF06668  FB5E09C008        mov.l   #byte_8C009, r5  ; XREF OUT: 0x0008C009:byte_8C009
  FFF0666D  F15F20            bclr    #7, 20h[r5].b
  FFF06670  EF16              mov.l   r1, r6
  FFF06672  0B                bra.s   loc_FFF06675  ; XREF OUT: 0xFFF06675:loc_FFF06675
loc_FFF06673:
  ; XREF IN: 0xFFF0664A(Code_Near_Jump)
  FFF06673  6626              mov.l   #2, r6
loc_FFF06675:
  ; XREF IN: 0xFFF06659(Code_Near_Jump), 0xFFF0665D(Code_Near_Jump), 0xFFF06672(Code_Near_Jump)
  FFF06675  EF61              mov.l   r6, r1
  FFF06677  3F6707            rtsd    #1Ch, r6-r7
