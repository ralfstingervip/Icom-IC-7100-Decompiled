; ============================================================================
; Function: sub_FFF5763B
; Address:  0xFFF5763B - 0xFFF57661 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57856 (sub_FFF4C9CA) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF575B1 (sub_FFF575B1) [Code_Near_Call]
;   -> 0xFFF57411 (sub_FFF57411) [Code_Near_Call]
;   -> 0xFFF57469 (sub_FFF57469) [Code_Near_Call]
; ============================================================================

sub_FFF5763B:
  ; XREF IN: 0xFFF57856(Code_Near_Call)
  FFF5763B  7EA6              push.l  r6
  FFF5763D  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57643  A8CD              mov.l   0Ch[r4], r5
  FFF57645  6275              add     #7, r5
  FFF57647  EC55              mov.l   [r5], r5
  FFF57649  6105              cmp     #0, r5
  FFF5764B  2013              beq.b   loc_FFF5765E  ; XREF OUT: 0xFFF5765E:loc_FFF5765E
  FFF5764D  39B8FD            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF57650  EF16              mov.l   r1, r6
  FFF57652  395FFF            bsr.w   sub_FFF575B1  ; XREF OUT: 0xFFF575B1:sub_FFF575B1
  FFF57655  4761              cmp     r6, r1
  FFF57657  17                beq.s   loc_FFF5765E  ; XREF OUT: 0xFFF5765E:loc_FFF5765E
  FFF57658  39B9FD            bsr.w   sub_FFF57411  ; XREF OUT: 0xFFF57411:sub_FFF57411
  FFF5765B  390EFE            bsr.w   sub_FFF57469  ; XREF OUT: 0xFFF57469:sub_FFF57469
loc_FFF5765E:
  ; XREF IN: 0xFFF5764B(Code_Near_Jump), 0xFFF57657(Code_Near_Jump)
  FFF5765E  3F6601            rtsd    #4, r6-r6
