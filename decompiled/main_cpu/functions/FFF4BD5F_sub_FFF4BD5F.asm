; ============================================================================
; Function: sub_FFF4BD5F
; Address:  0xFFF4BD5F - 0xFFF4BD9F (size=64 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4BD16 (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4BDFD (sub_FFF4BDD6) [Code_Near_Call]
;   <- 0xFFF4BE23 (sub_FFF4BE1B) [Code_Near_Call]
;   <- 0xFFF4BE48 (sub_FFF4BE3F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58E39 (sub_FFF58E39) [Code_Near_Call]
;   -> 0xFFF58D7D (sub_FFF58D7D) [Code_Near_Call]
; ============================================================================

sub_FFF4BD5F:
  ; XREF IN: 0xFFF4BD16(Code_Near_Call), 0xFFF4BDFD(Code_Near_Call), 0xFFF4BE23(Code_Near_Call), 0xFFF4BE48(Code_Near_Call)
  FFF4BD5F  6E68              pushm   r6-r8
  FFF4BD61  5F11              movu.w  r1, r1
  FFF4BD63  6618              mov.l   #1, r8
  FFF4BD65  6101              cmp     #0, r1
  FFF4BD67  2031              beq.b   loc_FFF4BD98  ; XREF OUT: 0xFFF4BD98:loc_FFF4BD98
  FFF4BD69  FB52FA390000      mov.l   #byte_39FA, r5  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BD6F  6111              cmp     #1, r1
  FFF4BD71  18                bne.s   loc_FFF4BD79  ; XREF OUT: 0xFFF4BD79:loc_FFF4BD79
  FFF4BD72  F55696            btst    #6, 96h[r5].b
  FFF4BD75  2123              bne.b   loc_FFF4BD98  ; XREF OUT: 0xFFF4BD98:loc_FFF4BD98
  FFF4BD77  2E23              bra.b   loc_FFF4BD9A  ; XREF OUT: 0xFFF4BD9A:loc_FFF4BD9A
loc_FFF4BD79:
  ; XREF IN: 0xFFF4BD71(Code_Near_Jump)
  FFF4BD79  F55596            btst    #5, 96h[r5].b
  FFF4BD7C  201E              beq.b   loc_FFF4BD9A  ; XREF OUT: 0xFFF4BD9A:loc_FFF4BD9A
  FFF4BD7E  6021              sub     #2, r1
  FFF4BD80  5F16              movu.w  r1, r6
  FFF4BD82  5D574A            movu.w  94h[r5], r7
  FFF4BD85  EF61              mov.l   r6, r1
  FFF4BD87  05B2D000          bsr.a   sub_FFF58E39  ; XREF OUT: 0xFFF58E39:sub_FFF58E39
  FFF4BD8B  4717              cmp     r1, r7
  FFF4BD8D  210D              bne.b   loc_FFF4BD9A  ; XREF OUT: 0xFFF4BD9A:loc_FFF4BD9A
  FFF4BD8F  EF61              mov.l   r6, r1
  FFF4BD91  05ECCF00          bsr.a   sub_FFF58D7D  ; XREF OUT: 0xFFF58D7D:sub_FFF58D7D
  FFF4BD95  6101              cmp     #0, r1
  FFF4BD97  1B                bne.s   loc_FFF4BD9A  ; XREF OUT: 0xFFF4BD9A:loc_FFF4BD9A
loc_FFF4BD98:
  ; XREF IN: 0xFFF4BD67(Code_Near_Jump), 0xFFF4BD75(Code_Near_Jump)
  FFF4BD98  6608              mov.l   #0, r8
loc_FFF4BD9A:
  ; XREF IN: 0xFFF4BD77(Code_Near_Jump), 0xFFF4BD7C(Code_Near_Jump), 0xFFF4BD8D(Code_Near_Jump), 0xFFF4BD97(Code_Near_Jump)
  FFF4BD9A  EF81              mov.l   r8, r1
  FFF4BD9C  3F6803            rtsd    #0Ch, r6-r8
