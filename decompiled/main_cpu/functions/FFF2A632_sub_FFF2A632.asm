; ============================================================================
; Function: sub_FFF2A632
; Address:  0xFFF2A632 - 0xFFF2A64F (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB86 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2AFDF (sub_FFF2AFDF) [Code_Near_Call]
;   -> 0xFFF2B010 (sub_FFF2B010) [Code_Near_Call]
; ============================================================================

sub_FFF2A632:
  ; XREF IN: 0xFFF1BB86(Code_Near_Call)
  FFF2A632  7EA6              push.l  r6
  FFF2A634  754664            mov.l   #64h, r6 ; 'd'
loc_FFF2A637:
  ; XREF IN: 0xFFF2A64A(Code_Near_Jump)
  FFF2A637  6602              mov.l   #0, r2
  FFF2A639  EF61              mov.l   r6, r1
  FFF2A63B  39A409            bsr.w   sub_FFF2AFDF  ; XREF OUT: 0xFFF2AFDF:sub_FFF2AFDF
  FFF2A63E  6602              mov.l   #0, r2
  FFF2A640  EF61              mov.l   r6, r1
  FFF2A642  6216              add     #1, r6
  FFF2A644  39CC09            bsr.w   sub_FFF2B010  ; XREF OUT: 0xFFF2B010:sub_FFF2B010
  FFF2A647  75566D            cmp     #6Dh, r6 ; 'm'
  FFF2A64A  2BED              ble.b   loc_FFF2A637  ; XREF OUT: 0xFFF2A637:loc_FFF2A637
  FFF2A64C  3F6601            rtsd    #4, r6-r6
