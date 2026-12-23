; ============================================================================
; Function: sub_FFF3ACD7
; Address:  0xFFF3ACD7 - 0xFFF3AD03 (size=44 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF1CDF8 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF29035 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF3AAE8 (sub_FFF3AADC) [Code_Near_Call]
;   <- 0xFFF3AD59 (sub_FFF3AD28) [Code_Near_Call]
;   <- 0xFFF3ADD9 (sub_FFF3AD60) [Code_Near_Call]
;   <- 0xFFF3C227 (sub_FFF3C0ED) [Code_Near_Call]
;   <- 0xFFF41B52 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF42721 (sub_FFF42629) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3AD03 (sub_FFF3AD03) [Code_Near_Call]
; ============================================================================

sub_FFF3ACD7:
  ; XREF IN: 0xFFF1CDF8(Code_Near_Call), 0xFFF29035(Code_Near_Call), 0xFFF3AAE8(Code_Near_Call), 0xFFF3AD59(Code_Near_Call), 0xFFF3ADD9(Code_Near_Call), 0xFFF3C227(Code_Near_Call), 0xFFF41B52(Code_Near_Call), 0xFFF42721(Code_Near_Call)
  FFF3ACD7  FB32AC080000      mov.l   #byte_8AC, r3  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3ACDD  5835              movu.b  [r3], r5
  FFF3ACDF  6105              cmp     #0, r5
  FFF3ACE1  2017              beq.b   loc_FFF3ACF8  ; XREF OUT: 0xFFF3ACF8:loc_FFF3ACF8
  FFF3ACE3  6601              mov.l   #0, r1
  FFF3ACE5  C331              mov.b   r1, [r3]
  FFF3ACE7  391C00            bsr.w   sub_FFF3AD03  ; XREF OUT: 0xFFF3AD03:sub_FFF3AD03
  FFF3ACEA  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3ACF0  5845              movu.b  [r4], r5
  FFF3ACF2  7635F000          or      #0F0h, r5
  FFF3ACF6  C345              mov.b   r5, [r4]
loc_FFF3ACF8:
  ; XREF IN: 0xFFF3ACE1(Code_Near_Jump)
  FFF3ACF8  FB32AC080000      mov.l   #byte_8AC, r3  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3ACFE  F9344E00          mov.b   #0, 4Eh[r3]
  FFF3AD02  02                rts
