; ============================================================================
; Function: sub_FFF43542
; Address:  0xFFF43542 - 0xFFF43556 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10A7D (sub_FFF107BA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF18043 (sub_FFF18043) [Code_Near_Call]
;   -> 0xFFF18062 (sub_FFF18062) [Code_Near_Call]
;   -> 0xFFF18082 (sub_FFF18082) [Code_Near_Jump]
; ============================================================================

sub_FFF43542:
  ; XREF IN: 0xFFF10A7D(Code_Near_Call), 0xFFF08516(Data_Offset)
  FFF43542  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF43548  80D9              mov.b   r1, 3[r5]
  FFF4354A  05F94AFD          bsr.a   sub_FFF18043  ; XREF OUT: 0xFFF18043:sub_FFF18043
  FFF4354E  05144BFD          bsr.a   sub_FFF18062  ; XREF OUT: 0xFFF18062:sub_FFF18062
  FFF43552  04304BFD          bra.a   sub_FFF18082  ; XREF OUT: 0xFFF18082:sub_FFF18082
