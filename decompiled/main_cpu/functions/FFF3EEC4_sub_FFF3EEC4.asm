; ============================================================================
; Function: sub_FFF3EEC4
; Address:  0xFFF3EEC4 - 0xFFF3EED3 (size=15 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF058F4 (sub_FFF058BA) [Code_Near_Call]
;   <- 0xFFF05AE2 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF07907 (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF0F94E (sub_FFF0F940) [Code_Near_Call]
;   <- 0xFFF21791 (sub_FFF21764) [Code_Near_Jump]
;   <- 0xFFF227E3 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF229E2 (sub_FFF229AE) [Code_Near_Jump]
;   <- 0xFFF3A66E (sub_FFF3A59C) [Code_Near_Call]
;   <- 0xFFF3AC1F (sub_FFF3AC07) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3EDF6 (sub_FFF3EDF6) [Code_Near_Call]
;   -> 0xFFF3D9C6 (sub_FFF3D9C6) [Code_Near_Call]
;   -> 0xFFF06ECA (sub_FFF06ECA) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Jump]
; ============================================================================

sub_FFF3EEC4:
  ; XREF IN: 0xFFF058F4(Code_Near_Call), 0xFFF05AE2(Code_Near_Call), 0xFFF07907(Code_Near_Call), 0xFFF0F94E(Code_Near_Call), 0xFFF21791(Code_Near_Jump), 0xFFF227E3(Code_Near_Call), 0xFFF229E2(Code_Near_Jump), 0xFFF3A66E(Code_Near_Call), ... (+1)
  FFF3EEC4  3932FF            bsr.w   sub_FFF3EDF6  ; XREF OUT: 0xFFF3EDF6:sub_FFF3EDF6
  FFF3EEC7  05FFEAFF          bsr.a   sub_FFF3D9C6  ; XREF OUT: 0xFFF3D9C6:sub_FFF3D9C6
  FFF3EECB  05FF7FFC          bsr.a   sub_FFF06ECA  ; XREF OUT: 0xFFF06ECA:sub_FFF06ECA
  FFF3EECF  6611              mov.l   #1, r1
  FFF3EED1  2E6A              bra.b   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
