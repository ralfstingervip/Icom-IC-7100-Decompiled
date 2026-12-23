; ============================================================================
; Function: sub_FFF20125
; Address:  0xFFF20125 - 0xFFF20138 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2011F (sub_FFF20101) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF20125:
  ; XREF IN: 0xFFF2011F(Code_Near_Call), 0xFFF2010E(Data_Offset)
  FFF20125  6603              mov.l   #0, r3
  FFF20127  FB223801F2FF      mov.l   #sub_FFF20138, r2  ; XREF OUT: 0xFFF20138:sub_FFF20138
  FFF2012D  EF34              mov.l   r3, r4
  FFF2012F  66B1              mov.l   #0Bh, r1
  FFF20131  053C0EFF          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF20135  6601              mov.l   #0, r1
  FFF20137  02                rts
