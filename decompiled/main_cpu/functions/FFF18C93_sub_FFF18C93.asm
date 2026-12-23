; ============================================================================
; Function: sub_FFF18C93
; Address:  0xFFF18C93 - 0xFFF18CA3 (size=16 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF18D3B (sub_FFF18CB1) [Code_Near_Call]
;   <- 0xFFF36A5B (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36AB4 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36BB5 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A32E (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A3BC (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A4ED (sub_FFF3A24B) [Code_Near_Call]
; ============================================================================

sub_FFF18C93:
  ; XREF IN: 0xFFF18D3B(Code_Near_Call), 0xFFF36A5B(Code_Near_Call), 0xFFF36AB4(Code_Near_Call), 0xFFF36BB5(Code_Near_Call), 0xFFF3A32E(Code_Near_Call), 0xFFF3A3BC(Code_Near_Call), 0xFFF3A4ED(Code_Near_Call)
  FFF18C93  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF18C99  B245              movu.b  8[r4], r5
  FFF18C9B  64F5              and     #0Fh, r5
  FFF18C9D  6185              cmp     #8, r5
  FFF18C9F  FCDB10            sceq.l  r1
  FFF18CA2  02                rts
