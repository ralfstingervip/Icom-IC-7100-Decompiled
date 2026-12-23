; ============================================================================
; Function: sub_FFF4866B
; Address:  0xFFF4866B - 0xFFF4869A (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF48A90 (sub_FFF48A73) [Code_Near_Call]
; ============================================================================

sub_FFF4866B:
  ; XREF IN: 0xFFF48A90(Code_Near_Call)
  FFF4866B  EF1F              mov.l   r1, r15
  FFF4866D  6601              mov.l   #0, r1
  FFF4866F  5B22              movu.b  r2, r2
  FFF48671  5B33              movu.b  r3, r3
  FFF48673  5B44              movu.b  r4, r4
loc_FFF48675:
  ; XREF IN: 0xFFF48693(Code_Near_Jump)
  FFF48675  5B11              movu.b  r1, r1
  FFF48677  FEC1F5            movu.b  [r1, r15], r5
  FFF4867A  4752              cmp     r5, r2
  FFF4867C  201D              beq.b   loc_FFF48699  ; XREF OUT: 0xFFF48699:loc_FFF48699
  FFF4867E  4753              cmp     r5, r3
  FFF48680  2019              beq.b   loc_FFF48699  ; XREF OUT: 0xFFF48699:loc_FFF48699
  FFF48682  4754              cmp     r5, r4
  FFF48684  2015              beq.b   loc_FFF48699  ; XREF OUT: 0xFFF48699:loc_FFF48699
  FFF48686  61A5              cmp     #0Ah, r5
  FFF48688  200D              beq.b   loc_FFF48695  ; XREF OUT: 0xFFF48695:loc_FFF48695
  FFF4868A  61D5              cmp     #0Dh, r5
  FFF4868C  11                beq.s   loc_FFF48695  ; XREF OUT: 0xFFF48695:loc_FFF48695
  FFF4868D  7551FF            cmp     #-1, r1
  FFF48690  15                beq.s   loc_FFF48695  ; XREF OUT: 0xFFF48695:loc_FFF48695
  FFF48691  6211              add     #1, r1
  FFF48693  2EE2              bra.b   loc_FFF48675  ; XREF OUT: 0xFFF48675:loc_FFF48675
loc_FFF48695:
  ; XREF IN: 0xFFF48688(Code_Near_Jump), 0xFFF4868C(Code_Near_Jump), 0xFFF48690(Code_Near_Jump)
  FFF48695  7541FF            mov.l   #-1, r1
  FFF48698  02                rts
loc_FFF48699:
  ; XREF IN: 0xFFF4867C(Code_Near_Jump), 0xFFF48680(Code_Near_Jump), 0xFFF48684(Code_Near_Jump)
  FFF48699  02                rts
