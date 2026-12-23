; ============================================================================
; Function: sub_FFF47FB5
; Address:  0xFFF47FB5 - 0xFFF47FE7 (size=50 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47DCC (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF48E61 (sub_FFF48E5B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF480C4 (sub_FFF480C4) [Code_Near_Call]
;   -> 0xFFF48109 (sub_FFF48109) [Code_Near_Call]
; ============================================================================

sub_FFF47FB5:
  ; XREF IN: 0xFFF47DCC(Code_Near_Call), 0xFFF48E61(Code_Near_Call)
  FFF47FB5  7EA6              push.l  r6
  FFF47FB7  5B22              movu.b  r2, r2
  FFF47FB9  EF16              mov.l   r1, r6
  FFF47FBB  390901            bsr.w   sub_FFF480C4  ; XREF OUT: 0xFFF480C4:sub_FFF480C4
  FFF47FBE  6111              cmp     #1, r1
  FFF47FC0  2022              beq.b   loc_FFF47FE2  ; XREF OUT: 0xFFF47FE2:loc_FFF47FE2
  FFF47FC2  75434E            mov.l   #4Eh, r3 ; 'N'
  FFF47FC5  6692              mov.l   #9, r2
  FFF47FC7  EF61              mov.l   r6, r1
  FFF47FC9  394001            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47FCC  6111              cmp     #1, r1
  FFF47FCE  2014              beq.b   loc_FFF47FE2  ; XREF OUT: 0xFFF47FE2:loc_FFF47FE2
  FFF47FD0  754345            mov.l   #45h, r3 ; 'E'
  FFF47FD3  6692              mov.l   #9, r2
  FFF47FD5  EF61              mov.l   r6, r1
  FFF47FD7  393201            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47FDA  6111              cmp     #1, r1
  FFF47FDC  16                beq.s   loc_FFF47FE2  ; XREF OUT: 0xFFF47FE2:loc_FFF47FE2
  FFF47FDD  6601              mov.l   #0, r1
  FFF47FDF  3F6601            rtsd    #4, r6-r6
loc_FFF47FE2:
  ; XREF IN: 0xFFF47FC0(Code_Near_Jump), 0xFFF47FCE(Code_Near_Jump), 0xFFF47FDC(Code_Near_Jump)
  FFF47FE2  6611              mov.l   #1, r1
  FFF47FE4  3F6601            rtsd    #4, r6-r6
