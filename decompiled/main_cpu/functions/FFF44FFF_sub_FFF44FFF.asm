; ============================================================================
; Function: sub_FFF44FFF
; Address:  0xFFF44FFF - 0xFFF4502C (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43DD2 (sub_FFF43BC1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF44FFF:
  ; XREF IN: 0xFFF43DD2(Code_Near_Call)
  FFF44FFF  7EA6              push.l  r6
  FFF45001  EF16              mov.l   r1, r6
  FFF45003  FB1272DC0000      mov.l   #byte_DC72, r1  ; XREF OUT: 0x0000DC72:byte_DC72
  FFF45009  6683              mov.l   #8, r3
  FFF4500B  EF62              mov.l   r6, r2
  FFF4500D  05EE6503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF45011  6101              cmp     #0, r1
  FFF45013  2016              beq.b   loc_FFF45029  ; XREF OUT: 0xFFF45029:loc_FFF45029
  FFF45015  FB1272DC0000      mov.l   #byte_DC72, r1  ; XREF OUT: 0x0000DC72:byte_DC72
  FFF4501B  6683              mov.l   #8, r3
  FFF4501D  EF62              mov.l   r6, r2
  FFF4501F  7F8F              smovf
  FFF45021  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45027  F055              bset    #5, [r5].b
loc_FFF45029:
  ; XREF IN: 0xFFF45013(Code_Near_Jump)
  FFF45029  3F6601            rtsd    #4, r6-r6
