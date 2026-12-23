; ============================================================================
; Function: sub_FFF1A938
; Address:  0xFFF1A938 - 0xFFF1A958 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF09B09 (sub_FFF09AB3) [Code_Near_Call]
;   <- 0xFFF23867 (sub_FFF2381A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A8D3 (sub_FFF1A8D3) [Code_Near_Call]
; ============================================================================

sub_FFF1A938:
  ; XREF IN: 0xFFF09B09(Code_Near_Call), 0xFFF23867(Code_Near_Call)
  FFF1A938  7EA6              push.l  r6
  FFF1A93A  5B11              movu.b  r1, r1
  FFF1A93C  5B22              movu.b  r2, r2
  FFF1A93E  5B33              movu.b  r3, r3
  FFF1A940  EF46              mov.l   r4, r6
  FFF1A942  3991FF            bsr.w   sub_FFF1A8D3  ; XREF OUT: 0xFFF1A8D3:sub_FFF1A8D3
  FFF1A945  6101              cmp     #0, r1
  FFF1A947  200E              beq.b   loc_FFF1A955  ; XREF OUT: 0xFFF1A955:loc_FFF1A955
  FFF1A949  C316              mov.b   r6, [r1]
  FFF1A94B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1A951  F056              bset    #6, [r5].b
  FFF1A953  F054              bset    #4, [r5].b
loc_FFF1A955:
  ; XREF IN: 0xFFF1A947(Code_Near_Jump)
  FFF1A955  3F6601            rtsd    #4, r6-r6
