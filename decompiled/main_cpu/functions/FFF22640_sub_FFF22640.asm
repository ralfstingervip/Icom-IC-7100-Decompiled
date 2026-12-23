; ============================================================================
; Function: sub_FFF22640
; Address:  0xFFF22640 - 0xFFF2264C (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22638 (sub_FFF22606) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF2264C (sub_FFF2264C) [Code_Near_Call]
; ============================================================================

sub_FFF22640:
  ; XREF IN: 0xFFF22638(Code_Near_Call), 0xFFF2262A(Data_Offset)
  FFF22640  6671              mov.l   #7, r1
  FFF22642  05AB9A01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22646  390600            bsr.w   sub_FFF2264C  ; XREF OUT: 0xFFF2264C:sub_FFF2264C
  FFF22649  6601              mov.l   #0, r1
  FFF2264B  02                rts
