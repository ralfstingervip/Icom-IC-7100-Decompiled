; ============================================================================
; Function: sub_FFF388D9
; Address:  0xFFF388D9 - 0xFFF388E9 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF388D9:
  ; XREF IN: 0xFFF388F8(Data_Offset)
  FFF388D9  6603              mov.l   #0, r3
  FFF388DB  FB22C988F3FF      mov.l   #sub_FFF388C9, r2  ; XREF OUT: 0xFFF388C9:sub_FFF388C9
  FFF388E1  EF34              mov.l   r3, r4
  FFF388E3  6661              mov.l   #6, r1
  FFF388E5  048886FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
