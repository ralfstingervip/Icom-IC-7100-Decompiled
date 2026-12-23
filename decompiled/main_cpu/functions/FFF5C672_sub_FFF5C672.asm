; ============================================================================
; Function: sub_FFF5C672
; Address:  0xFFF5C672 - 0xFFF5C68F (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5C7FC (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF5C672:
  ; XREF IN: 0xFFF5C7FC(Code_Near_Call)
  FFF5C672  7EA6              push.l  r6
  FFF5C674  EF26              mov.l   r2, r6
  FFF5C676  FB2227150100      mov.l   #byte_11527, r2  ; XREF OUT: 0x00011527:byte_11527
  FFF5C67C  6693              mov.l   #9, r3
  FFF5C67E  7F8F              smovf
  FFF5C680  FB2230150100      mov.l   #byte_11530, r2  ; XREF OUT: 0x00011530:byte_11530
  FFF5C686  66A3              mov.l   #0Ah, r3
  FFF5C688  EF61              mov.l   r6, r1
  FFF5C68A  7F8F              smovf
  FFF5C68C  3F6601            rtsd    #4, r6-r6
