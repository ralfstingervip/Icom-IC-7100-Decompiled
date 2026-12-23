; ============================================================================
; Function: sub_FFF06ECA
; Address:  0xFFF06ECA - 0xFFF06EED (size=35 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF058AB (sub_FFF0589D) [Code_Near_Call]
;   <- 0xFFF3E688 (sub_FFF3E674) [Code_Near_Call]
;   <- 0xFFF3EC02 (sub_FFF3EBF0) [Code_Near_Call]
;   <- 0xFFF3EECB (sub_FFF3EEC4) [Code_Near_Call]
;   <- 0xFFF3EEEC (sub_FFF3EEE5) [Code_Near_Call]
;   <- 0xFFF3EFDF (sub_FFF3EFC1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E945 (sub_FFF3E945) [Code_Near_Call]
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF06EFF (sub_FFF06EFF) [Code_Near_Jump]
; ============================================================================

sub_FFF06ECA:
  ; XREF IN: 0xFFF058AB(Code_Near_Call), 0xFFF3E688(Code_Near_Call), 0xFFF3EC02(Code_Near_Call), 0xFFF3EECB(Code_Near_Call), 0xFFF3EEEC(Code_Near_Call), 0xFFF3EFDF(Code_Near_Call)
  FFF06ECA  057B7A03          bsr.a   sub_FFF3E945  ; XREF OUT: 0xFFF3E945:sub_FFF3E945
  FFF06ECE  6101              cmp     #0, r1
  FFF06ED0  14                beq.s   loc_FFF06ED4  ; XREF OUT: 0xFFF06ED4:loc_FFF06ED4
  FFF06ED1  391C00            bsr.w   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
loc_FFF06ED4:
  ; XREF IN: 0xFFF06ED0(Code_Near_Jump)
  FFF06ED4  FB52AED50000      mov.l   #byte_D5AE, r5  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF06EDA  5854              movu.b  [r5], r4
  FFF06EDC  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF06EE2  F456              btst    #6, [r5].b
  FFF06EE4  FCDB52            scgeu.l r5
  FFF06EE7  4754              cmp     r5, r4
  FFF06EE9  1B                bne.s   loc_FFF06EEC  ; XREF OUT: 0xFFF06EEC:loc_FFF06EEC
  FFF06EEA  2E15              bra.b   sub_FFF06EFF  ; XREF OUT: 0xFFF06EFF:sub_FFF06EFF
loc_FFF06EEC:
  ; XREF IN: 0xFFF06EE9(Code_Near_Jump)
  FFF06EEC  02                rts
