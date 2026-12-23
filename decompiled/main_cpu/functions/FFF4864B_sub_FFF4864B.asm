; ============================================================================
; Function: sub_FFF4864B
; Address:  0xFFF4864B - 0xFFF4866B (size=32 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4814E (sub_FFF48131) [Code_Near_Call]
;   <- 0xFFF481BB (sub_FFF48131) [Code_Near_Call]
;   <- 0xFFF48281 (sub_FFF48264) [Code_Near_Call]
;   <- 0xFFF48322 (sub_FFF48264) [Code_Near_Call]
;   <- 0xFFF48494 (sub_FFF4846B) [Code_Near_Call]
;   <- 0xFFF484BE (sub_FFF4846B) [Code_Near_Call]
; ============================================================================

sub_FFF4864B:
  ; XREF IN: 0xFFF4814E(Code_Near_Call), 0xFFF481BB(Code_Near_Call), 0xFFF48281(Code_Near_Call), 0xFFF48322(Code_Near_Call), 0xFFF48494(Code_Near_Call), 0xFFF484BE(Code_Near_Call)
  FFF4864B  EF14              mov.l   r1, r4
  FFF4864D  6601              mov.l   #0, r1
  FFF4864F  5B22              movu.b  r2, r2
  FFF48651  5B33              movu.b  r3, r3
loc_FFF48653:
  ; XREF IN: 0xFFF48664(Code_Near_Jump)
  FFF48653  5B11              movu.b  r1, r1
  FFF48655  FEC145            movu.b  [r1, r4], r5
  FFF48658  4752              cmp     r5, r2
  FFF4865A  2010              beq.b   loc_FFF4866A  ; XREF OUT: 0xFFF4866A:loc_FFF4866A
  FFF4865C  4753              cmp     r5, r3
  FFF4865E  200C              beq.b   loc_FFF4866A  ; XREF OUT: 0xFFF4866A:loc_FFF4866A
  FFF48660  6211              add     #1, r1
  FFF48662  61D5              cmp     #0Dh, r5
  FFF48664  21EF              bne.b   loc_FFF48653  ; XREF OUT: 0xFFF48653:loc_FFF48653
  FFF48666  7541FF            mov.l   #-1, r1
  FFF48669  02                rts
loc_FFF4866A:
  ; XREF IN: 0xFFF4865A(Code_Near_Jump), 0xFFF4865E(Code_Near_Jump)
  FFF4866A  02                rts
