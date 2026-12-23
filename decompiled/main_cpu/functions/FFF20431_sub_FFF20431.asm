; ============================================================================
; Function: sub_FFF20431
; Address:  0xFFF20431 - 0xFFF20444 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2042B (sub_FFF2040D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF20431:
  ; XREF IN: 0xFFF2042B(Code_Near_Call), 0xFFF2041A(Data_Offset)
  FFF20431  6603              mov.l   #0, r3
  FFF20433  FB224404F2FF      mov.l   #sub_FFF20444, r2  ; XREF OUT: 0xFFF20444:sub_FFF20444
  FFF20439  EF34              mov.l   r3, r4
  FFF2043B  66B1              mov.l   #0Bh, r1
  FFF2043D  05300BFF          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF20441  6601              mov.l   #0, r1
  FFF20443  02                rts
