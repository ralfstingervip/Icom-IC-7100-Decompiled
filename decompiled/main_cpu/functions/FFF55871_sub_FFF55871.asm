; ============================================================================
; Function: sub_FFF55871
; Address:  0xFFF55871 - 0xFFF5589B (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37226 (sub_FFF37194) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55965 (sub_FFF55965) [Code_Near_Jump]
;   -> 0xFFF559B2 (sub_FFF559B2) [Code_Near_Jump]
; ============================================================================

sub_FFF55871:
  ; XREF IN: 0xFFF37226(Code_Near_Call)
  FFF55871  392A00            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55874  6111              cmp     #1, r1
  FFF55876  12                beq.s   loc_FFF55880  ; XREF OUT: 0xFFF55880:loc_FFF55880
  FFF55877  6161              cmp     #6, r1
  FFF55879  17                beq.s   loc_FFF55880  ; XREF OUT: 0xFFF55880:loc_FFF55880
  FFF5587A  6121              cmp     #2, r1
  FFF5587C  2011              beq.b   loc_FFF5588D  ; XREF OUT: 0xFFF5588D:loc_FFF5588D
  FFF5587E  2E1C              bra.b   loc_FFF5589A  ; XREF OUT: 0xFFF5589A:loc_FFF5589A
loc_FFF55880:
  ; XREF IN: 0xFFF55876(Code_Near_Jump), 0xFFF55879(Code_Near_Jump)
  FFF55880  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF55886  5C41              movu.w  [r4], r1
  FFF55888  6431              and     #3, r1
  FFF5588A  38DB00            bra.w   sub_FFF55965  ; XREF OUT: 0xFFF55965:sub_FFF55965
loc_FFF5588D:
  ; XREF IN: 0xFFF5587C(Code_Near_Jump)
  FFF5588D  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF55893  5C41              movu.w  [r4], r1
  FFF55895  6431              and     #3, r1
  FFF55897  381B01            bra.w   sub_FFF559B2  ; XREF OUT: 0xFFF559B2:sub_FFF559B2
loc_FFF5589A:
  ; XREF IN: 0xFFF5587E(Code_Near_Jump)
  FFF5589A  02                rts
