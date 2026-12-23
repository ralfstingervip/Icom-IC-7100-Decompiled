; ============================================================================
; Function: sub_FFFFC14C
; Address:  0xFFFFC14C - 0xFFFFC163 (size=23 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0695C (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFFFC219 (sub_FFFFC1AF) [Code_Near_Call]
;   <- 0xFFFFC2EB (sub_FFFFC2A1) [Code_Near_Call]
;   <- 0xFFFFC7A1 (sub_FFFFC651) [Code_Near_Call]
; ============================================================================

sub_FFFFC14C:
  ; XREF IN: 0xFFF0695C(Code_Near_Call), 0xFFFFC219(Code_Near_Call), 0xFFFFC2EB(Code_Near_Call), 0xFFFFC7A1(Code_Near_Call)
  FFFFC14C  6040              sub     #4, sp
loc_FFFFC14E:
  ; XREF IN: 0xFFFFC15F(Code_Near_Jump)
  FFFFC14E  F80604            mov.l   #4, 4+var_4[sp]
loc_FFFFC151:
  ; XREF IN: 0xFFFFC15B(Code_Near_Jump)
  FFFFC151  EC0E              mov.l   4+var_4[sp], r14
  FFFFC153  601E              sub     #1, r14
  FFFFC155  E30E              mov.l   r14, 4+var_4[sp]
  FFFFC157  EC05              mov.l   4+var_4[sp], r5
  FFFFC159  6105              cmp     #0, r5
  FFFFC15B  21F6              bne.b   loc_FFFFC151  ; XREF OUT: 0xFFFFC151:loc_FFFFC151
  FFFFC15D  6011              sub     #1, r1
  FFFFC15F  21EF              bne.b   loc_FFFFC14E  ; XREF OUT: 0xFFFFC14E:loc_FFFFC14E
  FFFFC161  6701              rtsd    #1
