; ============================================================================
; Function: sub_FFF292D1
; Address:  0xFFF292D1 - 0xFFF292F5 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B836 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3DD13 (sub_FFF3DD13) [Code_Near_Call]
; ============================================================================

sub_FFF292D1:
  ; XREF IN: 0xFFF1B836(Code_Near_Call)
  FFF292D1  6040              sub     #4, sp
  FFF292D3  05404A01          bsr.a   sub_FFF3DD13  ; XREF OUT: 0xFFF3DD13:sub_FFF3DD13
  FFF292D7  FB5241D90000      mov.l   #byte_D941, r5  ; XREF OUT: 0x0000D941:byte_D941
  FFF292DD  C15003            mov.b   3[r5], 4+var_4[sp]
  FFF292E0  C5500201          mov.b   2[r5], 4+var_3[sp]
  FFF292E4  C5500102          mov.b   1[r5], 4+var_2[sp]
  FFF292E8  C45003            mov.b   [r5], 4+var_1[sp]
  FFF292EB  FB421AAF0000      mov.l   #byte_AF1A, r4  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF292F1  E004              mov.l   4+var_4[sp], [r4]
  FFF292F3  6701              rtsd    #1
