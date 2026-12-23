; ============================================================================
; Function: sub_FFF24F45
; Address:  0xFFF24F45 - 0xFFF24F65 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3CD09 (sub_FFF3CCF7) [Code_Near_Jump]
;   <- 0xFFF42062 (sub_FFF41F9C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Jump]
; ============================================================================

sub_FFF24F45:
  ; XREF IN: 0xFFF3CD09(Code_Near_Jump), 0xFFF42062(Code_Near_Call)
  FFF24F45  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF24F4B  5845              movu.b  [r4], r5
  FFF24F4D  6155              cmp     #5, r5
  FFF24F4F  2115              bne.b   loc_FFF24F64  ; XREF OUT: 0xFFF24F64:loc_FFF24F64
  FFF24F51  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF24F57  5845              movu.b  [r4], r5
  FFF24F59  61D5              cmp     #0Dh, r5
  FFF24F5B  2909              blt.b   loc_FFF24F64  ; XREF OUT: 0xFFF24F64:loc_FFF24F64
  FFF24F5D  755516            cmp     #16h, r5
  FFF24F60  2A04              bgt.b   loc_FFF24F64  ; XREF OUT: 0xFFF24F64:loc_FFF24F64
  FFF24F62  2ECB              bra.b   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF24F64:
  ; XREF IN: 0xFFF24F4F(Code_Near_Jump), 0xFFF24F5B(Code_Near_Jump), 0xFFF24F60(Code_Near_Jump)
  FFF24F64  02                rts
