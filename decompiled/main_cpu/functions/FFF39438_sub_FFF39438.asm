; ============================================================================
; Function: sub_FFF39438
; Address:  0xFFF39438 - 0xFFF39460 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1D099 (sub_FFF1CF3E) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF02C47 (sub_FFF02C47) [Code_Near_Call]
;   -> 0xFFF02EA8 (sub_FFF02EA8) [Code_Near_Call]
;   -> 0xFFF02CF0 (sub_FFF02CF0) [Code_Near_Call]
; ============================================================================

sub_FFF39438:
  ; XREF IN: 0xFFF1D099(Code_Near_Call)
  FFF39438  6040              sub     #4, sp
  FFF3943A  050D98FC          bsr.a   sub_FFF02C47  ; XREF OUT: 0xFFF02C47:sub_FFF02C47
  FFF3943E  754146            mov.l   #46h, r1 ; 'F'
  FFF39441  05679AFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39445  6601              mov.l   #0, r1
  FFF39447  76218F00          and     #8Fh, r1
  FFF3944B  C301              mov.b   r1, 4+var_4[sp]
  FFF3944D  055B9AFC          bsr.a   sub_FFF02EA8  ; XREF OUT: 0xFFF02EA8:sub_FFF02EA8
  FFF39451  059F98FC          bsr.a   sub_FFF02CF0  ; XREF OUT: 0xFFF02CF0:sub_FFF02CF0
  FFF39455  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3945A  F2580F53          bclr    #0, 530Fh[r5].b
  FFF3945E  6701              rtsd    #1
