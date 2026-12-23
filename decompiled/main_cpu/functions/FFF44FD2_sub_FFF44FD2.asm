; ============================================================================
; Function: sub_FFF44FD2
; Address:  0xFFF44FD2 - 0xFFF44FFF (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43DCB (sub_FFF43BC1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF44FD2:
  ; XREF IN: 0xFFF43DCB(Code_Near_Call)
  FFF44FD2  7EA6              push.l  r6
  FFF44FD4  EF16              mov.l   r1, r6
  FFF44FD6  FB126ADC0000      mov.l   #byte_DC6A, r1  ; XREF OUT: 0x0000DC6A:byte_DC6A
  FFF44FDC  6683              mov.l   #8, r3
  FFF44FDE  EF62              mov.l   r6, r2
  FFF44FE0  051B6603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF44FE4  6101              cmp     #0, r1
  FFF44FE6  2016              beq.b   loc_FFF44FFC  ; XREF OUT: 0xFFF44FFC:loc_FFF44FFC
  FFF44FE8  FB126ADC0000      mov.l   #byte_DC6A, r1  ; XREF OUT: 0x0000DC6A:byte_DC6A
  FFF44FEE  6683              mov.l   #8, r3
  FFF44FF0  EF62              mov.l   r6, r2
  FFF44FF2  7F8F              smovf
  FFF44FF4  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44FFA  F055              bset    #5, [r5].b
loc_FFF44FFC:
  ; XREF IN: 0xFFF44FE6(Code_Near_Jump)
  FFF44FFC  3F6601            rtsd    #4, r6-r6
