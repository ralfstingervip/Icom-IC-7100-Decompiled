; ============================================================================
; Function: sub_FFF59D52
; Address:  0xFFF59D52 - 0xFFF59D8B (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4F126 (sub_FFF4EEE5) [Code_Near_Call]
;   <- 0xFFF59B2C (sub_FFF59AB8) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Jump]
; ============================================================================

sub_FFF59D52:
  ; XREF IN: 0xFFF4F126(Code_Near_Call), 0xFFF59B2C(Code_Near_Call)
  FFF59D52  7EA6              push.l  r6
  FFF59D54  6040              sub     #4, sp
  FFF59D56  C301              mov.b   r1, 4+var_4[sp]
  FFF59D58  6471              and     #7, r1
  FFF59D5A  6603              mov.l   #0, r3
  FFF59D5C  6111              cmp     #1, r1
  FFF59D5E  14                beq.s   loc_FFF59D62  ; XREF OUT: 0xFFF59D62:loc_FFF59D62
  FFF59D5F  6121              cmp     #2, r1
  FFF59D61  1B                bne.s   loc_FFF59D64  ; XREF OUT: 0xFFF59D64:loc_FFF59D64
loc_FFF59D62:
  ; XREF IN: 0xFFF59D5E(Code_Near_Jump)
  FFF59D62  6613              mov.l   #1, r3
loc_FFF59D64:
  ; XREF IN: 0xFFF59D61(Code_Near_Jump)
  FFF59D64  5B26              movu.b  r2, r6
  FFF59D66  6016              sub     #1, r6
  FFF59D68  FB122DF70000      mov.l   #byte_F72D, r1  ; XREF OUT: 0x0000F72D:byte_F72D
  FFF59D6E  EF62              mov.l   r6, r2
  FFF59D70  05300DFC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF59D74  6603              mov.l   #0, r3
  FFF59D76  F406              btst    #6, [sp].b
  FFF59D78  13                beq.s   loc_FFF59D7B  ; XREF OUT: 0xFFF59D7B:loc_FFF59D7B
  FFF59D79  6613              mov.l   #1, r3
loc_FFF59D7B:
  ; XREF IN: 0xFFF59D78(Code_Near_Jump)
  FFF59D7B  FB1234F70000      mov.l   #byte_F734, r1  ; XREF OUT: 0x0000F734:byte_F734
  FFF59D81  EF62              mov.l   r6, r2
  FFF59D83  6240              add     #4, sp
  FFF59D85  7EB6              pop     r6
  FFF59D87  04190DFC          bra.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
