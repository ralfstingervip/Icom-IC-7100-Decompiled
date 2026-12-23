; ============================================================================
; Function: sub_FFF349F3
; Address:  0xFFF349F3 - 0xFFF34A04 (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF349F3:
  ; XREF IN: 0xFFF7FDF8(Data_Offset)
  FFF349F3  FB32DA49F3FF      mov.l   #sub_FFF349DA, r3  ; XREF OUT: 0xFFF349DA:sub_FFF349DA
  FFF349F9  6602              mov.l   #0, r2
  FFF349FB  6614              mov.l   #1, r4
  FFF349FD  75414E            mov.l   #4Eh, r1 ; 'N'
  FFF34A00  046DC5FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
