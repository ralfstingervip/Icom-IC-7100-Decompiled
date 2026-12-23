; ============================================================================
; Function: sub_FFF3866C
; Address:  0xFFF3866C - 0xFFF3867F (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF3866C:
  ; XREF IN: 0xFFF38683(Data_Offset)
  FFF3866C  3972ED            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3866F  6603              mov.l   #0, r3
  FFF38671  FB224E86F3FF      mov.l   #sub_FFF3864E, r2  ; XREF OUT: 0xFFF3864E:sub_FFF3864E
  FFF38677  EF34              mov.l   r3, r4
  FFF38679  6671              mov.l   #7, r1
  FFF3867B  04F288FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
