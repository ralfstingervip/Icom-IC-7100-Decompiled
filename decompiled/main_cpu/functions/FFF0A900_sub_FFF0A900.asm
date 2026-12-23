; ============================================================================
; Function: sub_FFF0A900
; Address:  0xFFF0A900 - 0xFFF0A918 (size=24 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF2149F (sub_FFF2149F) [Code_Near_Call]
; ============================================================================

sub_FFF0A900:
  ; XREF IN: 0xFFF7DA8C(Data_Offset)
  FFF0A900  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0A906  B251              movu.b  8[r5], r1
  FFF0A908  64F1              and     #0Fh, r1
  FFF0A90A  056F3B00          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF0A90E  05916B01          bsr.a   sub_FFF2149F  ; XREF OUT: 0xFFF2149F:sub_FFF2149F
  FFF0A912  6101              cmp     #0, r1
  FFF0A914  FCDB10            sceq.l  r1
  FFF0A917  02                rts
