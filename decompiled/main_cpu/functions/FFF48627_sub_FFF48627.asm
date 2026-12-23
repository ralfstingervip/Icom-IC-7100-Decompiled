; ============================================================================
; Function: sub_FFF48627
; Address:  0xFFF48627 - 0xFFF4864B (size=36 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF48111 (sub_FFF48109) [Code_Near_Call]
;   <- 0xFFF48137 (sub_FFF48131) [Code_Near_Call]
;   <- 0xFFF4826A (sub_FFF48264) [Code_Near_Call]
;   <- 0xFFF48473 (sub_FFF4846B) [Code_Near_Call]
;   <- 0xFFF48A4D (sub_FFF48A3E) [Code_Near_Call]
;   <- 0xFFF48AF4 (sub_FFF48AE3) [Code_Near_Call]
;   <- 0xFFF48B02 (sub_FFF48AE3) [Code_Near_Call]
;   <- 0xFFF48C2E (sub_FFF48C22) [Code_Near_Call]
;   <- 0xFFF48C71 (sub_FFF48C65) [Code_Near_Call]
;   <- 0xFFF4A705 (sub_FFF4A6F7) [Code_Near_Call]
;   <- 0xFFF4A715 (sub_FFF4A6F7) [Code_Near_Call]
;   <- 0xFFF4A7E4 (sub_FFF4A7D6) [Code_Near_Call]
;   <- 0xFFF4A7F6 (sub_FFF4A7D6) [Code_Near_Call]
;   <- 0xFFF4A94C (sub_FFF4A938) [Code_Near_Call]
;   <- 0xFFF4A95D (sub_FFF4A938) [Code_Near_Call]
;   <- 0xFFF4AA92 (sub_FFF4AA7D) [Code_Near_Call]
;   <- 0xFFF4AA9D (sub_FFF4AA7D) [Code_Near_Call]
;   <- 0xFFF4AB4A (sub_FFF4AB39) [Code_Near_Call]
;   <- 0xFFF4AB55 (sub_FFF4AB39) [Code_Near_Call]
; ============================================================================

sub_FFF48627:
  ; XREF IN: 0xFFF48111(Code_Near_Call), 0xFFF48137(Code_Near_Call), 0xFFF4826A(Code_Near_Call), 0xFFF48473(Code_Near_Call), 0xFFF48A4D(Code_Near_Call), 0xFFF48AF4(Code_Near_Call), 0xFFF48B02(Code_Near_Call), 0xFFF48C2E(Code_Near_Call), ... (+11)
  FFF48627  EF14              mov.l   r1, r4
  FFF48629  6601              mov.l   #0, r1
loc_FFF4862B:
  ; XREF IN: 0xFFF48648(Code_Near_Jump)
  FFF4862B  5B11              movu.b  r1, r1
  FFF4862D  FEC145            movu.b  [r1, r4], r5
  FFF48630  61D5              cmp     #0Dh, r5
  FFF48632  1D                bne.s   loc_FFF48637  ; XREF OUT: 0xFFF48637:loc_FFF48637
  FFF48633  7541FF            mov.l   #-1, r1
  FFF48636  02                rts
loc_FFF48637:
  ; XREF IN: 0xFFF48632(Code_Near_Jump)
  FFF48637  75552C            cmp     #2Ch, r5 ; ','
  FFF4863A  15                beq.s   loc_FFF4863F  ; XREF OUT: 0xFFF4863F:loc_FFF4863F
  FFF4863B  75552A            cmp     #2Ah, r5 ; '*'
  FFF4863E  18                bne.s   loc_FFF48646  ; XREF OUT: 0xFFF48646:loc_FFF48646
loc_FFF4863F:
  ; XREF IN: 0xFFF4863A(Code_Near_Jump)
  FFF4863F  6012              sub     #1, r2
  FFF48641  5B22              movu.b  r2, r2
  FFF48643  6102              cmp     #0, r2
  FFF48645  15                beq.s   loc_FFF4864A  ; XREF OUT: 0xFFF4864A:loc_FFF4864A
loc_FFF48646:
  ; XREF IN: 0xFFF4863E(Code_Near_Jump)
  FFF48646  6211              add     #1, r1
  FFF48648  2EE3              bra.b   loc_FFF4862B  ; XREF OUT: 0xFFF4862B:loc_FFF4862B
loc_FFF4864A:
  ; XREF IN: 0xFFF48645(Code_Near_Jump)
  FFF4864A  02                rts
