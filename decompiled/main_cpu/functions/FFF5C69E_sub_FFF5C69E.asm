; ============================================================================
; Function: sub_FFF5C69E
; Address:  0xFFF5C69E - 0xFFF5C6CB (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5C6DE (sub_FFF5C6CB) [Code_Near_Jump]
;   <- 0xFFF5C8DA (sub_FFF5C7D2) [Code_Near_Call]
; ============================================================================

sub_FFF5C69E:
  ; XREF IN: 0xFFF5C6DE(Code_Near_Jump), 0xFFF5C8DA(Code_Near_Call)
  FFF5C69E  FB12A0120000      mov.l   #byte_12A0, r1  ; XREF OUT: 0x000012A0:byte_12A0
  FFF5C6A4  754328            mov.l   #28h, r3 ; '('
  FFF5C6A7  FB2EFFFF00        mov.l   #byte_FFFF, r2  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF5C6AC  7F88              sstr.b
  FFF5C6AE  FB12C8120000      mov.l   #byte_12C8, r1  ; XREF OUT: 0x000012C8:byte_12C8
  FFF5C6B4  754350            mov.l   #50h, r3 ; 'P'
  FFF5C6B7  FB26FF            mov.l   #-1, r2
  FFF5C6BA  7F88              sstr.b
  FFF5C6BC  FB1218130000      mov.l   #byte_1318, r1  ; XREF OUT: 0x00001318:byte_1318
  FFF5C6C2  754314            mov.l   #14h, r3
  FFF5C6C5  7542FF            mov.l   #-1, r2
  FFF5C6C8  7F88              sstr.b
  FFF5C6CA  02                rts
