; ============================================================================
; Function: sub_FFF43768
; Address:  0xFFF43768 - 0xFFF437C5 (size=93 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF109A5 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF21AC3 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41BEE (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF435C4 (sub_FFF435B5) [Code_Near_Call]
;   <- 0xFFF43662 (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF4394B (sub_FFF43863) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF44847 (sub_FFF44847) [Code_Near_Call]
;   -> 0xFFF19602 (sub_FFF19602) [Code_Near_Call]
; ============================================================================

sub_FFF43768:
  ; XREF IN: 0xFFF109A5(Code_Near_Call), 0xFFF21AC3(Code_Near_Call), 0xFFF41BEE(Code_Near_Call), 0xFFF435C4(Code_Near_Call), 0xFFF43662(Code_Near_Call), 0xFFF4394B(Code_Near_Jump)
  FFF43768  FB326BDB0000      mov.l   #byte_DB6B, r3  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF4376E  B0B5              movu.b  2[r3], r5
  FFF43770  FB4200370000      mov.l   #byte_3700, r4  ; XREF OUT: 0x00003700:byte_3700
  FFF43776  F84500            mov.w   #0, [r4]
  FFF43779  6105              cmp     #0, r5
  FFF4377B  2049              beq.b   loc_FFF437C4  ; XREF OUT: 0xFFF437C4:loc_FFF437C4
  FFF4377D  6605              mov.l   #0, r5
  FFF4377F  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF43785  903D              mov.w   r5, 2[r3]
  FFF43787  803D              mov.b   r5, 1[r3]
  FFF43789  5A45B205          movu.b  5B2h[r4], r5
  FFF4378D  6105              cmp     #0, r5
  FFF4378F  2127              bne.b   loc_FFF437B6  ; XREF OUT: 0xFFF437B6:loc_FFF437B6
  FFF43791  05B61000          bsr.a   sub_FFF44847  ; XREF OUT: 0xFFF44847:sub_FFF44847
  FFF43795  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF4379B  FB326BDB0000      mov.l   #byte_DB6B, r3  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF437A1  F84400            mov.b   #0, [r4]
  FFF437A4  FB422ADA0000      mov.l   #byte_DA2A, r4  ; XREF OUT: 0x0000DA2A:byte_DA2A
  FFF437AA  3C3501            mov.b   #1, 5[r3]
  FFF437AD  66A1              mov.l   #0Ah, r1
  FFF437AF  F84419            mov.b   #19h, [r4]
  FFF437B2  05505EFD          bsr.a   sub_FFF19602  ; XREF OUT: 0xFFF19602:sub_FFF19602
loc_FFF437B6:
  ; XREF IN: 0xFFF4378F(Code_Near_Jump)
  FFF437B6  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF437BC  5845              movu.b  [r4], r5
  FFF437BE  7635E000          or      #0E0h, r5
  FFF437C2  C345              mov.b   r5, [r4]
loc_FFF437C4:
  ; XREF IN: 0xFFF4377B(Code_Near_Jump)
  FFF437C4  02                rts
