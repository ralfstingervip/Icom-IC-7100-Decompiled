; ============================================================================
; Function: sub_FFF55CB0
; Address:  0xFFF55CB0 - 0xFFF55CC7 (size=23 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF556DF (sub_FFF556B8) [Code_Near_Call]
;   <- 0xFFF55A2D (sub_FFF55A13) [Code_Near_Call]
;   <- 0xFFF55C0B (sub_FFF55BF4) [Code_Near_Call]
;   <- 0xFFF55C40 (sub_FFF55C27) [Code_Near_Call]
;   <- 0xFFF55C85 (sub_FFF55C5C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
; ============================================================================

sub_FFF55CB0:
  ; XREF IN: 0xFFF556DF(Code_Near_Call), 0xFFF55A2D(Code_Near_Call), 0xFFF55C0B(Code_Near_Call), 0xFFF55C40(Code_Near_Call), 0xFFF55C85(Code_Near_Call)
  FFF55CB0  7EA6              push.l  r6
  FFF55CB2  5B11              movu.b  r1, r1
  FFF55CB4  6616              mov.l   #1, r6
  FFF55CB6  6101              cmp     #0, r1
  FFF55CB8  10                beq.s   loc_FFF55CC0  ; XREF OUT: 0xFFF55CC0:loc_FFF55CC0
  FFF55CB9  05B75E00          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF55CBD  6101              cmp     #0, r1
  FFF55CBF  13                beq.s   loc_FFF55CC2  ; XREF OUT: 0xFFF55CC2:loc_FFF55CC2
loc_FFF55CC0:
  ; XREF IN: 0xFFF55CB8(Code_Near_Jump)
  FFF55CC0  6606              mov.l   #0, r6
loc_FFF55CC2:
  ; XREF IN: 0xFFF55CBF(Code_Near_Jump)
  FFF55CC2  EF61              mov.l   r6, r1
  FFF55CC4  3F6601            rtsd    #4, r6-r6
