; ============================================================================
; Function: sub_FFF79CED
; Address:  0xFFF79CED - 0xFFF79CFD (size=16 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF61032 (sub_FFF60E76) [Code_Near_Call]
;   <- 0xFFF64B90 (sub_FFF64B25) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF71A5E (sub_FFF71A5E) [Code_Near_Call]
; ============================================================================

sub_FFF79CED:
  ; XREF IN: 0xFFF61032(Code_Near_Call), 0xFFF64B90(Code_Near_Call)
  FFF79CED  6040              sub     #4, sp
  FFF79CEF  6601              mov.l   #0, r1
  FFF79CF1  C301              mov.b   r1, 4+var_4[sp]
  FFF79CF3  EF02              mov.l   sp, r2
  FFF79CF5  05697DFF          bsr.a   sub_FFF71A5E  ; XREF OUT: 0xFFF71A5E:sub_FFF71A5E
  FFF79CF9  5801              movu.b  4+var_4[sp], r1
  FFF79CFB  6701              rtsd    #1
