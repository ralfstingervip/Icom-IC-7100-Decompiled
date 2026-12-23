; ============================================================================
; Function: sub_FFF5AE35
; Address:  0xFFF5AE35 - 0xFFF5AE5E (size=41 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF34311 (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF4BBD1 (sub_FFF4BB9C) [Code_Near_Call]
;   <- 0xFFF4C574 (sub_FFF4C53A) [Code_Near_Call]
;   <- 0xFFF4CCDF (sub_FFF4CCC5) [Code_Near_Call]
;   <- 0xFFF4CF78 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D00E (sub_FFF4CFF7) [Code_Near_Call]
;   <- 0xFFF53301 (sub_FFF532AD) [Code_Near_Call]
;   <- 0xFFF56A24 (sub_FFF569C3) [Code_Near_Call]
;   <- 0xFFF574E2 (sub_FFF57469) [Code_Near_Call]
;   <- 0xFFF588B8 (sub_FFF58894) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF5AE35:
  ; XREF IN: 0xFFF34311(Code_Near_Call), 0xFFF4BBD1(Code_Near_Call), 0xFFF4C574(Code_Near_Call), 0xFFF4CCDF(Code_Near_Call), 0xFFF4CF78(Code_Near_Call), 0xFFF4D00E(Code_Near_Call), 0xFFF53301(Code_Near_Call), 0xFFF56A24(Code_Near_Call), ... (+2)
  FFF5AE35  5B23              movu.b  r2, r3
  FFF5AE37  FB22ECEB0000      mov.l   #byte_EBEC, r2  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF5AE3D  4423              cmp     [r2], r3
  FFF5AE3F  2905              blt.b   loc_FFF5AE44  ; XREF OUT: 0xFFF5AE44:loc_FFF5AE44
  FFF5AE41  6611              mov.l   #1, r1
  FFF5AE43  02                rts
loc_FFF5AE44:
  ; XREF IN: 0xFFF5AE3F(Code_Near_Jump)
  FFF5AE44  FB4244CF0000      mov.l   #byte_CF44, r4  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF5AE4A  FEC345            movu.b  [r3, r4], r5
  FFF5AE4D  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF5AE53  6375              mul     #7, r5
  FFF5AE55  4B52              add     r5, r2
  FFF5AE57  0516CDFF          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF5AE5B  6601              mov.l   #0, r1
  FFF5AE5D  02                rts
