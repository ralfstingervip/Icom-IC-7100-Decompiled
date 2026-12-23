; ============================================================================
; Function: sub_FFF04C76
; Address:  0xFFF04C76 - 0xFFF04C88 (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF04D41 (sub_FFF04CD1) [Code_Near_Call]
;   <- 0xFFF04D7B (sub_FFF04D5B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04C68 (sub_FFF04C68) [Code_Near_Call]
; ============================================================================

sub_FFF04C76:
  ; XREF IN: 0xFFF04D41(Code_Near_Call), 0xFFF04D7B(Code_Near_Call)
  FFF04C76  7EA6              push.l  r6
  FFF04C78  5B11              movu.b  r1, r1
  FFF04C7A  FB62B2C10000      mov.l   #byte_C1B2, r6  ; XREF OUT: 0x0000C1B2:byte_C1B2
  FFF04C80  39E8FF            bsr.w   sub_FFF04C68  ; XREF OUT: 0xFFF04C68:sub_FFF04C68
  FFF04C83  4B61              add     r6, r1
  FFF04C85  3F6601            rtsd    #4, r6-r6
