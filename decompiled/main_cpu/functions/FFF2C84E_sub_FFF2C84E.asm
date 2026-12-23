; ============================================================================
; Function: sub_FFF2C84E
; Address:  0xFFF2C84E - 0xFFF2C86F (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C836 (sub_FFF2C813) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Call]
; ============================================================================

sub_FFF2C84E:
  ; XREF IN: 0xFFF2C836(Code_Near_Call)
  FFF2C84E  7EA6              push.l  r6
  FFF2C850  5B14              movu.b  r1, r4
  FFF2C852  FB62DAC20000      mov.l   #byte_C2DA, r6  ; XREF OUT: 0x0000C2DA:byte_C2DA
  FFF2C858  4B46              add     r4, r6
  FFF2C85A  5865              movu.b  [r6], r5
  FFF2C85C  714126            add     #26h, r4, r1 ; '&'
  FFF2C85F  FD74D501          xor     #1, r5
  FFF2C863  C365              mov.b   r5, [r6]
  FFF2C865  5F11              movu.w  r1, r1
  FFF2C867  39A1F5            bsr.w   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
  FFF2C86A  5861              movu.b  [r6], r1
  FFF2C86C  3F6601            rtsd    #4, r6-r6
