; ============================================================================
; Function: sub_FFF53209
; Address:  0xFFF53209 - 0xFFF5322B (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51E26 (sub_FFF51DE2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D3C2 (sub_FFF4D3C2) [Code_Near_Call]
;   -> 0xFFF58FDE (sub_FFF58FDE) [Code_Near_Call]
; ============================================================================

sub_FFF53209:
  ; XREF IN: 0xFFF51E26(Code_Near_Call)
  FFF53209  7EA6              push.l  r6
  FFF5320B  FB5262EB0000      mov.l   #byte_EB62, r5  ; XREF OUT: 0x0000EB62:byte_EB62
  FFF53211  EF16              mov.l   r1, r6
  FFF53213  595185            movu.b  85h[r5], r1
  FFF53216  05ACA1FF          bsr.a   sub_FFF4D3C2  ; XREF OUT: 0xFFF4D3C2:sub_FFF4D3C2
  FFF5321A  EF12              mov.l   r1, r2
  FFF5321C  76018403          cmp     #384h, r1
  FFF53220  2208              bgeu.b  loc_FFF53228  ; XREF OUT: 0xFFF53228:loc_FFF53228
  FFF53222  EF61              mov.l   r6, r1
  FFF53224  05BA5D00          bsr.a   sub_FFF58FDE  ; XREF OUT: 0xFFF58FDE:sub_FFF58FDE
loc_FFF53228:
  ; XREF IN: 0xFFF53220(Code_Near_Jump)
  FFF53228  3F6601            rtsd    #4, r6-r6
