; ============================================================================
; Function: sub_FFF6B630
; Address:  0xFFF6B630 - 0xFFF6B639 (size=9 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF2E1E8 (sub_FFF37AED) [Code_Near_Call]
;   <- 0xFFF2E245 (sub_FFF37AED) [Code_Near_Call]
;   <- 0xFFF3B180 (sub_FFF3B164) [Code_Near_Call]
;   <- 0xFFF3B225 (sub_FFF3B1FD) [Code_Near_Call]
;   <- 0xFFF62B72 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF6971A (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69A4D (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69A75 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6B67E (sub_FFF6B639) [Code_Near_Call]
;   <- 0xFFF6B6D0 (sub_FFF6B68D) [Code_Near_Call]
;   <- 0xFFF6B865 (sub_FFF6B843) [Code_Near_Call]
;   <- 0xFFF6B8B9 (sub_FFF6B8AC) [Code_Near_Call]
;   <- 0xFFF6BC87 (sub_FFF6BC85) [Code_Near_Call]
; ============================================================================

sub_FFF6B630:
  ; XREF IN: 0xFFF2E1E8(Code_Near_Call), 0xFFF2E245(Code_Near_Call), 0xFFF3B180(Code_Near_Call), 0xFFF3B225(Code_Near_Call), 0xFFF62B72(Code_Near_Call), 0xFFF6971A(Code_Near_Call), 0xFFF69A4D(Code_Near_Call), 0xFFF69A75(Code_Near_Call), ... (+5)
  FFF6B630  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B636  B8C1              movu.w  4[r4], r1
  FFF6B638  02                rts
