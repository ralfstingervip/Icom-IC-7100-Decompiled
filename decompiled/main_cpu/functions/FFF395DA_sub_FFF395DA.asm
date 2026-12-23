; ============================================================================
; Function: sub_FFF395DA
; Address:  0xFFF395DA - 0xFFF39626 (size=76 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF0B52A (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF0B54A (sub_FFF0B3EB) [Code_Near_Call]
;   <- 0xFFF117EB (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF264B1 (sub_FFF2649D) [Code_Near_Call]
;   <- 0xFFF2CB8C (sub_FFF2CB80) [Code_Near_Call]
;   <- 0xFFF2CBEE (sub_FFF2CBE2) [Code_Near_Call]
;   <- 0xFFF2CF3F (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF30A09 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF324A1 (sub_FFF32491) [Code_Near_Call]
;   <- 0xFFF326AC (sub_FFF3269A) [Code_Near_Call]
;   <- 0xFFF4432F (sub_FFF44327) [Code_Near_Call]
;   <- 0xFFF49678 (sub_FFF4957B) [Code_Near_Call]
;   <- 0xFFF51F80 (sub_FFF51E7A) [Code_Near_Call]
;   <- 0xFFF5510A (sub_FFF550BC) [Code_Near_Call]
;   <- 0xFFF554D3 (sub_FFF554C7) [Code_Near_Call]
;   <- 0xFFF555BF (sub_FFF555B3) [Code_Near_Call]
;   <- 0xFFF642BA (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF665F0 (sub_FFF665E6) [Code_Near_Call]
;   <- 0xFFF6C9EA (sub_FFF6C9E2) [Code_Near_Call]
;   <- 0xFFF6CA5E (sub_FFF6CA56) [Code_Near_Call]
;   <- 0xFFF6CCE7 (sub_FFF6CCDE) [Code_Near_Call]
; ============================================================================

sub_FFF395DA:
  ; XREF IN: 0xFFF0B52A(Code_Near_Call), 0xFFF0B54A(Code_Near_Call), 0xFFF117EB(Code_Near_Call), 0xFFF264B1(Code_Near_Call), 0xFFF2CB8C(Code_Near_Call), 0xFFF2CBEE(Code_Near_Call), 0xFFF2CF3F(Code_Near_Call), 0xFFF30A09(Code_Near_Call), ... (+13)
  FFF395DA  6040              sub     #4, sp
  FFF395DC  E301              mov.l   r1, 4+var_4[sp]
  FFF395DE  7FB8              clrpsw  i
loc_FFF395E0:
  ; XREF IN: 0xFFF395E5(Code_Near_Jump)
  FFF395E0  FD6A05            mvfc    psw, r5
  FFF395E3  7D05              btst    #10h, r5
  FFF395E5  21FB              bne.b   loc_FFF395E0  ; XREF OUT: 0xFFF395E0:loc_FFF395E0
  FFF395E7  FB3207D90000      mov.l   #byte_D907, r3  ; XREF OUT: 0x0000D907:byte_D907
  FFF395ED  EC01              mov.l   4+var_4[sp], r1
  FFF395EF  5835              movu.b  [r3], r5
  FFF395F1  FD2015            mov.b   r5, [r1+]
  FFF395F4  B03D              movu.b  1[r3], r5
  FFF395F6  75251F            and     #1Fh, r5
  FFF395F9  FD2015            mov.b   r5, [r1+]
  FFF395FC  B0B5              movu.b  2[r3], r5
  FFF395FE  75253F            and     #3Fh, r5 ; '?'
  FFF39601  FD2015            mov.b   r5, [r1+]
  FFF39604  B0BD              movu.b  3[r3], r5
  FFF39606  6475              and     #7, r5
  FFF39608  FD2015            mov.b   r5, [r1+]
  FFF3960B  B135              movu.b  4[r3], r5
  FFF3960D  75253F            and     #3Fh, r5 ; '?'
  FFF39610  FD2015            mov.b   r5, [r1+]
  FFF39613  B13D              movu.b  5[r3], r5
  FFF39615  7A75              bclr    #7, r5
  FFF39617  FD2015            mov.b   r5, [r1+]
  FFF3961A  B1B4              movu.b  6[r3], r4
  FFF3961C  E301              mov.l   r1, 4+var_4[sp]
  FFF3961E  7A74              bclr    #7, r4
  FFF39620  C314              mov.b   r4, [r1]
  FFF39622  7FA8              setpsw  i
  FFF39624  6701              rtsd    #1
