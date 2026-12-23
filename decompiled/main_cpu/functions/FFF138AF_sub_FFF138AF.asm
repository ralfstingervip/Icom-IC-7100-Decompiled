; ============================================================================
; Function: sub_FFF138AF
; Address:  0xFFF138AF - 0xFFF138C8 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF18E89 (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF28FEB (sub_FFF28FBC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF133E1 (sub_FFF133E1) [Code_Near_Jump]
; ============================================================================

sub_FFF138AF:
  ; XREF IN: 0xFFF18E89(Code_Near_Call), 0xFFF28FEB(Code_Near_Call)
  FFF138AF  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF138B5  EC45              mov.l   [r4], r5
  FFF138B7  FB4274040000      mov.l   #byte_474, r4  ; XREF OUT: 0x00000474:byte_474
  FFF138BD  E345              mov.l   r5, [r4]
  FFF138BF  7C01              btst    #0, r1
  FFF138C1  FCE94202          bmgeu   #2, 2[r4].b
  FFF138C5  381CFB            bra.w   sub_FFF133E1  ; XREF OUT: 0xFFF133E1:sub_FFF133E1
