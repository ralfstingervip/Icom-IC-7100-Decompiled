; ============================================================================
; Function: sub_FFF38A5B
; Address:  0xFFF38A5B - 0xFFF38A6B (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF38A5B:
  ; XREF IN: 0xFFF38A7B(Data_Offset)
  FFF38A5B  6603              mov.l   #0, r3
  FFF38A5D  FB224B8AF3FF      mov.l   #sub_FFF38A4B, r2  ; XREF OUT: 0xFFF38A4B:sub_FFF38A4B
  FFF38A63  EF34              mov.l   r3, r4
  FFF38A65  6661              mov.l   #6, r1
  FFF38A67  040685FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
