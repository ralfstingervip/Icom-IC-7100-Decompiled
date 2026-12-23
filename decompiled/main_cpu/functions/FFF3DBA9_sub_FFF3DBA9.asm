; ============================================================================
; Function: sub_FFF3DBA9
; Address:  0xFFF3DBA9 - 0xFFF3DBB2 (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF083C2 (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF083D5 (sub_FFF083D1) [Code_Near_Call]
;   <- 0xFFF208A2 (sub_FFF2076D) [Code_Near_Call]
;   <- 0xFFF209EB (sub_FFF20979) [Code_Near_Call]
;   <- 0xFFF21140 (sub_FFF210FB) [Code_Near_Call]
; ============================================================================

sub_FFF3DBA9:
  ; XREF IN: 0xFFF083C2(Code_Near_Call), 0xFFF083D5(Code_Near_Call), 0xFFF208A2(Code_Near_Call), 0xFFF209EB(Code_Near_Call), 0xFFF21140(Code_Near_Call)
  FFF3DBA9  FB523ED90000      mov.l   #byte_D93E, r5  ; XREF OUT: 0x0000D93E:byte_D93E
  FFF3DBAF  C351              mov.b   r1, [r5]
  FFF3DBB1  02                rts
