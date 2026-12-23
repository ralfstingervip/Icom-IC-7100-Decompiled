; ============================================================================
; Function: sub_FFF59E33
; Address:  0xFFF59E33 - 0xFFF59E54 (size=33 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF59D8B (sub_FFF59D8B) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF59E33:
  FFF59E33  7EA6              push.l  r6
  FFF59E35  5B11              movu.b  r1, r1
  FFF59E37  3954FF            bsr.w   sub_FFF59D8B  ; XREF OUT: 0xFFF59D8B:sub_FFF59D8B
  FFF59E3A  6606              mov.l   #0, r6
  FFF59E3C  EF12              mov.l   r1, r2
  FFF59E3E  7551FF            cmp     #-1, r1
  FFF59E41  200E              beq.b   loc_FFF59E4F  ; XREF OUT: 0xFFF59E4F:loc_FFF59E4F
  FFF59E43  FB1234F70000      mov.l   #byte_F734, r1  ; XREF OUT: 0x0000F734:byte_F734
  FFF59E49  05400CFC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF59E4D  EF16              mov.l   r1, r6
loc_FFF59E4F:
  ; XREF IN: 0xFFF59E41(Code_Near_Jump)
  FFF59E4F  5B61              movu.b  r6, r1
  FFF59E51  3F6601            rtsd    #4, r6-r6
