; ============================================================================
; Function: sub_FFF1A920
; Address:  0xFFF1A920 - 0xFFF1A938 (size=24 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF09AF2 (sub_FFF09AB3) [Code_Near_Call]
;   <- 0xFFF0A8C9 (sub_FFF0A89F) [Code_Near_Call]
;   <- 0xFFF0B629 (sub_FFF0B5FB) [Code_Near_Call]
;   <- 0xFFF12B95 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1E775 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF2384A (sub_FFF2381A) [Code_Near_Call]
;   <- 0xFFF26734 (sub_FFF266AD) [Code_Near_Call]
;   <- 0xFFF27B0A (sub_FFF27A65) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1A8D3 (sub_FFF1A8D3) [Code_Near_Call]
; ============================================================================

sub_FFF1A920:
  ; XREF IN: 0xFFF09AF2(Code_Near_Call), 0xFFF0A8C9(Code_Near_Call), 0xFFF0B629(Code_Near_Call), 0xFFF12B95(Code_Near_Call), 0xFFF1E775(Code_Near_Call), 0xFFF2384A(Code_Near_Call), 0xFFF26734(Code_Near_Call), 0xFFF27B0A(Code_Near_Call)
  FFF1A920  7EA6              push.l  r6
  FFF1A922  5B11              movu.b  r1, r1
  FFF1A924  5B22              movu.b  r2, r2
  FFF1A926  5B33              movu.b  r3, r3
  FFF1A928  39ABFF            bsr.w   sub_FFF1A8D3  ; XREF OUT: 0xFFF1A8D3:sub_FFF1A8D3
  FFF1A92B  7546FF            mov.l   #-1, r6
  FFF1A92E  6101              cmp     #0, r1
  FFF1A930  13                beq.s   loc_FFF1A933  ; XREF OUT: 0xFFF1A933:loc_FFF1A933
  FFF1A931  5816              movu.b  [r1], r6
loc_FFF1A933:
  ; XREF IN: 0xFFF1A930(Code_Near_Jump)
  FFF1A933  EF61              mov.l   r6, r1
  FFF1A935  3F6601            rtsd    #4, r6-r6
