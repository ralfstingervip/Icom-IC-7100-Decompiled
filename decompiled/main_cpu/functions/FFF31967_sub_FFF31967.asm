; ============================================================================
; Function: sub_FFF31967
; Address:  0xFFF31967 - 0xFFF3197B (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF31981 (sub_FFF31981) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
; ============================================================================

sub_FFF31967:
  ; XREF IN: 0xFFF81A6C(Data_Offset)
  FFF31967  391A00            bsr.w   sub_FFF31981  ; XREF OUT: 0xFFF31981:sub_FFF31981
  FFF3196A  3959CD            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF3196D  6605              mov.l   #0, r5
  FFF3196F  FB421EB20000      mov.l   #byte_B21E, r4  ; XREF OUT: 0x0000B21E:byte_B21E
  FFF31975  C345              mov.b   r5, [r4]
  FFF31977  C74566            mov.b   r5, 66h[r4]
  FFF3197A  02                rts
