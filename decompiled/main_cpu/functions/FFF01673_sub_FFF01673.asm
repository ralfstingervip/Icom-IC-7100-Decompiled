; ============================================================================
; Function: sub_FFF01673
; Address:  0xFFF01673 - 0xFFF016B8 (size=69 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF01183 (sub_FFF01152) [Code_Near_Call]
;   <- 0xFFF01350 (sub_FFF012C8) [Code_Near_Call]
;   <- 0xFFF01548 (sub_FFF014EC) [Code_Near_Call]
; ============================================================================

sub_FFF01673:
  ; XREF IN: 0xFFF01183(Code_Near_Call), 0xFFF01350(Code_Near_Call), 0xFFF01548(Code_Near_Call)
  FFF01673  7EA6              push.l  r6
  FFF01675  EF1F              mov.l   r1, r15
  FFF01677  5B36              movu.b  r3, r6
  FFF01679  EC13              mov.l   [r1], r3
  FFF0167B  5B22              movu.b  r2, r2
  FFF0167D  FF2532            add     r3, r2, r5
  FFF01680  5854              movu.b  [r5], r4
  FFF01682  7556FF            cmp     #-1, r6
  FFF01685  2117              bne.b   loc_FFF0169C  ; XREF OUT: 0xFFF0169C:loc_FFF0169C
  FFF01687  C7F404            mov.b   r4, 4[r15]
  FFF0168A  ECF3              mov.l   [r15], r3
  FFF0168C  FF2532            add     r3, r2, r5
  FFF0168F  5854              movu.b  [r5], r4
  FFF01691  7554FF            cmp     #-1, r4
  FFF01694  211C              bne.b   loc_FFF016B0  ; XREF OUT: 0xFFF016B0:loc_FFF016B0
  FFF01696  F9F405FF          mov.b   #-1, 5[r15]
  FFF0169A  2E14              bra.b   loc_FFF016AE  ; XREF OUT: 0xFFF016AE:loc_FFF016AE
loc_FFF0169C:
  ; XREF IN: 0xFFF01685(Code_Near_Jump)
  FFF0169C  4B63              add     r6, r3
  FFF0169E  C334              mov.b   r4, [r3]
  FFF016A0  ECF3              mov.l   [r15], r3
  FFF016A2  FF2163            add     r6, r3, r1
  FFF016A5  5815              movu.b  [r1], r5
  FFF016A7  7555FF            cmp     #-1, r5
  FFF016AA  1E                bne.s   loc_FFF016B0  ; XREF OUT: 0xFFF016B0:loc_FFF016B0
  FFF016AB  C7F605            mov.b   r6, 5[r15]
loc_FFF016AE:
  ; XREF IN: 0xFFF0169A(Code_Near_Jump)
  FFF016AE  ECF3              mov.l   [r15], r3
loc_FFF016B0:
  ; XREF IN: 0xFFF01694(Code_Near_Jump), 0xFFF016AA(Code_Near_Jump)
  FFF016B0  4B23              add     r2, r3
  FFF016B2  F834FF            mov.b   #-1, [r3]
  FFF016B5  3F6601            rtsd    #4, r6-r6
