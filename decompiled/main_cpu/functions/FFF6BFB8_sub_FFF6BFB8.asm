; ============================================================================
; Function: sub_FFF6BFB8
; Address:  0xFFF6BFB8 - 0xFFF6BFEE (size=54 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF6C152 (sub_FFF6C14A) [Code_Near_Jump]
;   <- 0xFFF6C1B2 (sub_FFF6C1AA) [Code_Near_Jump]
;   <- 0xFFF6C1BD (sub_FFF6C1B5) [Code_Near_Jump]
;   <- 0xFFF6C43B (sub_FFF6C42E) [Code_Near_Jump]
;   <- 0xFFF6C45C (sub_FFF6C43E) [Code_Near_Jump]
;   <- 0xFFF6C5D6 (sub_FFF6C5CE) [Code_Near_Jump]
;   <- 0xFFF6C5EF (sub_FFF6C5D9) [Code_Near_Call]
;   <- 0xFFF6C609 (sub_FFF6C5D9) [Code_Near_Call]
;   <- 0xFFF6C635 (sub_FFF6C61F) [Code_Near_Call]
;   <- 0xFFF6C64D (sub_FFF6C61F) [Code_Near_Call]
; ============================================================================

sub_FFF6BFB8:
  ; XREF IN: 0xFFF6C152(Code_Near_Jump), 0xFFF6C1B2(Code_Near_Jump), 0xFFF6C1BD(Code_Near_Jump), 0xFFF6C43B(Code_Near_Jump), 0xFFF6C45C(Code_Near_Jump), 0xFFF6C5D6(Code_Near_Jump), 0xFFF6C5EF(Code_Near_Call), 0xFFF6C609(Code_Near_Call), ... (+2)
  FFF6BFB8  6E67              pushm   r6-r7
  FFF6BFBA  EF3F              mov.l   r3, r15
  FFF6BFBC  6606              mov.l   #0, r6
  FFF6BFBE  EF17              mov.l   r1, r7
  FFF6BFC0  EF63              mov.l   r6, r3
  FFF6BFC2  5B21              movu.b  r2, r1
  FFF6BFC4  71F205            add     #5, r15, r2
loc_FFF6BFC7:
  ; XREF IN: 0xFFF6BFE7(Code_Near_Jump)
  FFF6BFC7  5B33              movu.b  r3, r3
  FFF6BFC9  FDC334            shll    #3, r3, r4
  FFF6BFCC  FEC425            movu.b  [r4, r2], r5
  FFF6BFCF  4751              cmp     r5, r1
  FFF6BFD1  2110              bne.b   loc_FFF6BFE1  ; XREF OUT: 0xFFF6BFE1:loc_FFF6BFE1
  FFF6BFD3  FF25F4            add     r15, r4, r5
  FFF6BFD6  B156              movu.b  4[r5], r6
  FFF6BFD8  EC52              mov.l   [r5], r2
  FFF6BFDA  EF63              mov.l   r6, r3
  FFF6BFDC  EF71              mov.l   r7, r1
  FFF6BFDE  7F8F              smovf
  FFF6BFE0  09                bra.s   loc_FFF6BFE9  ; XREF OUT: 0xFFF6BFE9:loc_FFF6BFE9
loc_FFF6BFE1:
  ; XREF IN: 0xFFF6BFD1(Code_Near_Jump)
  FFF6BFE1  7555FF            cmp     #-1, r5
  FFF6BFE4  15                beq.s   loc_FFF6BFE9  ; XREF OUT: 0xFFF6BFE9:loc_FFF6BFE9
  FFF6BFE5  6213              add     #1, r3
  FFF6BFE7  2EE0              bra.b   loc_FFF6BFC7  ; XREF OUT: 0xFFF6BFC7:loc_FFF6BFC7
loc_FFF6BFE9:
  ; XREF IN: 0xFFF6BFE0(Code_Near_Jump), 0xFFF6BFE4(Code_Near_Jump)
  FFF6BFE9  EF61              mov.l   r6, r1
  FFF6BFEB  3F6702            rtsd    #8, r6-r7
