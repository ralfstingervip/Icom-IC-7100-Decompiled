; ============================================================================
; Function: sub_FFF6F173
; Address:  0xFFF6F173 - 0xFFF6F186 (size=19 bytes, chunks=1)
; Callers (18):
;   <- 0xFFF22329 (sub_FFF222FA) [Code_Near_Call]
;   <- 0xFFF223CF (sub_FFF2237E) [Code_Near_Call]
;   <- 0xFFF2A941 (sub_FFF2A90F) [Code_Near_Call]
;   <- 0xFFF2AA73 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AC3A (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2ACA0 (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF2AD22 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD5E (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2ADC4 (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF39DD2 (sub_FFF39D9D) [Code_Near_Call]
;   <- 0xFFF3EBD3 (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3F01A (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF43638 (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF4CBAF (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4D065 (sub_FFF4D040) [Code_Near_Jump]
;   <- 0xFFF4D099 (sub_FFF4D069) [Code_Near_Call]
;   <- 0xFFF4D0CF (sub_FFF4D0A0) [Code_Near_Jump]
;   <- 0xFFF4DBA2 (sub_FFF4DB72) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6F470 (sub_FFF6F470) [Code_Near_Call]
;   -> 0xFFF6F164 (sub_FFF6F164) [Code_Near_Jump]
; ============================================================================

sub_FFF6F173:
  ; XREF IN: 0xFFF22329(Code_Near_Call), 0xFFF223CF(Code_Near_Call), 0xFFF2A941(Code_Near_Call), 0xFFF2AA73(Code_Near_Call), 0xFFF2AC3A(Code_Near_Call), 0xFFF2ACA0(Code_Near_Call), 0xFFF2AD22(Code_Near_Call), 0xFFF2AD5E(Code_Near_Call), ... (+10)
  FFF6F173  FB4284270100      mov.l   #byte_12784, r4  ; XREF OUT: 0x00012784:byte_12784
  FFF6F179  5845              movu.b  [r4], r5
  FFF6F17B  6145              cmp     #4, r5
  FFF6F17D  14                beq.s   loc_FFF6F181  ; XREF OUT: 0xFFF6F181:loc_FFF6F181
  FFF6F17E  6155              cmp     #5, r5
  FFF6F180  1C                bne.s   loc_FFF6F184  ; XREF OUT: 0xFFF6F184:loc_FFF6F184
loc_FFF6F181:
  ; XREF IN: 0xFFF6F17D(Code_Near_Jump)
  FFF6F181  39EF02            bsr.w   sub_FFF6F470  ; XREF OUT: 0xFFF6F470:sub_FFF6F470
loc_FFF6F184:
  ; XREF IN: 0xFFF6F180(Code_Near_Jump)
  FFF6F184  2EE0              bra.b   sub_FFF6F164  ; XREF OUT: 0xFFF6F164:sub_FFF6F164
