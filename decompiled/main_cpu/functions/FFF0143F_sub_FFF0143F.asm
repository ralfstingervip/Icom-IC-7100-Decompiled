; ============================================================================
; Function: sub_FFF0143F
; Address:  0xFFF0143F - 0xFFF014A6 (size=103 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF00DA2 (sub_FFF00D96) [Code_Near_Call]
;   <- 0xFFF00DB0 (sub_FFF00D96) [Code_Near_Jump]
;   <- 0xFFF00DBE (sub_FFF00DB4) [Code_Near_Jump]
;   <- 0xFFF00F2F (sub_FFF00F25) [Code_Near_Jump]
;   <- 0xFFF01650 (sub_FFF01612) [Code_Near_Call]
; ============================================================================

sub_FFF0143F:
  ; XREF IN: 0xFFF00DA2(Code_Near_Call), 0xFFF00DB0(Code_Near_Jump), 0xFFF00DBE(Code_Near_Jump), 0xFFF00F2F(Code_Near_Jump), 0xFFF01650(Code_Near_Call)
  FFF0143F  6E67              pushm   r6-r7
  FFF01441  B114              movu.b  4[r1], r4
  FFF01443  EF16              mov.l   r1, r6
  FFF01445  5B23              movu.b  r2, r3
  FFF01447  7554FF            cmp     #-1, r4
  FFF0144A  2059              beq.b   loc_FFF014A3  ; XREF OUT: 0xFFF014A3:loc_FFF014A3
  FFF0144C  EC61              mov.l   [r6], r1
  FFF0144E  EF37              mov.l   r3, r7
  FFF01450  FF2514            add     r1, r4, r5
  FFF01453  5852              movu.b  [r5], r2
  FFF01455  4734              cmp     r3, r4
  FFF01457  2117              bne.b   loc_FFF0146E  ; XREF OUT: 0xFFF0146E:loc_FFF0146E
  FFF01459  8162              mov.b   r2, 4[r6]
  FFF0145B  B165              movu.b  4[r6], r5
  FFF0145D  7555FF            cmp     #-1, r5
  FFF01460  1C                bne.s   loc_FFF01464  ; XREF OUT: 0xFFF01464:loc_FFF01464
  FFF01461  3C65FF            mov.b   #-1, 5[r6]
loc_FFF01464:
  ; XREF IN: 0xFFF01460(Code_Near_Jump)
  FFF01464  EC65              mov.l   [r6], r5
  FFF01466  4B35              add     r3, r5
  FFF01468  F854FF            mov.b   #-1, [r5]
  FFF0146B  3F6702            rtsd    #8, r6-r7
loc_FFF0146E:
  ; XREF IN: 0xFFF01457(Code_Near_Jump)
  FFF0146E  B163              movu.b  4[r6], r3
  FFF01470  2E0D              bra.b   loc_FFF0147D  ; XREF OUT: 0xFFF0147D:loc_FFF0147D
loc_FFF01472:
  ; XREF IN: 0xFFF01480(Code_Near_Jump)
  FFF01472  4727              cmp     r2, r7
  FFF01474  200E              beq.b   loc_FFF01482  ; XREF OUT: 0xFFF01482:loc_FFF01482
  FFF01476  FF2F21            add     r2, r1, r15
  FFF01479  EF23              mov.l   r2, r3
  FFF0147B  58F2              movu.b  [r15], r2
loc_FFF0147D:
  ; XREF IN: 0xFFF01470(Code_Near_Jump)
  FFF0147D  7552FF            cmp     #-1, r2
  FFF01480  21F2              bne.b   loc_FFF01472  ; XREF OUT: 0xFFF01472:loc_FFF01472
loc_FFF01482:
  ; XREF IN: 0xFFF01474(Code_Near_Jump)
  FFF01482  7552FF            cmp     #-1, r2
  FFF01485  201E              beq.b   loc_FFF014A3  ; XREF OUT: 0xFFF014A3:loc_FFF014A3
  FFF01487  5B33              movu.b  r3, r3
  FFF01489  FF2512            add     r1, r2, r5
  FFF0148C  4B31              add     r3, r1
  FFF0148E  C051              mov.b   [r5], [r1]
  FFF01490  EC65              mov.l   [r6], r5
  FFF01492  4B25              add     r2, r5
  FFF01494  F854FF            mov.b   #-1, [r5]
  FFF01497  EC65              mov.l   [r6], r5
  FFF01499  4B35              add     r3, r5
  FFF0149B  5854              movu.b  [r5], r4
  FFF0149D  7554FF            cmp     #-1, r4
  FFF014A0  1B                bne.s   loc_FFF014A3  ; XREF OUT: 0xFFF014A3:loc_FFF014A3
  FFF014A1  816B              mov.b   r3, 5[r6]
loc_FFF014A3:
  ; XREF IN: 0xFFF0144A(Code_Near_Jump), 0xFFF01485(Code_Near_Jump), 0xFFF014A0(Code_Near_Jump)
  FFF014A3  3F6702            rtsd    #8, r6-r7
