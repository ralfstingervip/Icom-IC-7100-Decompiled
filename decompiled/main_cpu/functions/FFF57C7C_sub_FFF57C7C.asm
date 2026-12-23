; ============================================================================
; Function: sub_FFF57C7C
; Address:  0xFFF57C7C - 0xFFF57C8E (size=18 bytes, chunks=1)
; Callers (15):
;   <- 0xFFF0F601 (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F60A (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF0F73B (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF1EB42 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1EB4B (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF22458 (sub_FFF223EC) [Code_Near_Call]
;   <- 0xFFF3A23D (sub_FFF3A224) [Code_Near_Call]
;   <- 0xFFF3A794 (sub_FFF3A786) [Code_Near_Call]
;   <- 0xFFF3C7FF (sub_FFF3C7F9) [Code_Near_Call]
;   <- 0xFFF3C8E6 (sub_FFF3C8E0) [Code_Near_Call]
;   <- 0xFFF3C9A7 (sub_FFF3C9A1) [Code_Near_Call]
;   <- 0xFFF3C9B3 (sub_FFF3C9A1) [Code_Near_Call]
;   <- 0xFFF4B32A (sub_FFF4B324) [Code_Near_Call]
;   <- 0xFFF4B333 (sub_FFF4B324) [Code_Near_Call]
;   <- 0xFFF53567 (sub_FFF53559) [Code_Near_Call]
; ============================================================================

sub_FFF57C7C:
  ; XREF IN: 0xFFF0F601(Code_Near_Call), 0xFFF0F60A(Code_Near_Call), 0xFFF0F73B(Code_Near_Call), 0xFFF1EB42(Code_Near_Call), 0xFFF1EB4B(Code_Near_Call), 0xFFF22458(Code_Near_Call), 0xFFF3A23D(Code_Near_Call), 0xFFF3A794(Code_Near_Call), ... (+7)
  FFF57C7C  5B14              movu.b  r1, r4
  FFF57C7E  6601              mov.l   #0, r1
  FFF57C80  6154              cmp     #5, r4
  FFF57C82  280B              bge.b   loc_FFF57C8D  ; XREF OUT: 0xFFF57C8D:loc_FFF57C8D
  FFF57C84  FB521CF70000      mov.l   #byte_F71C, r5  ; XREF OUT: 0x0000F71C:byte_F71C
  FFF57C8A  FEC451            movu.b  [r4, r5], r1
loc_FFF57C8D:
  ; XREF IN: 0xFFF57C82(Code_Near_Jump)
  FFF57C8D  02                rts
