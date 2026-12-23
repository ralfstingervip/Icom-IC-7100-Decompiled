; ============================================================================
; Function: sub_FFF445DE
; Address:  0xFFF445DE - 0xFFF445EC (size=14 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF11C9E (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF13004 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF13039 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF130FB (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF18517 (sub_FFF18461) [Code_Near_Call]
;   <- 0xFFF18DC1 (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF41B5E (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4DD47 (sub_FFF4DD34) [Code_Near_Call]
;   <- 0xFFF6AA37 (sub_FFF6AA19) [Code_Near_Call]
;   <- 0xFFF6AA68 (sub_FFF6AA4A) [Code_Near_Call]
;   <- 0xFFF6AAA0 (sub_FFF6AA7B) [Code_Near_Call]
;   <- 0xFFF6AAE3 (sub_FFF6AABE) [Code_Near_Call]
;   <- 0xFFF6AD05 (sub_FFF6ACDE) [Code_Near_Call]
;   <- 0xFFF6AD46 (sub_FFF6AD1F) [Code_Near_Call]
;   <- 0xFFF6AD8F (sub_FFF6AD60) [Code_Near_Call]
;   <- 0xFFF6ADDF (sub_FFF6ADB0) [Code_Near_Call]
; ============================================================================

sub_FFF445DE:
  ; XREF IN: 0xFFF11C9E(Code_Near_Call), 0xFFF13004(Code_Near_Call), 0xFFF13039(Code_Near_Call), 0xFFF130FB(Code_Near_Call), 0xFFF18517(Code_Near_Call), 0xFFF18DC1(Code_Near_Call), 0xFFF41B5E(Code_Near_Call), 0xFFF4DD47(Code_Near_Call), ... (+8)
  FFF445DE  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF445E4  F456              btst    #6, [r5].b
  FFF445E6  FCDB52            scgeu.l r5
  FFF445E9  EF51              mov.l   r5, r1
  FFF445EB  02                rts
